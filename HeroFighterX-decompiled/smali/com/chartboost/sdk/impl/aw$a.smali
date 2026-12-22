.class public Lcom/chartboost/sdk/impl/aw$a;
.super Lcom/chartboost/sdk/f$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/aw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/aw$a$a;
    }
.end annotation


# instance fields
.field final synthetic b:Lcom/chartboost/sdk/impl/aw;

.field private c:Lcom/chartboost/sdk/impl/bk;

.field private d:Lcom/chartboost/sdk/impl/bj;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/RelativeLayout;

.field private g:Landroid/widget/ListView;

.field private h:Lcom/chartboost/sdk/impl/aw$a$a;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/aw;Landroid/content/Context;)V
    .locals 3

    iput-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/f$a;-><init>(Lcom/chartboost/sdk/f;Landroid/content/Context;)V

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/aw$a;->setBackgroundColor(I)V

    new-instance v1, Lcom/chartboost/sdk/impl/bj;

    invoke-direct {v1, p2}, Lcom/chartboost/sdk/impl/bj;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->d:Lcom/chartboost/sdk/impl/bj;

    new-instance v1, Lcom/chartboost/sdk/impl/aw$a$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/chartboost/sdk/impl/aw$a$1;-><init>(Lcom/chartboost/sdk/impl/aw$a;Landroid/content/Context;Lcom/chartboost/sdk/impl/aw;)V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/aw;->b(Lcom/chartboost/sdk/impl/aw;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/aw;->c(Lcom/chartboost/sdk/impl/aw;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/aw;->d(Lcom/chartboost/sdk/impl/aw;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aw$a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x41f00000    # 30.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41900000    # 18.0f

    :goto_0
    const/4 v2, 0x2

    invoke-virtual {p1, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance p1, Landroid/widget/ListView;

    invoke-direct {p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->g:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->g:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->g:Landroid/widget/ListView;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/aw$a;->a(Landroid/view/View;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->g:Landroid/widget/ListView;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/aw$a;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->d:Lcom/chartboost/sdk/impl/bj;

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bj;->setFocusable(Z)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bk;->setFocusable(Z)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bk;->setClickable(Z)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->d:Lcom/chartboost/sdk/impl/bj;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bj;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bk;->a(Landroid/widget/ImageView$ScaleType;)V

    new-instance p1, Landroid/widget/RelativeLayout;

    invoke-direct {p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->f:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->d:Lcom/chartboost/sdk/impl/bj;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->f:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->f:Landroid/widget/RelativeLayout;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v1}, Lcom/chartboost/sdk/impl/aw$a;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v1}, Lcom/chartboost/sdk/impl/aw$a;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->f:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/aw$a;->a(Landroid/view/View;)V

    new-instance p1, Lcom/chartboost/sdk/impl/aw$a$a;

    invoke-direct {p1, p0, p2}, Lcom/chartboost/sdk/impl/aw$a$a;-><init>(Lcom/chartboost/sdk/impl/aw$a;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->h:Lcom/chartboost/sdk/impl/aw$a$a;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/aw;Landroid/content/Context;Lcom/chartboost/sdk/impl/aw$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/aw$a;-><init>(Lcom/chartboost/sdk/impl/aw;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a(II)V
    .locals 8

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aw$a;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->c()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->b()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/aw;->e(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/aw;->e(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/aw;->f(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/aw;->f(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/aw;->g(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/aw;->g(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_4

    iget-object v3, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->i()I

    move-result v4

    invoke-static {v3, v4}, Lcom/chartboost/sdk/impl/aw;->a(Lcom/chartboost/sdk/impl/aw;I)I

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->h()I

    move-result v3

    if-ge v3, p1, :cond_3

    iget-object v3, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/aw;->h(Lcom/chartboost/sdk/impl/aw;)I

    move-result v4

    int-to-float v4, v4

    int-to-float p1, p1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->h()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr p1, v5

    mul-float v4, v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v3, p1}, Lcom/chartboost/sdk/impl/aw;->a(Lcom/chartboost/sdk/impl/aw;I)I

    :cond_3
    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->d:Lcom/chartboost/sdk/impl/bj;

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bj;->a(Lcom/chartboost/sdk/Libraries/j;)V

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aw$a;->c()Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x50

    goto :goto_1

    :cond_5
    const/16 v1, 0x28

    :goto_1
    invoke-static {v1, p2}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v1

    invoke-static {p1, v1}, Lcom/chartboost/sdk/impl/aw;->a(Lcom/chartboost/sdk/impl/aw;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->e:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_2
    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/aw;->i(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/aw;->i(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->k()I

    move-result v1

    invoke-static {v1, p2}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v1

    invoke-static {p1, v1}, Lcom/chartboost/sdk/impl/aw;->a(Lcom/chartboost/sdk/impl/aw;I)I

    :cond_6
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v4}, Lcom/chartboost/sdk/impl/aw;->h(Lcom/chartboost/sdk/impl/aw;)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v1, v5, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v4}, Lcom/chartboost/sdk/impl/aw;->j(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->b()Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/aw;->j(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v2

    goto :goto_3

    :cond_7
    iget-object v4, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v4}, Lcom/chartboost/sdk/impl/aw;->k(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->c()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/aw;->k(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v2

    goto :goto_3

    :cond_8
    iget-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/aw;->l(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/aw;->l(Lcom/chartboost/sdk/impl/aw;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v2

    :cond_9
    :goto_3
    const/4 v0, 0x3

    if-eqz v2, :cond_b

    iget-object v4, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v4, v2, v3}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/Libraries/j;Landroid/widget/RelativeLayout$LayoutParams;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aw$a;->c()Z

    move-result v2

    if-eqz v2, :cond_a

    const/16 v2, 0xe

    goto :goto_4

    :cond_a
    const/4 v2, 0x7

    :goto_4
    invoke-static {v2, p2}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result p2

    goto :goto_6

    :cond_b
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    const-string v4, "X"

    invoke-virtual {v2, v4}, Lcom/chartboost/sdk/impl/bk;->a(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aw$a;->c()Z

    move-result v4

    if-eqz v4, :cond_c

    const/high16 v4, 0x41d00000    # 26.0f

    goto :goto_5

    :cond_c
    const/high16 v4, 0x41800000    # 16.0f

    :goto_5
    const/4 v6, 0x2

    invoke-virtual {v2, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object v2

    iget-object v4, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v4}, Lcom/chartboost/sdk/impl/aw;->d(Lcom/chartboost/sdk/impl/aw;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object v2

    sget-object v4, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    const/4 v7, 0x1

    invoke-virtual {v2, v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/aw;->h(Lcom/chartboost/sdk/impl/aw;)I

    move-result v2

    div-int/2addr v2, v6

    iput v2, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/aw;->h(Lcom/chartboost/sdk/impl/aw;)I

    move-result v2

    div-int/2addr v2, v0

    iput v2, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aw$a;->c()Z

    move-result v2

    if-eqz v2, :cond_d

    const/16 v2, 0x1e

    goto :goto_4

    :cond_d
    const/16 v2, 0x14

    goto :goto_4

    :goto_6
    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/aw;->h(Lcom/chartboost/sdk/impl/aw;)I

    move-result v2

    iget v4, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int/2addr v2, v4

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput p2, v3, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iput v2, v3, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const/16 p2, 0xb

    invoke-virtual {v3, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iput v5, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v5, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object p2, p0, Lcom/chartboost/sdk/impl/aw$a;->f:Landroid/widget/RelativeLayout;

    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getId()I

    move-result p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object p2, p0, Lcom/chartboost/sdk/impl/aw$a;->g:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->h:Lcom/chartboost/sdk/impl/aw$a$a;

    invoke-virtual {p2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p2, p0, Lcom/chartboost/sdk/impl/aw$a;->g:Landroid/widget/ListView;

    invoke-virtual {p2, p1}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p1, v3}, Lcom/chartboost/sdk/impl/bk;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a;->f:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public b()V
    .locals 1

    invoke-super {p0}, Lcom/chartboost/sdk/f$a;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->c:Lcom/chartboost/sdk/impl/bk;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->d:Lcom/chartboost/sdk/impl/bj;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/aw$a;->g:Landroid/widget/ListView;

    return-void
.end method
