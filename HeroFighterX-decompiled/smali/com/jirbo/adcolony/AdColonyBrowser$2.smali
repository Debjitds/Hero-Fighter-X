.class Lcom/jirbo/adcolony/AdColonyBrowser$2;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jirbo/adcolony/AdColonyBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/jirbo/adcolony/AdColonyBrowser;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/AdColonyBrowser;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    sget-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->C:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->y:Z

    const/4 p1, 0x0

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->x:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->v:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoForward()Z

    move-result p1

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->w:Z

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    sget-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->C:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->x:Z

    const/4 p1, 0x0

    sput-boolean p1, Lcom/jirbo/adcolony/AdColonyBrowser;->y:Z

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p2, p2, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->t:Lcom/jirbo/adcolony/AdColonyBrowser$a;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    sget-object p1, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string p2, "Error viewing URL: "

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$2;->a:Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyBrowser;->finish()V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1

    const-string p1, "market://"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "amzn://"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    sget-object p2, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    if-eqz p2, :cond_2

    sget-object p2, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/ADCVideo;->startActivity(Landroid/content/Intent;)V

    :cond_2
    const/4 p1, 0x1

    return p1
.end method
