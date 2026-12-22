.class public final Lcom/chartboost/sdk/impl/al;
.super Landroid/widget/LinearLayout;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ai;

.field private b:Landroid/widget/LinearLayout;

.field private c:Lcom/chartboost/sdk/impl/bj;

.field private d:Landroid/widget/TextView;

.field private e:Lcom/chartboost/sdk/impl/bk;

.field private f:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ai;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/chartboost/sdk/impl/al;->f:I

    iput-object p2, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/al;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/al;)Lcom/chartboost/sdk/impl/bk;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/al;->e:Lcom/chartboost/sdk/impl/bk;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .locals 9

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/al;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/al;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/chartboost/sdk/impl/al;->setOrientation(I)V

    const/16 v3, 0x11

    invoke-virtual {p0, v3}, Lcom/chartboost/sdk/impl/al;->setGravity(I)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/chartboost/sdk/impl/al;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/al;->b:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/al;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Lcom/chartboost/sdk/impl/bj;

    invoke-direct {v4, v0}, Lcom/chartboost/sdk/impl/bj;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/chartboost/sdk/impl/al;->c:Lcom/chartboost/sdk/impl/bj;

    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v0}, Lcom/chartboost/sdk/impl/bj;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->c:Lcom/chartboost/sdk/impl/bj;

    invoke-virtual {v0, v5, v5, v1, v5}, Lcom/chartboost/sdk/impl/bj;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v0, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    iget-object v7, v6, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v6, v0, v7, v8}, Lcom/chartboost/sdk/impl/ai;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/j;F)V

    new-instance v6, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/al;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/chartboost/sdk/impl/al;->d:Landroid/widget/TextView;

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/al;->d:Landroid/widget/TextView;

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/al;->d:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/al;->d:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/high16 p1, 0x41d00000    # 26.0f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x41800000    # 16.0f

    :goto_0
    const/4 v3, 0x2

    invoke-virtual {v2, v3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/al;->b:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/al;->c:Lcom/chartboost/sdk/impl/bj;

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/al;->b:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->d:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Lcom/chartboost/sdk/impl/al$1;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/al;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/chartboost/sdk/impl/al$1;-><init>(Lcom/chartboost/sdk/impl/al;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/al;->e:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p1, v5, v5, v5, v1}, Lcom/chartboost/sdk/impl/bk;->setPadding(IIII)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/al;->e:Lcom/chartboost/sdk/impl/bk;

    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/bk;->a(Landroid/widget/ImageView$ScaleType;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/al;->e:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p1, v1, v1, v1, v1}, Lcom/chartboost/sdk/impl/bk;->setPadding(IIII)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    iget-object v1, v0, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0, p1, v1, v8}, Lcom/chartboost/sdk/impl/ai;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/j;F)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->c:Lcom/chartboost/sdk/impl/bj;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bj;->a(Lcom/chartboost/sdk/Libraries/j;)V

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->e:Lcom/chartboost/sdk/impl/bk;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/Libraries/j;)V

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->b:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/al;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->e:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/al;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/al;->a()V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/al;)Lcom/chartboost/sdk/impl/ai;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai;->r()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/al;->a(Z)V

    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/al;->d:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iput p2, p0, Lcom/chartboost/sdk/impl/al;->f:I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/al;->a:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ai;->r()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/al;->a(Z)V

    return-void
.end method

.method public a(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/chartboost/sdk/impl/al;->f:I

    :goto_0
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/al;->setBackgroundColor(I)V

    return-void
.end method
