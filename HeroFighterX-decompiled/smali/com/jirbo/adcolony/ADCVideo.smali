.class public abstract Lcom/jirbo/adcolony/ADCVideo;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/ADCVideo$a;
    }
.end annotation


# static fields
.field static a:I

.field static b:I

.field static c:I

.field static d:Z

.field static e:Z

.field static f:Z

.field static g:Z

.field static h:Landroid/app/Activity;

.field static i:Z

.field static j:Z


# instance fields
.field A:Ljava/lang/String;

.field B:Ljava/lang/String;

.field C:Z

.field D:Z

.field E:Lcom/jirbo/adcolony/e;

.field F:Lcom/jirbo/adcolony/ae;

.field G:Lcom/jirbo/adcolony/AdColonyAd;

.field H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

.field I:Ljava/lang/String;

.field J:Z

.field K:Z

.field L:Ljava/lang/String;

.field M:Landroid/widget/VideoView;

.field N:Landroid/widget/FrameLayout;

.field O:Landroid/widget/FrameLayout;

.field P:Landroid/widget/FrameLayout;

.field Q:Landroid/graphics/Rect;

.field R:Lcom/jirbo/adcolony/ADCImage;

.field S:Lcom/jirbo/adcolony/ADCVideo$a;

.field T:Ljava/io/FileInputStream;

.field k:Z

.field l:Z

.field m:Z

.field n:Z

.field o:Z

.field p:D

.field q:D

.field r:J

.field s:J

.field t:I

.field u:I

.field v:I

.field w:I

.field x:I

.field y:I

.field z:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->A:Ljava/lang/String;

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->B:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCVideo;->C:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCVideo;->D:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCVideo;->K:Z

    const-string v0, "Your purchase will begin shortly!"

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->L:Ljava/lang/String;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->Q:Landroid/graphics/Rect;

    return-void
.end method

