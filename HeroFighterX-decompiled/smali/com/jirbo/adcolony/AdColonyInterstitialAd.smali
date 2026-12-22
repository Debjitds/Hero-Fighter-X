.class public Lcom/jirbo/adcolony/AdColonyInterstitialAd;
.super Lcom/jirbo/adcolony/AdColonyAd;


# instance fields
.field v:Lcom/jirbo/adcolony/AdColonyAdListener;

.field w:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

.field x:Lcom/jirbo/adcolony/AdColonyNativeAdView;

.field y:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/jirbo/adcolony/AdColonyAd;-><init>()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/a;->u:Z

    invoke-static {}, Lcom/jirbo/adcolony/a;->e()V

    const-string v1, "interstitial"

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->j:Ljava/lang/String;

    const-string v1, "fullscreen"

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->k:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->y:Z

    invoke-static {}, Lcom/jirbo/adcolony/ab;->b()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->l:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/AdColonyAd;-><init>()V

    const-string v0, "interstitial"

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->j:Ljava/lang/String;

    const-string v0, "fullscreen"

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->k:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/a;->e()V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->y:Z

    invoke-static {}, Lcom/jirbo/adcolony/ab;->b()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a()V
    .locals 4

    const-string v0, "interstitial"

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->j:Ljava/lang/String;

    const-string v0, "fullscreen"

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->k:Ljava/lang/String;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdAttemptFinished(Lcom/jirbo/adcolony/AdColonyAd;)V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->w:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->canceled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->x:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iput-boolean v2, v0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->I:Z

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->x:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iput-boolean v1, v0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->I:Z

    :goto_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->w:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->x:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-interface {v0, v2, v3}, Lcom/jirbo/adcolony/AdColonyNativeAdListener;->onAdColonyNativeAdFinished(ZLcom/jirbo/adcolony/AdColonyNativeAdView;)V

    :cond_2
    :goto_1
    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    invoke-static {}, Ljava/lang/System;->gc()V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->u:Z

    if-nez v0, :cond_4

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->B:Z

    if-nez v0, :cond_4

    :goto_2
    sget-object v0, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    sget-object v0, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    sget-object v0, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_4
    const/4 v0, 0x0

    sput-object v0, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    sput-boolean v2, Lcom/jirbo/adcolony/a;->v:Z

    return-void
.end method

.method a(Z)Z
    .locals 1

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    if-nez p1, :cond_0

    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/d;->e()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/d;->f(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method b()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isReady()Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/d;->e()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    invoke-static {v0}, Lcom/jirbo/adcolony/AdColony;->isZoneNative(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xc

    sput v0, Lcom/jirbo/adcolony/a;->ac:I

    return v1

    :cond_1
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/d;->f(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public show()V
    .locals 4

    const/4 v0, 0x0

    sput v0, Lcom/jirbo/adcolony/a;->ac:I

    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->y:Z

    if-eqz v1, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string v1, "Show attempt on out of date ad object. Please instantiate a new ad object for each ad attempt."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->y:Z

    const-string v2, "interstitial"

    iput-object v2, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->j:Ljava/lang/String;

    const-string v2, "fullscreen"

    iput-object v2, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->k:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->isReady()Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v0, Lcom/jirbo/adcolony/AdColonyInterstitialAd$1;

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-direct {v0, p0, v1}, Lcom/jirbo/adcolony/AdColonyInterstitialAd$1;-><init>(Lcom/jirbo/adcolony/AdColonyInterstitialAd;Lcom/jirbo/adcolony/d;)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->f:I

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdAttemptFinished(Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_1
    return-void

    :cond_2
    sget-boolean v2, Lcom/jirbo/adcolony/a;->v:Z

    if-eqz v2, :cond_5

    new-instance v2, Lcom/jirbo/adcolony/AdColonyInterstitialAd$2;

    sget-object v3, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-direct {v2, p0, v3}, Lcom/jirbo/adcolony/AdColonyInterstitialAd$2;-><init>(Lcom/jirbo/adcolony/AdColonyInterstitialAd;Lcom/jirbo/adcolony/d;)V

    sput-boolean v0, Lcom/jirbo/adcolony/a;->v:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->c()Z

    sput-object p0, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0}, Lcom/jirbo/adcolony/d;->b(Lcom/jirbo/adcolony/AdColonyInterstitialAd;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    if-eqz v0, :cond_3

    invoke-interface {v0, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdAttemptFinished(Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_3
    sput-boolean v1, Lcom/jirbo/adcolony/a;->v:Z

    return-void

    :cond_4
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    if-eqz v0, :cond_5

    invoke-interface {v0, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdStarted(Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_5
    const/4 v0, 0x4

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->f:I

    return-void
.end method

.method public withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyInterstitialAd;
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    return-object p0
.end method
