.class Lcom/jirbo/adcolony/AdColonyNativeAdView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/jirbo/adcolony/AdColonyNativeAdView;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/AdColonyNativeAdView;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    new-array p1, p2, [F

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget p2, p2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->at:I

    invoke-static {p2, p1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p2, 0x2

    aget v1, p1, p2

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v2

    aput v1, p1, p2

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p2, p2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    invoke-static {p1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    goto :goto_1

    :cond_0
    if-ne p1, p2, :cond_2

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget p2, p2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->at:I

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackgroundColor(I)V

    goto :goto_1

    :cond_2
    if-ne p1, v0, :cond_5

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->J:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    sget-object p2, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->OVERLAY:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-object p2, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->an:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iput-boolean v0, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ac:Ljava/lang/String;

    const-string p2, "install"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ac:Ljava/lang/String;

    const-string p2, "url"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_4
    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p2, p2, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const-string v1, "native_overlay_click"

    invoke-virtual {p1, v1, p2}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ab:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "Unable to open store."

    const/4 v1, 0x0

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_5
    :goto_1
    return v0
.end method
