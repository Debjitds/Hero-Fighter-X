.class Lcom/jirbo/adcolony/AdColonyNativeAdView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->r:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->M:Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->M:Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-interface {p1, v1, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;->onAdColonyNativeAdMuted(Lcom/jirbo/adcolony/AdColonyNativeAdView;Z)V

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-virtual {p1, v0, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(ZZ)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iput-boolean v0, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->x:Z

    return-void

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->M:Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->M:Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-interface {p1, v2, v1}, Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;->onAdColonyNativeAdMuted(Lcom/jirbo/adcolony/AdColonyNativeAdView;Z)V

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iput-boolean v1, p1, Lcom/jirbo/adcolony/AdColonyNativeAdView;->x:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;->a:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(ZZ)V

    :cond_3
    return-void
.end method
