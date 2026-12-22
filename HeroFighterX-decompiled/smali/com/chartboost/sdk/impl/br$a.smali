.class public Lcom/chartboost/sdk/impl/br$a;
.super Lcom/chartboost/sdk/f$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/br;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public b:Landroid/webkit/WebView;

.field final synthetic c:Lcom/chartboost/sdk/impl/br;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/br;Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    iput-object p1, p0, Lcom/chartboost/sdk/impl/br$a;->c:Lcom/chartboost/sdk/impl/br;

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/f$a;-><init>(Lcom/chartboost/sdk/f;Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/br$a;->setFocusable(Z)V

    new-instance v0, Lcom/chartboost/sdk/impl/br$b;

    invoke-direct {v0, p1, p2}, Lcom/chartboost/sdk/impl/br$b;-><init>(Lcom/chartboost/sdk/impl/br;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/br$a;->b:Landroid/webkit/WebView;

    new-instance p2, Lcom/chartboost/sdk/impl/br$c;

    const/4 v1, 0x0

    invoke-direct {p2, p1, v1}, Lcom/chartboost/sdk/impl/br$c;-><init>(Lcom/chartboost/sdk/impl/br;Lcom/chartboost/sdk/impl/br$1;)V

    invoke-virtual {v0, p2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$a;->b:Landroid/webkit/WebView;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/br$a;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/br$a;->b:Landroid/webkit/WebView;

    const-string v4, "utf-8"

    const/4 v5, 0x0

    const-string v1, "file:///android_asset/"

    const-string v3, "text/html"

    move-object v2, p3

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected a(II)V
    .locals 0

    return-void
.end method
