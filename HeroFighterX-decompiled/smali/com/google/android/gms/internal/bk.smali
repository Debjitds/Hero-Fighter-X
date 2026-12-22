.class public final Lcom/google/android/gms/internal/bk;
.super Lcom/google/android/gms/internal/bs$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/bk$b;,
        Lcom/google/android/gms/internal/bk$a;
    }
.end annotation


# instance fields
.field private gA:Z

.field private gB:Z

.field private gC:Landroid/widget/RelativeLayout;

.field private final gs:Landroid/app/Activity;

.field private gt:Lcom/google/android/gms/internal/bm;

.field private gu:Lcom/google/android/gms/internal/bo;

.field private gv:Lcom/google/android/gms/internal/cw;

.field private gw:Lcom/google/android/gms/internal/bk$b;

.field private gx:Lcom/google/android/gms/internal/bp;

.field private gy:Landroid/widget/FrameLayout;

.field private gz:Landroid/webkit/WebChromeClient$CustomViewCallback;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/bs$a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bk;->gA:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bk;->gB:Z

    iput-object p1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    return-void
.end method

.method private Z()V
    .locals 4

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/bk;->gB:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bk;->gB:Z

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->az()V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gw:Lcom/google/android/gms/internal/bk$b;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cw;->l(Z)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gw:Lcom/google/android/gms/internal/bk$b;

    iget-object v0, v0, Lcom/google/android/gms/internal/bk$b;->gF:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    iget-object v2, p0, Lcom/google/android/gms/internal/bk;->gw:Lcom/google/android/gms/internal/bk$b;

    iget v2, v2, Lcom/google/android/gms/internal/bk$b;->index:I

    iget-object v3, p0, Lcom/google/android/gms/internal/bk;->gw:Lcom/google/android/gms/internal/bk$b;

    iget-object v3, v3, Lcom/google/android/gms/internal/bk$b;->gE:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->gI:Lcom/google/android/gms/internal/bn;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->gI:Lcom/google/android/gms/internal/bn;

    invoke-interface {v0}, Lcom/google/android/gms/internal/bn;->A()V

    :cond_2
    :goto_0
    return-void
.end method

.method private static a(IIII)Landroid/widget/RelativeLayout$LayoutParams;
    .locals 1

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, p2, p3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 p2, 0x0

    invoke-virtual {v0, p0, p1, p2, p2}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    const/16 p0, 0xa

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 p0, 0x9

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    return-object v0
.end method