.method static a()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/jirbo/adcolony/ADCVideo;->a:I

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->e:Z

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->g:Z

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;)V
    .locals 4

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->A:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->g:Z

    new-instance v0, Landroid/widget/VideoView;

    invoke-direct {v0, p0}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    new-instance p1, Landroid/widget/MediaController;

    invoke-direct {p1, p0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->setMediaPlayer(Landroid/widget/MediaController$MediaPlayerControl;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget v2, p0, Lcom/jirbo/adcolony/ADCVideo;->u:I

    const/16 v3, 0x11

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->S:Lcom/jirbo/adcolony/ADCVideo$a;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCVideo;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    new-instance v0, Lcom/jirbo/adcolony/ADCVideo$2;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/ADCVideo$2;-><init>(Lcom/jirbo/adcolony/ADCVideo;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    new-instance v0, Lcom/jirbo/adcolony/ADCVideo$3;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/ADCVideo$3;-><init>(Lcom/jirbo/adcolony/ADCVideo;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    return-void
.end method

.method b()Z
    .locals 4

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v1, p0, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/jirbo/adcolony/ADCVideo;->u:I

    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/jirbo/adcolony/ADCVideo;->z:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget v2, p0, Lcom/jirbo/adcolony/ADCVideo;->z:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget v0, p0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget v1, p0, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iput v0, p0, Lcom/jirbo/adcolony/ADCVideo;->x:I

    iput v1, p0, Lcom/jirbo/adcolony/ADCVideo;->y:I

    sget-boolean v2, Lcom/jirbo/adcolony/a;->m:Z

    if-nez v2, :cond_0

    iget v2, p0, Lcom/jirbo/adcolony/ADCVideo;->x:I

    iget v3, p0, Lcom/jirbo/adcolony/ADCVideo;->y:I

    if-ge v2, v3, :cond_0

    iput v1, p0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iput v0, p0, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iput v1, p0, Lcom/jirbo/adcolony/ADCVideo;->x:I

    iput v0, p0, Lcom/jirbo/adcolony/ADCVideo;->y:I

    :cond_0
    sget-boolean v0, Lcom/jirbo/adcolony/a;->B:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sput-boolean v1, Lcom/jirbo/adcolony/a;->B:Z

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/a;->aa:Z

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "haptics_enabled"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    const-string p1, "haptics_filepath"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->I:Ljava/lang/String;

    const-string p1, "in_progress"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->L:Ljava/lang/String;

    const-string p1, "video_filepath"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->B:Ljava/lang/String;

    iget-boolean p1, p0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {v0, p0}, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->GetNewSDKInstance(ILandroid/content/Context;)Lcom/immersion/hapticmediasdk/HapticContentSDK;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->I:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->openHaptics(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    :goto_0
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    if-nez p1, :cond_0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    :cond_0
    sput-object p0, Lcom/jirbo/adcolony/ADCVideo;->h:Landroid/app/Activity;

    const-string p1, "video_enabled"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x1

    xor-int/2addr p1, v1

    sput-boolean p1, Lcom/jirbo/adcolony/a;->Q:Z

    const-string p1, "end_card_enabled"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result p1

    xor-int/2addr p1, v1

    sput-boolean p1, Lcom/jirbo/adcolony/a;->P:Z

    const-string p1, "load_timeout_enabled"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lcom/jirbo/adcolony/a;->R:Z

    const-string p1, "load_timeout"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->h(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/jirbo/adcolony/a;->S:I

    const/4 p1, 0x0

    :goto_1
    sget-object v2, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p1, v2, :cond_3

    sget-object v2, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object v3, v2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    const/4 v4, 0x4

    if-eqz v3, :cond_1

    iget-object v3, v2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->S:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object v3, v2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    if-eqz v3, :cond_2

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_3
    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->finish()V

    goto/16 :goto_5

    :cond_4
    const-string p1, "v4iap_enabled"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    sget-object v2, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->AUTOMATIC:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-object v2, p1, Lcom/jirbo/adcolony/AdColonyAd;->u:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    iput-boolean v1, p1, Lcom/jirbo/adcolony/AdColonyAd;->t:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    const-string v2, "product_id"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Lcom/jirbo/adcolony/AdColonyAd;->m:Ljava/lang/String;

    :cond_5
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/AdColonyAd;->s:Z

    sput-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->e:Z

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ADCVideo;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v2, 0x400

    invoke-virtual {p1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    sget-boolean p1, Lcom/jirbo/adcolony/a;->m:Z

    const/4 v2, 0x6

    if-nez p1, :cond_6

    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/ADCVideo;->setRequestedOrientation(I)V

    goto :goto_4

    :cond_6
    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-eqz p1, :cond_8

    if-eq p1, v2, :cond_8

    if-ne p1, v3, :cond_7

    goto :goto_2

    :cond_7
    const/4 v2, 0x7

    :cond_8
    :goto_2
    sput v2, Lcom/jirbo/adcolony/a;->w:I

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v4, "Kindle Fire"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    sget p1, Lcom/jirbo/adcolony/a;->w:I

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCVideo;->setRequestedOrientation(I)V

    goto :goto_4

    :cond_9
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->getRequestedOrientation()I

    const-string p1, "window"

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCVideo;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    if-eqz p1, :cond_d

    if-eq p1, v1, :cond_b

    if-eq p1, v3, :cond_a

    const/16 v1, 0x8

    goto :goto_3

    :cond_a
    const/16 v1, 0x9

    goto :goto_3

    :cond_b
    const/4 v1, 0x0

    goto :goto_3

    :cond_c
    move v1, p1

    :cond_d
    :goto_3
    sput v1, Lcom/jirbo/adcolony/a;->w:I

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ADCVideo;->setRequestedOrientation(I)V

    :goto_4
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCVideo;->setVolumeControlStream(I)V

    new-instance p1, Lcom/jirbo/adcolony/e;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    new-instance p1, Lcom/jirbo/adcolony/ae;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/ae;-><init>(Lcom/jirbo/adcolony/ADCVideo;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    new-instance p1, Lcom/jirbo/adcolony/ADCVideo$a;

    invoke-direct {p1, p0, p0}, Lcom/jirbo/adcolony/ADCVideo$a;-><init>(Lcom/jirbo/adcolony/ADCVideo;Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->S:Lcom/jirbo/adcolony/ADCVideo$a;

    new-instance p1, Lcom/jirbo/adcolony/ADCImage;

    const-string v1, "browser_icon"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->R:Lcom/jirbo/adcolony/ADCImage;

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->A:Z

    sput-object p0, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    sput-object p0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    :goto_5
    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->aa:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->v:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    sput-boolean v0, Lcom/jirbo/adcolony/a;->aa:Z

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    invoke-virtual {v0, p1, p2}, Lcom/jirbo/adcolony/w;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_6

    sget-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    sget-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->g:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->stopPlayback()V

    sput-boolean p2, Lcom/jirbo/adcolony/ADCVideo;->g:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCVideo;->setContentView(Landroid/view/View;)V

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    if-eqz p1, :cond_5

    iget p1, p1, Lcom/jirbo/adcolony/ae;->t:I

    if-nez p1, :cond_5

    sput-boolean v1, Lcom/jirbo/adcolony/a;->aa:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ae;->f()V

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    if-eqz p1, :cond_4

    sget-object p1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    if-eqz p1, :cond_4

    sget-object p1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    iget-object p1, p1, Lcom/jirbo/adcolony/w;->o:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCImage;->a()V

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    sput-object p1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    sput-boolean p2, Lcom/jirbo/adcolony/w;->H:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->start()V

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    if-eqz p1, :cond_5

    iget-boolean p1, p1, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/ae;->O:Z

    if-eqz p1, :cond_5

    sput-boolean v1, Lcom/jirbo/adcolony/a;->aa:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ae;->g()V

    :cond_5
    :goto_1
    return v1

    :cond_6
    const/16 v0, 0x52

    if-ne p1, v0, :cond_7

    return v1

    :cond_7
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onPause()V
    .locals 9

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->i:Z

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->g:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v1

    sput v1, Lcom/jirbo/adcolony/ADCVideo;->b:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->stopPlayback()V

    goto :goto_0

    :cond_0
    sput v0, Lcom/jirbo/adcolony/ADCVideo;->b:I

    :cond_1
    :goto_0
    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    const/high16 v2, -0x1000000

    if-eqz v1, :cond_2

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ADCVideo;->setContentView(Landroid/view/View;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jirbo/adcolony/ADCVideo;->s:J

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    iget-wide v3, p0, Lcom/jirbo/adcolony/ADCVideo;->q:D

    iget-wide v5, p0, Lcom/jirbo/adcolony/ADCVideo;->s:J

    iget-wide v7, p0, Lcom/jirbo/adcolony/ADCVideo;->r:J

    sub-long/2addr v5, v7

    long-to-double v5, v5

    const-wide v7, 0x408f400000000000L    # 1000.0

    div-double/2addr v5, v7

    add-double/2addr v3, v5

    iput-wide v3, p0, Lcom/jirbo/adcolony/ADCVideo;->q:D

    :cond_2
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result v1

    sput v1, Lcom/jirbo/adcolony/ADCVideo;->a:I

    :cond_3
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/e;->a()V

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/e;->setBackgroundColor(I)V

    iget-boolean v1, p0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    invoke-virtual {v1}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->pause()I

    goto :goto_1

    :cond_4
    sput v0, Lcom/jirbo/adcolony/ADCVideo;->a:I

    :cond_5
    :goto_1
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/jirbo/adcolony/ae;->A:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iput-boolean v0, v1, Lcom/jirbo/adcolony/ae;->I:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iput-boolean v0, v1, Lcom/jirbo/adcolony/ae;->H:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iput-boolean v0, v1, Lcom/jirbo/adcolony/ae;->J:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iput v0, v1, Lcom/jirbo/adcolony/ae;->u:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iput v0, v1, Lcom/jirbo/adcolony/ae;->t:I

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 8

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->i:Z

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {}, Lcom/jirbo/adcolony/a;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->finish()V

    :cond_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->b()Z

    iget-boolean v1, p0, Lcom/jirbo/adcolony/ADCVideo;->C:Z

    if-eqz v1, :cond_6

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jirbo/adcolony/ADCVideo;->C:Z

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-object v2, v2, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_1
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_2
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "Kindle Fire"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    const/16 v2, 0x14

    iput v2, v1, Lcom/jirbo/adcolony/ae;->m:I

    :cond_3
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "SCH-I800"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    const/16 v2, 0x19

    iput v2, v1, Lcom/jirbo/adcolony/ae;->m:I

    :cond_4
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lcom/jirbo/adcolony/ADCVideo;->x:I

    iget v5, p0, Lcom/jirbo/adcolony/ADCVideo;->y:I

    const/16 v6, 0x11

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget v5, p0, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget-object v7, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget v7, v7, Lcom/jirbo/adcolony/ae;->m:I

    sub-int/2addr v5, v7

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget v5, p0, Lcom/jirbo/adcolony/ADCVideo;->u:I

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->g:Z

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->S:Lcom/jirbo/adcolony/ADCVideo$a;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->S:Lcom/jirbo/adcolony/ADCVideo$a;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ADCVideo;->setContentView(Landroid/view/View;)V

    goto :goto_0

    :cond_7
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ADCVideo;->setContentView(Landroid/view/View;)V

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-eqz v1, :cond_8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/jirbo/adcolony/ADCVideo;->r:J

    :cond_8
    :goto_0
    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/e;->a(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/e;->a(Landroid/media/MediaPlayer$OnErrorListener;)V

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->B:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/ADCVideo;->T:Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/e;->a(Ljava/io/FileDescriptor;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->j:Z

    if-nez v1, :cond_9

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ADCVideo;->onWindowFocusChanged(Z)V

    :cond_9
    sget-boolean v0, Lcom/jirbo/adcolony/a;->Q:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->a()V

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->c()V

    return-void

    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to play video: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "video_filepath"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jirbo/adcolony/a;->e(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCVideo;->finish()V

    :cond_a
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 4

    if-eqz p1, :cond_9

    const/4 p1, 0x0

    sput-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->j:Z

    sget-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-nez v0, :cond_4

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->i:Z

    if-eqz v1, :cond_4

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz v0, :cond_8

    sget v1, Lcom/jirbo/adcolony/ADCVideo;->c:I

    if-eqz v1, :cond_0

    sput v1, Lcom/jirbo/adcolony/ADCVideo;->a:I

    :cond_0
    sput p1, Lcom/jirbo/adcolony/ADCVideo;->c:I

    sget v1, Lcom/jirbo/adcolony/ADCVideo;->a:I

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/e;->seekTo(I)V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->m:Z

    if-eqz v0, :cond_1

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/jirbo/adcolony/ADCVideo$1;

    invoke-direct {v1, p0}, Lcom/jirbo/adcolony/ADCVideo$1;-><init>(Lcom/jirbo/adcolony/ADCVideo;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/e;->setBackgroundColor(I)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/e;->setBackgroundColor(I)V

    :goto_0
    sget-boolean v0, Lcom/jirbo/adcolony/w;->H:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iput-boolean p1, v0, Lcom/jirbo/adcolony/ae;->S:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/e;->start()V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ADCVideo;->K:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->play()I

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->resume()I

    :goto_1
    iput-boolean p1, p0, Lcom/jirbo/adcolony/ADCVideo;->K:Z

    :cond_3
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ae;->requestFocus()Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ae;->invalidate()V

    return-void

    :cond_4
    sget-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->g:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    if-eqz p1, :cond_5

    sget v0, Lcom/jirbo/adcolony/ADCVideo;->b:I

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->seekTo(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->M:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    return-void

    :cond_5
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->P:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    :cond_6
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCVideo;->setContentView(Landroid/view/View;)V

    return-void

    :cond_7
    if-eqz v0, :cond_8

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ae;->invalidate()V

    :cond_8
    return-void

    :cond_9
    sget-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->i:Z

    if-eqz p1, :cond_b

    iget-boolean p1, p0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    invoke-virtual {p1}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->pause()I

    :cond_a
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result p1

    sput p1, Lcom/jirbo/adcolony/ADCVideo;->a:I

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->pause()V

    :cond_b
    const/4 p1, 0x1

    sput-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->j:Z

    return-void
.end method
