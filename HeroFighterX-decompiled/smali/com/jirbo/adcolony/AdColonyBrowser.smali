.class public Lcom/jirbo/adcolony/AdColonyBrowser;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/AdColonyBrowser$a;,
        Lcom/jirbo/adcolony/AdColonyBrowser$b;,
        Lcom/jirbo/adcolony/AdColonyBrowser$c;
    }
.end annotation


# static fields
.field static A:Z = false

.field static B:Z = false

.field static C:Z = false

.field static a:Z = true

.field public static url:Ljava/lang/String; = null

.field static v:Z = false

.field static w:Z = false

.field static x:Z = false

.field static y:Z = false

.field static z:Z = true


# instance fields
.field b:Landroid/webkit/WebView;

.field c:Lcom/jirbo/adcolony/ADCImage;

.field d:Lcom/jirbo/adcolony/ADCImage;

.field e:Lcom/jirbo/adcolony/ADCImage;

.field f:Lcom/jirbo/adcolony/ADCImage;

.field g:Lcom/jirbo/adcolony/ADCImage;

.field h:Lcom/jirbo/adcolony/ADCImage;

.field i:Lcom/jirbo/adcolony/ADCImage;

.field j:Lcom/jirbo/adcolony/ADCImage;

.field k:Lcom/jirbo/adcolony/ADCImage;

.field l:Landroid/widget/RelativeLayout;

.field m:Landroid/widget/RelativeLayout;

.field n:Z

.field o:Z

.field p:Z

.field q:Z

.field r:Landroid/widget/ProgressBar;

.field s:Landroid/util/DisplayMetrics;

.field t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

