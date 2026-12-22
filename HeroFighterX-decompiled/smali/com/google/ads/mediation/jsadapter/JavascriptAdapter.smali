.class public final Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/ads/mediation/MediationBannerAdapter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/ads/mediation/MediationBannerAdapter<",
        "Lcom/google/ads/mediation/EmptyNetworkExtras;",
        "Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;",
        ">;"
    }
.end annotation


# instance fields
.field private C:Landroid/webkit/WebView;

.field private D:Landroid/widget/FrameLayout;

.field private E:Z

.field private k:Lcom/google/ads/mediation/MediationBannerListener;

.field private v:I

.field private w:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->E:Z

    return-void
.end method

.method public getAdditionalParametersType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lcom/google/ads/mediation/EmptyNetworkExtras;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/google/ads/mediation/EmptyNetworkExtras;

    return-object v0
.end method

.method public getBannerView()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->D:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getServerParametersType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;

    return-object v0
.end method

.method public getWebView()Landroid/webkit/WebView;
    .locals 1

    iget-object v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->C:Landroid/webkit/WebView;

    return-object v0
.end method

.method public getWebViewHeight()I
    .locals 1

    iget v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->v:I

    return v0
.end method

.method public getWebViewWidth()I
    .locals 1

    iget v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->w:I

    return v0
.end method

.method public passbackReceived()V
    .locals 1

    const-string v0, "Passback received"

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->sendAdNotReceivedUpdate()V

    return-void
.end method

.method public bridge synthetic requestBannerAd(Lcom/google/ads/mediation/MediationBannerListener;Landroid/app/Activity;Lcom/google/ads/mediation/MediationServerParameters;Lcom/google/ads/AdSize;Lcom/google/ads/mediation/MediationAdRequest;Lcom/google/ads/mediation/NetworkExtras;)V
    .locals 0

    check-cast p3, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;

    check-cast p6, Lcom/google/ads/mediation/EmptyNetworkExtras;

    invoke-virtual/range {p0 .. p6}, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->requestBannerAd(Lcom/google/ads/mediation/MediationBannerListener;Landroid/app/Activity;Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;Lcom/google/ads/AdSize;Lcom/google/ads/mediation/MediationAdRequest;Lcom/google/ads/mediation/EmptyNetworkExtras;)V

    return-void
.end method

.method public requestBannerAd(Lcom/google/ads/mediation/MediationBannerListener;Landroid/app/Activity;Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;Lcom/google/ads/AdSize;Lcom/google/ads/mediation/MediationAdRequest;Lcom/google/ads/mediation/EmptyNetworkExtras;)V
    .locals 6

    iput-object p1, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->k:Lcom/google/ads/mediation/MediationBannerListener;

    iget-object p1, p3, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;->height:Ljava/lang/Integer;

    if-eqz p1, :cond_0

    iget-object p1, p3, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;->height:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p4, p2}, Lcom/google/ads/AdSize;->getHeightInPixels(Landroid/content/Context;)I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->v:I

    iget-object p1, p3, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;->width:Ljava/lang/Integer;

    if-eqz p1, :cond_1

    iget-object p1, p3, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;->width:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_1

    :cond_1
    invoke-virtual {p4, p2}, Lcom/google/ads/AdSize;->getWidthInPixels(Landroid/content/Context;)I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->w:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->E:Z

    new-instance p4, Landroid/webkit/WebView;

    invoke-direct {p4, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->C:Landroid/webkit/WebView;

    invoke-virtual {p4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p4

    const/4 p5, 0x1

    invoke-virtual {p4, p5}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object p4, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->C:Landroid/webkit/WebView;

    new-instance p5, Lcom/google/ads/mediation/jsadapter/BannerWebViewClient;

    iget-object p6, p3, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;->passBackUrl:Ljava/lang/String;

    invoke-direct {p5, p0, p6}, Lcom/google/ads/mediation/jsadapter/BannerWebViewClient;-><init>(Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;Ljava/lang/String;)V

    invoke-virtual {p4, p5}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object p4, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->C:Landroid/webkit/WebView;

    invoke-virtual {p4, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->D:Landroid/widget/FrameLayout;

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget p2, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->w:I

    iget p4, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->v:I

    const/16 p5, 0x11

    invoke-direct {p1, p2, p4, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget-object p2, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->D:Landroid/widget/FrameLayout;

    iget-object p4, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->C:Landroid/webkit/WebView;

    invoke-virtual {p2, p4, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->C:Landroid/webkit/WebView;

    iget-object v2, p3, Lcom/google/ads/mediation/jsadapter/JavascriptServerParameters;->htmlScript:Ljava/lang/String;

    const-string v4, "utf-8"

    const/4 v5, 0x0

    const/4 v1, 0x0

    const-string v3, "text/html"

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendAdNotReceivedUpdate()V
    .locals 2

    iget-boolean v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->E:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->E:Z

    iget-object v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->k:Lcom/google/ads/mediation/MediationBannerListener;

    sget-object v1, Lcom/google/ads/AdRequest$ErrorCode;->NO_FILL:Lcom/google/ads/AdRequest$ErrorCode;

    invoke-interface {v0, p0, v1}, Lcom/google/ads/mediation/MediationBannerListener;->onFailedToReceiveAd(Lcom/google/ads/mediation/MediationBannerAdapter;Lcom/google/ads/AdRequest$ErrorCode;)V

    :cond_0
    return-void
.end method

.method public sendAdReceivedUpdate()V
    .locals 1

    iget-boolean v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->E:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->E:Z

    iget-object v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->k:Lcom/google/ads/mediation/MediationBannerListener;

    invoke-interface {v0, p0}, Lcom/google/ads/mediation/MediationBannerListener;->onReceivedAd(Lcom/google/ads/mediation/MediationBannerAdapter;)V

    :cond_0
    return-void
.end method

.method public shouldStopAdCheck()Z
    .locals 1

    iget-boolean v0, p0, Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;->E:Z

    return v0
.end method

.method public startCheckingForAd()V
    .locals 6

    new-instance v0, Lcom/google/ads/mediation/jsadapter/AdViewCheckTask;

    const-wide/16 v2, 0xc8

    const-wide/16 v4, 0x64

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/ads/mediation/jsadapter/AdViewCheckTask;-><init>(Lcom/google/ads/mediation/jsadapter/JavascriptAdapter;JJ)V

    invoke-virtual {v0}, Lcom/google/ads/mediation/jsadapter/AdViewCheckTask;->start()V

    return-void
.end method
