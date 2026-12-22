.class Lcom/chartboost/sdk/impl/at$1;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/at;-><init>(Lcom/chartboost/sdk/impl/aw;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/at;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/at;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/at$1;->a:Lcom/chartboost/sdk/impl/at;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const-string p1, "chartboost"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "click"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/at$1;->a:Lcom/chartboost/sdk/impl/at;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/at;->a(Lcom/chartboost/sdk/impl/at;)Landroid/view/View$OnClickListener;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/at$1;->a:Lcom/chartboost/sdk/impl/at;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/at;->a(Lcom/chartboost/sdk/impl/at;)Landroid/view/View$OnClickListener;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/sdk/impl/at$1;->a:Lcom/chartboost/sdk/impl/at;

    invoke-interface {p1, p2}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