.field u:Lcom/jirbo/adcolony/AdColonyBrowser$c;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->n:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->o:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->p:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->q:Z

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v1, v1

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    mul-double v1, v1, v3

    double-to-int v1, v1

    sub-int/2addr v0, v1

    const/4 v1, -0x2

    invoke-direct {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getId()I

    move-result v0

    const/4 v1, 0x3

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->z:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->B:Z

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v1, "browser_back_image_normal"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "browser_stop_image_normal"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "browser_reload_image_normal"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "browser_forward_image_normal"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v3, "browser_close_image_normal"

    invoke-static {v3}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v3, "browser_glow_button"

    invoke-static {v3}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v3, "browser_icon"

    invoke-static {v3}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->i:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->j:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->k:Lcom/jirbo/adcolony/ADCImage;

    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->xdpi:F

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr v1, v2

    mul-float v0, v0, v0

    mul-float v1, v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int v2, v2, v3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int v3, v3, v4

    add-int/2addr v2, v3

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    div-double/2addr v2, v0

    const-wide v0, 0x406b800000000000L    # 220.0

    div-double/2addr v2, v0

    const-wide v0, 0x3ffccccccccccccdL    # 1.8

    cmpl-double v4, v2, v0

    if-lez v4, :cond_0

    move-wide v2, v0

    :cond_0
    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->z:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->v:Z

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->w:Z

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->C:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->j:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->k:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    new-instance v1, Landroid/widget/ProgressBar;

    invoke-direct {v1, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    new-instance v1, Landroid/widget/RelativeLayout;

    invoke-direct {v1, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    new-instance v1, Landroid/widget/RelativeLayout;

    invoke-direct {v1, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    sget-boolean v1, Lcom/jirbo/adcolony/a;->m:Z

    const/4 v2, -0x1

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v6, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v6, v6

    mul-double v6, v6, v3

    double-to-int v6, v6

    invoke-direct {v5, v2, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v6, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v6, v6

    mul-double v6, v6, v3

    double-to-int v6, v6

    invoke-direct {v5, v2, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    :goto_0
    invoke-virtual {v1, v5}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/AdColonyBrowser;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->requestFeature(I)Z

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/AdColonyBrowser;->setVolumeControlStream(I)V

    new-instance v5, Landroid/webkit/WebView;

    invoke-direct {v5, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {v5}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {v5}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {v5}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {v5}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {v5}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    sget-boolean v5, Lcom/jirbo/adcolony/AdColonyBrowser;->a:Z

    if-eqz v5, :cond_3

    sget-boolean v5, Lcom/jirbo/adcolony/a;->m:Z

    if-nez v5, :cond_2

    const/4 v5, 0x6

    goto :goto_1

    :cond_2
    sget v5, Lcom/jirbo/adcolony/a;->w:I

    :goto_1
    invoke-virtual {p0, v5}, Lcom/jirbo/adcolony/AdColonyBrowser;->setRequestedOrientation(I)V

    :cond_3
    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->a:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    new-instance v5, Lcom/jirbo/adcolony/AdColonyBrowser$1;

    invoke-direct {v5, p0}, Lcom/jirbo/adcolony/AdColonyBrowser$1;-><init>(Lcom/jirbo/adcolony/AdColonyBrowser;)V

    invoke-virtual {p1, v5}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    new-instance v5, Lcom/jirbo/adcolony/AdColonyBrowser$2;

    invoke-direct {v5, p0}, Lcom/jirbo/adcolony/AdColonyBrowser$2;-><init>(Lcom/jirbo/adcolony/AdColonyBrowser;)V

    invoke-virtual {p1, v5}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    new-instance p1, Lcom/jirbo/adcolony/AdColonyBrowser$a;

    invoke-direct {p1, p0, p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;-><init>(Lcom/jirbo/adcolony/AdColonyBrowser;Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

    new-instance p1, Lcom/jirbo/adcolony/AdColonyBrowser$c;

    invoke-direct {p1, p0, p0}, Lcom/jirbo/adcolony/AdColonyBrowser$c;-><init>(Lcom/jirbo/adcolony/AdColonyBrowser;Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->u:Lcom/jirbo/adcolony/AdColonyBrowser$c;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    const v5, 0xffffff

    invoke-virtual {p1, v5}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    const/16 v5, 0x3039

    invoke-virtual {p1, v5}, Landroid/widget/RelativeLayout;->setId(I)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v6, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v6, v6

    mul-double v6, v6, v3

    double-to-int v6, v6

    sub-int/2addr v5, v6

    const/4 v6, -0x2

    invoke-direct {p1, v6, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v5}, Landroid/widget/RelativeLayout;->getId()I

    move-result v5

    invoke-virtual {p1, v1, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    iget-object v7, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {v5, v7, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v5, 0x14

    invoke-direct {p1, v6, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v5}, Landroid/widget/RelativeLayout;->getId()I

    move-result v5

    invoke-virtual {p1, v1, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v5, -0xa

    invoke-virtual {p1, v0, v5, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->u:Lcom/jirbo/adcolony/AdColonyBrowser$c;

    invoke-virtual {v0, v5, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le p1, v0, :cond_4

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    :goto_2
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

    new-instance v7, Landroid/widget/RelativeLayout$LayoutParams;

    mul-int/lit8 p1, p1, 0x2

    invoke-direct {v7, p1, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v7}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->s:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v7, v2

    mul-double v7, v7, v3

    double-to-int v2, v7

    sub-int/2addr v0, v2

    invoke-direct {p1, v6, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getId()I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/jirbo/adcolony/AdColonyBrowser$b;

    invoke-direct {v1, p0, p0}, Lcom/jirbo/adcolony/AdColonyBrowser$b;-><init>(Lcom/jirbo/adcolony/AdColonyBrowser;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/AdColonyBrowser;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    sget-object v0, Lcom/jirbo/adcolony/AdColonyBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Viewing "

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    sget-object v0, Lcom/jirbo/adcolony/AdColonyBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void
.end method

.method public onDestroy()V
    .locals 3

    sget-boolean v0, Lcom/jirbo/adcolony/a;->u:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->A:Z

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget-object v2, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    sput-boolean v1, Lcom/jirbo/adcolony/AdColonyBrowser;->A:Z

    sput-boolean v1, Lcom/jirbo/adcolony/AdColonyBrowser;->B:Z

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b()V

    return-void
.end method

.method public onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->z:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser;->t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    return-void
.end method
