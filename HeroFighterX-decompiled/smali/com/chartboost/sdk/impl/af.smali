.class public Lcom/chartboost/sdk/impl/af;
.super Lcom/chartboost/sdk/impl/ae;


# static fields
.field private static b:Lcom/chartboost/sdk/impl/af; = null

.field private static c:Ljava/lang/String; = "CBRewardedVideo"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ae;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/af;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/af;->d()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/chartboost/sdk/d;->h(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/af;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/af;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/af;->d()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/af;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public static h()Lcom/chartboost/sdk/impl/af;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/af;->b:Lcom/chartboost/sdk/impl/af;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/af;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/af;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/af;->b:Lcom/chartboost/sdk/impl/af;

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/af;->b:Lcom/chartboost/sdk/impl/af;

    return-object v0
.end method

.method static synthetic i()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/af;->c:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;
    .locals 3

    new-instance v0, Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, p1, v2}, Lcom/chartboost/sdk/Model/a;-><init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V

    return-object v0
.end method

.method protected b(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public c()Lcom/chartboost/sdk/d$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/impl/af$3;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/af$3;-><init>(Lcom/chartboost/sdk/impl/af;)V

    return-object v0
.end method

.method protected e(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/az;
    .locals 2

    new-instance p1, Lcom/chartboost/sdk/impl/az;

    const-string v0, "/reward/get"

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/impl/l$a;->c:Lcom/chartboost/sdk/impl/l$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/l$a;)V

    sget-object v0, Lcom/chartboost/sdk/Model/b;->b:Lcom/chartboost/sdk/Libraries/g$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/Libraries/g$a;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/af;->h()Lcom/chartboost/sdk/impl/af;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/af;->g()Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "local-videos"

    invoke-virtual {p1, v1, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p1
.end method

.method public e()Ljava/lang/String;
    .locals 1

    const-string v0, "rewarded-video"

    return-object v0
.end method

.method protected h(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "ux"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "pre-popup"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "text"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "confirm"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/af;->d()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/chartboost/sdk/impl/af;->a:Landroid/os/Handler;

    new-instance v2, Lcom/chartboost/sdk/impl/af$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/chartboost/sdk/impl/af$1;-><init>(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/ae;->h(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method protected i(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    return-void
.end method

.method public l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/az;
    .locals 1

    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/ae;->l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/az;

    move-result-object p1

    const-string v0, "/reward/show"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;)V

    return-object p1
.end method

.method protected r(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "ux"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v1, "post-popup"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "text"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "confirm"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/af;->d()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-boolean p1, p1, Lcom/chartboost/sdk/Model/a;->l:Z

    if-eqz p1, :cond_0

    sget-object p1, Lcom/chartboost/sdk/impl/af;->a:Landroid/os/Handler;

    new-instance v1, Lcom/chartboost/sdk/impl/af$2;

    invoke-direct {v1, p0, v0}, Lcom/chartboost/sdk/impl/af$2;-><init>(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Libraries/e$a;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
