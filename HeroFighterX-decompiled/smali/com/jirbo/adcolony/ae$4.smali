.class Lcom/jirbo/adcolony/ae$4;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jirbo/adcolony/ae;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field final synthetic b:Lcom/jirbo/adcolony/ae;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/ae;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    sget-object p1, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    iput-object p1, p0, Lcom/jirbo/adcolony/ae$4;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v0, "DEC onLoad: "

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->a:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string p2, "DEC disabling mouse events"

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    const-string p2, "if (typeof(CN) != \'undefined\' && CN.div) {\n  if (typeof(cn_dispatch_on_touch_begin) != \'undefined\') CN.div.removeEventListener(\'mousedown\',  cn_dispatch_on_touch_begin, true);\n  if (typeof(cn_dispatch_on_touch_end) != \'undefined\')   CN.div.removeEventListener(\'mouseup\',  cn_dispatch_on_touch_end, true);\n  if (typeof(cn_dispatch_on_touch_move) != \'undefined\')  CN.div.removeEventListener(\'mousemove\',  cn_dispatch_on_touch_move, true);\n}\n"

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 4

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->a:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    const-string p2, "<"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/jirbo/adcolony/ae;->D:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/jirbo/adcolony/ADCVideo;->l:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/jirbo/adcolony/ae;->w:J

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p2, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-wide v0, p2, Lcom/jirbo/adcolony/ae;->w:J

    iget-object p2, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-wide v2, p2, Lcom/jirbo/adcolony/ae;->v:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    iput-wide v0, p1, Lcom/jirbo/adcolony/ADCVideo;->p:D

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-object p2, p2, Lcom/jirbo/adcolony/ae;->c:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->a:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/jirbo/adcolony/ADCVideo;->k:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p1, Lcom/jirbo/adcolony/ae;->v:J

    :cond_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v0, "DEC request: "

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const-string p1, "mraid:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->aw:Lcom/jirbo/adcolony/m;

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/m;->a(Ljava/lang/String;)V

    return v0

    :cond_0
    const-string p1, "youtube"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "vnd.youtube:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {p1, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "VIDEO_ID"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p2, p0, Lcom/jirbo/adcolony/ae$4;->b:Lcom/jirbo/adcolony/ae;

    iget-object p2, p2, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/ADCVideo;->startActivity(Landroid/content/Intent;)V

    return v0

    :cond_1
    const-string p1, "mraid.js"

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
