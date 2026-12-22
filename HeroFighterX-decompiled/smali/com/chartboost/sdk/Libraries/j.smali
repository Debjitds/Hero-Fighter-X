.class public final Lcom/chartboost/sdk/Libraries/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/f$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Libraries/j$a;
    }
.end annotation


# instance fields
.field private a:Lcom/chartboost/sdk/Libraries/j$a;

.field private b:Lcom/chartboost/sdk/f;

.field private c:Ljava/lang/String;

.field private d:F

.field private e:Lcom/chartboost/sdk/impl/bc$b;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/f;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chartboost/sdk/Libraries/j;->d:F

    new-instance v0, Lcom/chartboost/sdk/Libraries/j$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j$1;-><init>(Lcom/chartboost/sdk/Libraries/j;)V

    iput-object v0, p0, Lcom/chartboost/sdk/Libraries/j;->e:Lcom/chartboost/sdk/impl/bc$b;

    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/j;->b:Lcom/chartboost/sdk/f;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/j;Lcom/chartboost/sdk/Libraries/j$a;)Lcom/chartboost/sdk/Libraries/j$a;
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    return-object p1
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/j;)Lcom/chartboost/sdk/f;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/Libraries/j;->b:Lcom/chartboost/sdk/f;

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/Libraries/j;)Lcom/chartboost/sdk/impl/bc$b;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/Libraries/j;->e:Lcom/chartboost/sdk/impl/bc$b;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    iput-object p2, p0, Lcom/chartboost/sdk/Libraries/j;->c:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "url"

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "scale"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(F)F

    move-result v0

    iput v0, p0, Lcom/chartboost/sdk/Libraries/j;->d:F

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j;->b:Lcom/chartboost/sdk/f;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/f;->b(Lcom/chartboost/sdk/f$b;)V

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->e()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/chartboost/sdk/Libraries/j$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/chartboost/sdk/Libraries/j$2;-><init>(Lcom/chartboost/sdk/Libraries/j;Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, p0, Lcom/chartboost/sdk/Libraries/j;->b:Lcom/chartboost/sdk/f;

    invoke-virtual {v1}, Lcom/chartboost/sdk/f;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {p0, v1, p1, v0}, Lcom/chartboost/sdk/Libraries/j;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public a()Z
    .locals 1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    return v0
.end method

.method public b()I
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j$a;->d()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/j$a;->a(Lcom/chartboost/sdk/Libraries/j$a;)I

    move-result v1

    mul-int v0, v0, v1

    return v0
.end method

.method public c()I
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j$a;->e()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/j$a;->a(Lcom/chartboost/sdk/Libraries/j$a;)I

    move-result v1

    mul-int v0, v0, v1

    return v0
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j$a;->c()V

    :cond_0
    return-void
.end method

.method public e()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public f()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j;->a:Lcom/chartboost/sdk/Libraries/j$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j$a;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public g()F
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/Libraries/j;->d:F

    return v0
.end method

.method public h()I
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/j;->b()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/chartboost/sdk/Libraries/j;->d:F

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public i()I
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/j;->c()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/chartboost/sdk/Libraries/j;->d:F

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method
