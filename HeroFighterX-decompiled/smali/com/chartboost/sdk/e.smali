.class public final Lcom/chartboost/sdk/e;
.super Ljava/lang/Object;


# static fields
.field private static c:Lcom/chartboost/sdk/e;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/bp;

.field private b:Lcom/chartboost/sdk/Model/a;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    return-void
.end method

.method public static a()Lcom/chartboost/sdk/e;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/e;->c:Lcom/chartboost/sdk/e;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/e;

    invoke-direct {v0}, Lcom/chartboost/sdk/e;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/e;->c:Lcom/chartboost/sdk/e;

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/e;->c:Lcom/chartboost/sdk/e;

    return-object v0
.end method

.method private e()V
    .locals 3

    const-string v0, " Closing impression activity"

    const-string v1, "CBViewController"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->f()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v2, v0, Lcom/chartboost/sdk/CBImpressionActivity;

    if-eqz v2, :cond_0

    const-string v2, " Closing impression activity #######"

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->g()V

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method private e(Lcom/chartboost/sdk/Model/a;)V
    .locals 6

    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    const-string v1, "CBViewController"

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bp;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    if-eq v0, p1, :cond_0

    const-string v0, "Impression already visible"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->IMPRESSION_ALREADY_VISIBLE:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void

    :cond_0
    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    sget-object v2, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-eq v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sget-object v2, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    iput-object v2, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->f()Landroid/app/Activity;

    move-result-object v2

    if-nez v2, :cond_2

    sget-object v3, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_HOST_ACTIVITY:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-nez v3, :cond_3

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->l()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object v3

    :cond_3
    if-eqz v3, :cond_4

    const-string v0, "Cannot able to create the view while trying th display the impression"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void

    :cond_4
    iget-object v3, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    if-nez v3, :cond_5

    new-instance v3, Lcom/chartboost/sdk/impl/bp;

    invoke-direct {v3, v2, p1}, Lcom/chartboost/sdk/impl/bp;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/Model/a;)V

    iput-object v3, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    iget-object v2, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/bp;->a()V

    const-string v2, "Displaying the impression"

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    iput-object v1, p1, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bp;->e()Lcom/chartboost/sdk/impl/bi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bi;->a()V

    sget-object v0, Lcom/chartboost/sdk/impl/bh$b;->a:Lcom/chartboost/sdk/impl/bh$b;

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$c;

    sget-object v2, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    if-ne v1, v2, :cond_6

    sget-object v0, Lcom/chartboost/sdk/impl/bh$b;->c:Lcom/chartboost/sdk/impl/bh$b;

    :cond_6
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "animation"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bh$b;->a(I)Lcom/chartboost/sdk/impl/bh$b;

    move-result-object v1

    if-eqz v1, :cond_7

    move-object v0, v1

    :cond_7
    invoke-static {}, Lcom/chartboost/sdk/b;->i()Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object v0, Lcom/chartboost/sdk/impl/bh$b;->g:Lcom/chartboost/sdk/impl/bh$b;

    :cond_8
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->r()V

    new-instance v1, Lcom/chartboost/sdk/e$1;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/e$1;-><init>(Lcom/chartboost/sdk/e;)V

    invoke-static {v0, p1, v1}, Lcom/chartboost/sdk/impl/bh;->a(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;)V

    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v1, Lcom/chartboost/sdk/Model/a$d;->b:Lcom/chartboost/sdk/Model/a$d;

    if-eq v0, v1, :cond_9

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v1, Lcom/chartboost/sdk/Model/a$d;->c:Lcom/chartboost/sdk/Model/a$d;

    if-ne v0, v1, :cond_a

    :cond_9
    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object v0

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/a;->willDisplayVideo(Ljava/lang/String;)V

    :cond_a
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->b()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->b()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/d$a;->e(Lcom/chartboost/sdk/Model/a;)V

    :cond_b
    return-void
.end method

.method private f(Lcom/chartboost/sdk/Model/a;)V
    .locals 4

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->f()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "No host activity to display loading view"

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    if-nez v1, :cond_1

    new-instance v1, Lcom/chartboost/sdk/impl/bp;

    invoke-direct {v1, v0, p1}, Lcom/chartboost/sdk/impl/bp;-><init>(Landroid/content/Context;Lcom/chartboost/sdk/Model/a;)V

    iput-object v1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bp;->b()V

    iput-object p1, p0, Lcom/chartboost/sdk/e;->b:Lcom/chartboost/sdk/Model/a;

    return-void
.end method


# virtual methods
.method protected a(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/e$3;->a:[I

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a$b;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/e;->e(Lcom/chartboost/sdk/Model/a;)V

    return-void

    :cond_0
    iget-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->i:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/b;->w()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/e;->f(Lcom/chartboost/sdk/Model/a;)V

    :cond_1
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Z)V
    .locals 1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/e;->b:Lcom/chartboost/sdk/Model/a;

    if-eq p1, v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/c;->a()Lcom/chartboost/sdk/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/c;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/e;->b:Lcom/chartboost/sdk/Model/a;

    const-string p1, "CBViewController"

    const-string v0, "Dismissing loading view"

    invoke-static {p1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/e;->b()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bp;->c()V

    if-eqz p2, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bp;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bp;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/e;->d(Lcom/chartboost/sdk/Model/a;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public b(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    const-string v0, "CBViewController"

    const-string v1, "Dismissing impression"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chartboost/sdk/e$2;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/e$2;-><init>(Lcom/chartboost/sdk/e;Lcom/chartboost/sdk/Model/a;)V

    iget-boolean v1, p1, Lcom/chartboost/sdk/Model/a;->k:Z

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Model/a;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public b()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bp;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public c(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    const-string v0, "Removing impression silently"

    const-string v1, "CBViewController"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/Model/a;Z)V

    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->k()V

    :try_start_0
    iget-object p1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bp;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "Exception removing impression silently"

    invoke-static {v1, v0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    return-void
.end method

.method public c()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public d()Lcom/chartboost/sdk/impl/bp;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    return-object v0
.end method

.method public d(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    const-string v0, "Removing impression"

    const-string v1, "CBViewController"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->f:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    iget-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/chartboost/sdk/e;->e()V

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bp;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v2, "Exception removing impression "

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->j()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/e;->a:Lcom/chartboost/sdk/impl/bp;

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/chartboost/sdk/e;->e()V

    :cond_1
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->b()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/d$a;->c(Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->C()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->b()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/d$a;->b(Lcom/chartboost/sdk/Model/a;)V

    :cond_2
    return-void
.end method
