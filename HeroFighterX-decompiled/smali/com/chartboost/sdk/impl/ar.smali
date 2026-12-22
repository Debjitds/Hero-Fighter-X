.class public Lcom/chartboost/sdk/impl/ar;
.super Lcom/chartboost/sdk/impl/ap;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/aw;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/LinearLayout;

.field private f:Lcom/chartboost/sdk/impl/au;

.field private g:Lcom/chartboost/sdk/impl/bk;

.field private h:I

.field private i:Landroid/graphics/Point;

.field private j:Lcom/chartboost/sdk/Libraries/j;

.field private k:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/aw;Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0, p2}, Lcom/chartboost/sdk/impl/ap;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ar;->a:Lcom/chartboost/sdk/impl/aw;

    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ar;->e:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x10

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ar;->setGravity(I)V

    invoke-static {p2}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v1

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chartboost/sdk/impl/ar;->b:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->b:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    if-eqz v1, :cond_0

    const/high16 v3, 0x41a80000    # 21.0f

    goto :goto_0

    :cond_0
    const/high16 v3, 0x41800000    # 16.0f

    :goto_0
    const/4 v4, 0x2

    invoke-virtual {v0, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->b:Landroid/widget/TextView;

    const/high16 v3, -0x1000000

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->b:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->b:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->c:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/high16 v2, 0x41200000    # 10.0f

    :goto_1
    invoke-virtual {v0, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->c:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->c:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->d:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    const/high16 v1, 0x41900000    # 18.0f

    goto :goto_2

    :cond_2
    const/high16 v1, 0x41300000    # 11.0f

    :goto_2
    invoke-virtual {v0, v4, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->d:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v0, Lcom/chartboost/sdk/impl/ar$1;

    invoke-direct {v0, p0, p2}, Lcom/chartboost/sdk/impl/ar$1;-><init>(Lcom/chartboost/sdk/impl/ar;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk;->a(Landroid/widget/ImageView$ScaleType;)V

    new-instance v0, Lcom/chartboost/sdk/impl/au;

    invoke-direct {v0, p2}, Lcom/chartboost/sdk/impl/au;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/chartboost/sdk/impl/ar;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ar;->setGravity(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ar;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->e:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {v0, p2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/ar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ar;->addView(Landroid/view/View;)V

    invoke-virtual {p0, p2}, Lcom/chartboost/sdk/impl/ar;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->e:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/chartboost/sdk/impl/ar;->b:Landroid/widget/TextView;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->e:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/chartboost/sdk/impl/ar;->c:Landroid/widget/TextView;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->e:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/chartboost/sdk/impl/ar;->d:Landroid/widget/TextView;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ar;)Lcom/chartboost/sdk/impl/bk;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    return-object p0
.end method

.method private a(Lcom/chartboost/sdk/impl/bj;ILcom/chartboost/sdk/Libraries/e$a;)V
    .locals 7

    invoke-virtual {p3}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v0, "index"

    invoke-virtual {v6, v0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p2, "checksum"

    invoke-virtual {p3, p2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p3, p2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p3, p2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const-string p2, ""

    :goto_0
    move-object v3, p2

    invoke-static {}, Lcom/chartboost/sdk/impl/bc;->a()Lcom/chartboost/sdk/impl/bc;

    move-result-object v1

    const-string p2, "url"

    invoke-virtual {p3, p2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    move-object v5, p1

    invoke-virtual/range {v1 .. v6}, Lcom/chartboost/sdk/impl/bc;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/impl/bc$b;Landroid/widget/ImageView;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ar;)Landroid/view/View$OnClickListener;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ar;->k:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method private c()I
    .locals 3

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->c()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->c()Z

    move-result v0

    const/16 v1, 0x4a

    const/16 v2, 0x29

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0x29

    :goto_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public a()I
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->c()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->c()Z

    move-result v0

    const/16 v1, 0x86

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x4b

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v1, 0x4d

    :goto_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;I)V
    .locals 6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->b:Landroid/widget/TextView;

    const-string v1, "name"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "Unknown App"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "publisher"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ar;->c:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const-string v0, "description"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ar;->d:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    const-string v0, "border-color"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v0, -0x49494a

    goto :goto_2

    :cond_2
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Ljava/lang/String;)I

    move-result v0

    :goto_2
    iput v0, p0, Lcom/chartboost/sdk/impl/ar;->h:I

    const-string v0, "offset"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v4

    const-string v5, "x"

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v5, "y"

    invoke-virtual {v0, v5}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v1, v4, v0}, Landroid/graphics/Point;-><init>(II)V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/ar;->i:Landroid/graphics/Point;

    goto :goto_3

    :cond_3
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v3, v3}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->i:Landroid/graphics/Point;

    :goto_3
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->j:Lcom/chartboost/sdk/Libraries/j;

    const-string v0, "deep-link"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bb;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->a:Lcom/chartboost/sdk/impl/aw;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/aw;->l:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->a:Lcom/chartboost/sdk/impl/aw;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/aw;->l:Lcom/chartboost/sdk/Libraries/j;

    goto :goto_4

    :cond_4
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    const-string v1, "Play"

    goto :goto_5

    :cond_5
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->a:Lcom/chartboost/sdk/impl/aw;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/aw;->k:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->a:Lcom/chartboost/sdk/impl/aw;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/aw;->k:Lcom/chartboost/sdk/Libraries/j;

    :goto_4
    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->j:Lcom/chartboost/sdk/Libraries/j;

    goto :goto_6

    :cond_6
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    const-string v1, "Install"

    :goto_5
    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk;->a(Ljava/lang/String;)V

    :goto_6
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xe

    goto :goto_7

    :cond_7
    const/4 v0, 0x7

    :goto_7
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ar;->j:Lcom/chartboost/sdk/Libraries/j;

    if-eqz v1, :cond_8

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/Libraries/j;)V

    mul-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ar;->j:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->b()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ar;->c()I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ar;->j:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/j;->c()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_8

    :cond_8
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object v0

    const v1, -0xde5819

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v0, 0x64

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    :goto_8
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ar;->c()I

    move-result v2

    invoke-direct {v1, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ar;->removeView(Landroid/view/View;)V

    new-instance v0, Lcom/chartboost/sdk/impl/au;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/au;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {p0, v0, v3}, Lcom/chartboost/sdk/impl/ar;->addView(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    const-string v1, "assets"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string v1, "icon"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-direct {p0, v0, p2, p1}, Lcom/chartboost/sdk/impl/ar;->a(Lcom/chartboost/sdk/impl/bj;ILcom/chartboost/sdk/Libraries/e$a;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    iget p2, p0, Lcom/chartboost/sdk/impl/ar;->h:I

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/au;->a(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    const p2, 0x3e2aaaab

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/au;->a(F)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->b()V

    return-void
.end method

.method protected b()V
    .locals 6

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto :goto_0

    :cond_0
    const/4 v0, 0x7

    :goto_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->a()I

    move-result v2

    mul-int/lit8 v3, v0, 0x2

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ar;->a()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ar;->e:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ar;->g:Lcom/chartboost/sdk/impl/bk;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ar;->i:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v0

    iget-object v5, p0, Lcom/chartboost/sdk/impl/ar;->i:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    mul-int/lit8 v5, v5, 0x2

    invoke-virtual {v2, v4, v5, v0, v3}, Lcom/chartboost/sdk/impl/bk;->setPadding(IIII)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/au;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar;->f:Lcom/chartboost/sdk/impl/au;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/au;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/ap;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ar;->k:Landroid/view/View$OnClickListener;

    return-void
.end method
