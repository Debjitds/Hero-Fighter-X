.class public Lcom/chartboost/sdk/impl/bk$a;
.super Lcom/chartboost/sdk/impl/bj;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic b:Lcom/chartboost/sdk/impl/bk;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/bk;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bk$a;->b:Lcom/chartboost/sdk/impl/bk;

    invoke-direct {p0, p2}, Lcom/chartboost/sdk/impl/bj;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chartboost/sdk/impl/bk;->c:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/j;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/bk$a;->a(Lcom/chartboost/sdk/Libraries/j;)V

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/j;->h()I

    move-result v0

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/j;->i()I

    move-result p1

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void
.end method

.method protected a(Z)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk$a;->b:Lcom/chartboost/sdk/impl/bk;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bk;->b(Lcom/chartboost/sdk/impl/bk;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk$a;->b:Lcom/chartboost/sdk/impl/bk;

    iget-boolean p1, p1, Lcom/chartboost/sdk/impl/bk;->c:Z

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/high16 v0, 0x77000000

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_0
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->invalidate()V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk$a;->b:Lcom/chartboost/sdk/impl/bk;

    const/4 v0, 0x1

    :goto_2
    iput-boolean v0, p1, Lcom/chartboost/sdk/impl/bk;->c:Z

    return-void

    :cond_2
    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk$a;->b:Lcom/chartboost/sdk/impl/bk;

    iget-boolean p1, p1, Lcom/chartboost/sdk/impl/bk;->c:Z

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_3
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    goto :goto_4

    :cond_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_3

    :cond_4
    :goto_4
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk$a;->invalidate()V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk$a;->b:Lcom/chartboost/sdk/impl/bk;

    const/4 v0, 0x0

    goto :goto_2

    :cond_5
    return-void
.end method