.method public static a(Landroid/content/Context;Lcom/google/android/gms/internal/bm;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.google.android.gms.ads.AdActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p1, Lcom/google/android/gms/internal/bm;->ej:Lcom/google/android/gms/internal/cu;

    iget-boolean v1, v1, Lcom/google/android/gms/internal/cu;->iM:Z

    const-string v2, "com.google.android.gms.ads.internal.overlay.useClientJar"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/bm;->a(Landroid/content/Intent;Lcom/google/android/gms/internal/bm;)V

    const/high16 p1, 0x80000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private h(Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bk$a;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->requestWindowFeature(I)Z

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget v1, v1, Lcom/google/android/gms/internal/bm;->orientation:I

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/bk;->setRequestedOrientation(I)V

    const-string v1, "Enabling hardware acceleration on the AdActivity window."

    invoke-static {v1}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/google/android/gms/internal/cp;->a(Landroid/view/Window;)V

    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aC()Lcom/google/android/gms/internal/cx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cx;->aJ()Z

    move-result v4

    if-eqz p1, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->y()Lcom/google/android/gms/internal/x;

    move-result-object v2

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v6, v0, Lcom/google/android/gms/internal/bm;->ej:Lcom/google/android/gms/internal/cu;

    const/4 v3, 0x1

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/cw;->a(Landroid/content/Context;Lcom/google/android/gms/internal/x;ZZLcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/cu;)Lcom/google/android/gms/internal/cw;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aC()Lcom/google/android/gms/internal/cx;

    move-result-object v5

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v8, v0, Lcom/google/android/gms/internal/bm;->gK:Lcom/google/android/gms/internal/al;

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v9, v0, Lcom/google/android/gms/internal/bm;->gO:Lcom/google/android/gms/internal/bq;

    const/4 v10, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Z)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aC()Lcom/google/android/gms/internal/cx;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/bk$1;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/bk$1;-><init>(Lcom/google/android/gms/internal/bk;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/cx$a;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->go:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v1, v1, Lcom/google/android/gms/internal/bm;->go:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cw;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->gN:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v5, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v6, v0, Lcom/google/android/gms/internal/bm;->gL:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v7, v0, Lcom/google/android/gms/internal/bm;->gN:Ljava/lang/String;

    const-string v9, "UTF-8"

    const/4 v10, 0x0

    const-string v8, "text/html"

    invoke-virtual/range {v5 .. v10}, Lcom/google/android/gms/internal/cw;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/bk$a;

    const-string v0, "No URL or HTML to display in ad overlay."

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/bk$a;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->gJ:Lcom/google/android/gms/internal/cw;

    iput-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cw;->setContext(Landroid/content/Context;)V

    :goto_0
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/bk;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;II)V

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cw;->aA()V

    :cond_3
    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/bk;->f(Z)V

    return-void
.end method


# virtual methods
.method public W()Lcom/google/android/gms/internal/bo;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gu:Lcom/google/android/gms/internal/bo;

    return-object v0
.end method

.method public X()V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/google/android/gms/internal/bm;->orientation:I

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/bk;->setRequestedOrientation(I)V

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gy:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    iget-object v2, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gy:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    iput-object v1, p0, Lcom/google/android/gms/internal/bk;->gy:Landroid/widget/FrameLayout;

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gz:Landroid/webkit/WebChromeClient$CustomViewCallback;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    iput-object v1, p0, Lcom/google/android/gms/internal/bk;->gz:Landroid/webkit/WebChromeClient$CustomViewCallback;

    :cond_2
    return-void
.end method

.method public Y()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gx:Lcom/google/android/gms/internal/bp;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/bk;->f(Z)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 2

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bk;->gy:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gy:Landroid/widget/FrameLayout;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gy:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    iput-object p2, p0, Lcom/google/android/gms/internal/bk;->gz:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-void
.end method

.method public b(IIII)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gu:Lcom/google/android/gms/internal/bo;

    if-eqz v0, :cond_0

    invoke-static {p1, p2, p3, p4}, Lcom/google/android/gms/internal/bk;->a(IIII)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/bo;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public c(IIII)V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gu:Lcom/google/android/gms/internal/bo;

    if-nez v0, :cond_0

    new-instance v0, Lcom/google/android/gms/internal/bo;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    iget-object v2, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/bo;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/cw;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bk;->gu:Lcom/google/android/gms/internal/bo;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    invoke-static {p1, p2, p3, p4}, Lcom/google/android/gms/internal/bk;->a(IIII)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v1, v0, p2, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cw;->aC()Lcom/google/android/gms/internal/cx;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cx;->m(Z)V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public f(Z)V
    .locals 3

    if-eqz p1, :cond_0

    const/16 v0, 0x32

    goto :goto_0

    :cond_0
    const/16 v0, 0x20

    :goto_0
    new-instance v1, Lcom/google/android/gms/internal/bp;

    iget-object v2, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-direct {v1, v2, v0}, Lcom/google/android/gms/internal/bp;-><init>(Landroid/app/Activity;I)V

    iput-object v1, p0, Lcom/google/android/gms/internal/bk;->gx:Lcom/google/android/gms/internal/bp;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    if-eqz p1, :cond_1

    const/16 p1, 0xb

    goto :goto_1

    :cond_1
    const/16 p1, 0x9

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gx:Lcom/google/android/gms/internal/bp;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-boolean v1, v1, Lcom/google/android/gms/internal/bm;->gM:Z

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/bp;->g(Z)V

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gx:Lcom/google/android/gms/internal/bp;

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public g(Z)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gx:Lcom/google/android/gms/internal/bp;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/bp;->g(Z)V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string v1, "com.google.android.gms.ads.internal.overlay.hasResumed"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/google/android/gms/internal/bk;->gA:Z

    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/bm;->a(Landroid/content/Intent;)Lcom/google/android/gms/internal/bm;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    if-eqz v1, :cond_8

    const/4 v2, 0x1

    if-nez p1, :cond_2

    iget-object p1, v1, Lcom/google/android/gms/internal/bm;->gI:Lcom/google/android/gms/internal/bn;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object p1, p1, Lcom/google/android/gms/internal/bm;->gI:Lcom/google/android/gms/internal/bn;

    invoke-interface {p1}, Lcom/google/android/gms/internal/bn;->B()V

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget p1, p1, Lcom/google/android/gms/internal/bm;->gP:I

    if-eq p1, v2, :cond_2

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object p1, p1, Lcom/google/android/gms/internal/bm;->gH:Lcom/google/android/gms/internal/q;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object p1, p1, Lcom/google/android/gms/internal/bm;->gH:Lcom/google/android/gms/internal/q;

    invoke-interface {p1}, Lcom/google/android/gms/internal/q;->w()V

    :cond_2
    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget p1, p1, Lcom/google/android/gms/internal/bm;->gP:I

    if-eq p1, v2, :cond_7

    const/4 v1, 0x2

    if-eq p1, v1, :cond_6

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    iget-boolean p1, p0, Lcom/google/android/gms/internal/bk;->gA:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    :goto_1
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void

    :cond_3
    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v0, v0, Lcom/google/android/gms/internal/bm;->gG:Lcom/google/android/gms/internal/bj;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v1, v1, Lcom/google/android/gms/internal/bm;->gO:Lcom/google/android/gms/internal/bq;

    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/bh;->a(Landroid/content/Context;Lcom/google/android/gms/internal/bj;Lcom/google/android/gms/internal/bq;)Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    goto :goto_1

    :cond_4
    new-instance p1, Lcom/google/android/gms/internal/bk$a;

    const-string v0, "Could not determine ad overlay type."

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/bk$a;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    invoke-direct {p0, v2}, Lcom/google/android/gms/internal/bk;->h(Z)V

    return-void

    :cond_6
    new-instance p1, Lcom/google/android/gms/internal/bk$b;

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    iget-object v1, v1, Lcom/google/android/gms/internal/bm;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-direct {p1, v1}, Lcom/google/android/gms/internal/bk$b;-><init>(Lcom/google/android/gms/internal/cw;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/bk;->gw:Lcom/google/android/gms/internal/bk$b;

    :cond_7
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/bk;->h(Z)V

    return-void

    :cond_8
    new-instance p1, Lcom/google/android/gms/internal/bk$a;

    const-string v0, "Could not get info for ad overlay."

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/bk$a;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Lcom/google/android/gms/internal/bk$a; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/bk$a;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_9
    return-void
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gu:Lcom/google/android/gms/internal/bo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bo;->destroy()V

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/internal/bk;->gC:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    :cond_1
    invoke-direct {p0}, Lcom/google/android/gms/internal/bk;->Z()V

    return-void
.end method

.method public onPause()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gu:Lcom/google/android/gms/internal/bo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bo;->pause()V

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/bk;->X()V

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gw:Lcom/google/android/gms/internal/bk$b;

    if-nez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    invoke-static {v0}, Lcom/google/android/gms/internal/co;->a(Landroid/webkit/WebView;)V

    :cond_2
    invoke-direct {p0}, Lcom/google/android/gms/internal/bk;->Z()V

    return-void
.end method

.method public onRestart()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gt:Lcom/google/android/gms/internal/bm;

    if-eqz v0, :cond_1

    iget v0, v0, Lcom/google/android/gms/internal/bm;->gP:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/google/android/gms/internal/bk;->gA:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bk;->gA:Z

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gv:Lcom/google/android/gms/internal/cw;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/google/android/gms/internal/co;->b(Landroid/webkit/WebView;)V

    :cond_2
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "com.google.android.gms.ads.internal.overlay.hasResumed"

    iget-boolean v1, p0, Lcom/google/android/gms/internal/bk;->gA:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onStop()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/bk;->Z()V

    return-void
.end method

.method public setRequestedOrientation(I)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/bk;->gs:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-void
.end method
