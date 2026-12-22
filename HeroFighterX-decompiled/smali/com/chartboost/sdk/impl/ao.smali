.class public final Lcom/chartboost/sdk/impl/ao;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# static fields
.field private static final a:Ljava/lang/CharSequence;

.field private static l:Landroid/os/Handler;


# instance fields
.field private b:Landroid/widget/RelativeLayout;

.field private c:Lcom/chartboost/sdk/impl/an;

.field private d:Lcom/chartboost/sdk/impl/an;

.field private e:Lcom/chartboost/sdk/impl/bk;

.field private f:Landroid/widget/TextView;

.field private g:Lcom/chartboost/sdk/impl/ak;

.field private h:Lcom/chartboost/sdk/impl/bg;

.field private i:Lcom/chartboost/sdk/impl/ai;

.field private j:Z

.field private k:Z

.field private m:Ljava/lang/Runnable;

.field private n:Ljava/lang/Runnable;

.field private o:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "00:00"

    sput-object v0, Lcom/chartboost/sdk/impl/ao;->a:Ljava/lang/CharSequence;

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->e()Landroid/os/Handler;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ai;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ao;->j:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ao;->k:Z

    new-instance v0, Lcom/chartboost/sdk/impl/ao$2;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ao$2;-><init>(Lcom/chartboost/sdk/impl/ao;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->m:Ljava/lang/Runnable;

    new-instance v0, Lcom/chartboost/sdk/impl/ao$3;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ao$3;-><init>(Lcom/chartboost/sdk/impl/ao;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->n:Ljava/lang/Runnable;

    new-instance v0, Lcom/chartboost/sdk/impl/ao$4;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ao$4;-><init>(Lcom/chartboost/sdk/impl/ao;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->o:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ao;->a(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .locals 10

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ao;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai;->g()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ao;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v2, v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    new-instance v4, Lcom/chartboost/sdk/impl/bg;

    invoke-direct {v4, p1}, Lcom/chartboost/sdk/impl/bg;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v4

    iget-object v5, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/impl/ai$a;->a(Landroid/view/View;)V

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xd

    invoke-virtual {v4, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v7, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {p0, v7, v4}, Lcom/chartboost/sdk/impl/ao;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/RelativeLayout;

    invoke-direct {v4, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/chartboost/sdk/impl/ao;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v4

    const/16 v7, 0x8

    if-eqz v4, :cond_0

    const-string v4, "video-click-button"

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/an;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/an;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v0, v7}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    new-instance v0, Lcom/chartboost/sdk/impl/ao$1;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/ao$1;-><init>(Lcom/chartboost/sdk/impl/ao;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v8}, Lcom/chartboost/sdk/impl/bk;->a(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai;->F:Lcom/chartboost/sdk/Libraries/j;

    iget-object v8, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v8, v4}, Lcom/chartboost/sdk/impl/ai;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v4

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget v6, v4, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result v9

    div-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result v6

    div-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v8, v0, v6}, Lcom/chartboost/sdk/impl/ai;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/j;F)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v4, v0}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/Libraries/j;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v0, v4, v8}, Lcom/chartboost/sdk/impl/an;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v4, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    int-to-float v4, v4

    add-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v0, v5, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->b:Landroid/widget/RelativeLayout;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v4, v6, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/impl/an;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/an;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v0, v7}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v4, 0x42020000    # 32.5f

    mul-float v1, v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v0, v5, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->b:Landroid/widget/RelativeLayout;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v1, v4, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/an;->setGravity(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v0, v3, v3, v3, v3}, Lcom/chartboost/sdk/impl/an;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    const/4 v1, 0x2

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v0, v1, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    sget-object v1, Lcom/chartboost/sdk/impl/ao;->a:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v1}, Landroid/widget/TextView;->measure(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v0

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    invoke-virtual {v0, v4, v3}, Lcom/chartboost/sdk/impl/an;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/chartboost/sdk/impl/ak;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/ak;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ao;->g:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v7}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p1, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ao;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v1, v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->g:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/sdk/impl/an;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result v0

    const/4 v1, 0x6

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result v0

    invoke-virtual {p1, v7, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result v0

    const/4 v1, 0x5

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result v0

    const/4 v1, 0x7

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/ao;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ao;->a()V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ao;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ao;->d(Z)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/an;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    return-object p0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ak;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->g:Lcom/chartboost/sdk/impl/ak;

    return-object p0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/an;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    return-object p0
.end method

.method private d(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ao;->j:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/ao;->a(ZZ)V

    return-void
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/bk;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    return-object p0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/bg;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    return-object p0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/ao;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/ao;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ao;->o:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic j()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->c()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->b()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ao;->b(Z)V

    return-void
.end method

.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/an;->setBackgroundColor(I)V

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/an;->setBackgroundColor(I)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/impl/bg$a;->a(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/impl/bg$a;->a(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/impl/bg$a;->a(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/impl/bg$a;->a(Landroid/net/Uri;)V

    return-void
.end method

.method public a(Z)V
    .locals 3

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->n:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iget-boolean v1, p0, Lcom/chartboost/sdk/impl/ao;->k:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-boolean v1, v1, Lcom/chartboost/sdk/impl/ai;->J:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->g:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk;->setEnabled(Z)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    const/16 v2, 0x8

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/an;->clearAnimation()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    :cond_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/an;->clearAnimation()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-boolean v1, v1, Lcom/chartboost/sdk/impl/ai;->J:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->g:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    :cond_4
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/bk;->setEnabled(Z)V

    :cond_5
    :goto_0
    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ao;->j:Z

    return-void
.end method

.method protected a(ZZ)V
    .locals 3

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->n:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ai;->v:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai;->o()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ao;->j:Z

    if-eq p1, v0, :cond_6

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ao;->j:Z

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1

    new-instance p1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p1, v0, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    goto :goto_0

    :cond_1
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p1, v1, v0}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    :goto_0
    if-eqz p2, :cond_2

    const-wide/16 v0, 0x64

    goto :goto_1

    :cond_2
    const-wide/16 v0, 0xc8

    :goto_1
    invoke-virtual {p1, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ao;->k:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/an;->startAnimation(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p2}, Lcom/chartboost/sdk/impl/bk;->setEnabled(Z)V

    :cond_3
    iget-object p2, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-boolean p2, p2, Lcom/chartboost/sdk/impl/ai;->J:Z

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/chartboost/sdk/impl/ao;->g:Lcom/chartboost/sdk/impl/ak;

    invoke-virtual {p2, v1}, Lcom/chartboost/sdk/impl/ak;->setVisibility(I)V

    :cond_4
    iget-object p2, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {p2, v1}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    iget-object p2, p0, Lcom/chartboost/sdk/impl/ao;->d:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/impl/an;->startAnimation(Landroid/view/animation/Animation;)V

    iget-boolean p2, p0, Lcom/chartboost/sdk/impl/ao;->j:Z

    if-eqz p2, :cond_5

    sget-object p1, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object p2, p0, Lcom/chartboost/sdk/impl/ao;->m:Ljava/lang/Runnable;

    const-wide/16 v0, 0xbb8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_5
    sget-object p2, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->n:Ljava/lang/Runnable;

    invoke-virtual {p1}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_6
    :goto_2
    return-void
.end method

.method public b()Lcom/chartboost/sdk/impl/bg$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    return-object v0
.end method

.method public b(Z)V
    .locals 2

    if-eqz p1, :cond_0

    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ao;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result p1

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result p1

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result p1

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/bg;->getId()I

    move-result p1

    const/4 v1, 0x7

    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    :cond_1
    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    if-eqz p1, :cond_2

    const/16 v0, 0x13

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/an;->setGravity(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/an;->requestLayout()V

    :cond_2
    return-void
.end method

.method public c()Lcom/chartboost/sdk/impl/ak;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->g:Lcom/chartboost/sdk/impl/ak;

    return-object v0
.end method

.method public c(Z)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->f:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public d()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->c:Lcom/chartboost/sdk/impl/an;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/an;->setVisibility(I)V

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ao;->k:Z

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk;->setEnabled(Z)V

    :cond_1
    return-void
.end method

.method public e()V
    .locals 4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->a()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    new-instance v1, Lcom/chartboost/sdk/impl/ao$5;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/ao$5;-><init>(Lcom/chartboost/sdk/impl/ao;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->a()V

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->o:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->o:Ljava/lang/Runnable;

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public f()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v1

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/bg$a;->d()I

    move-result v1

    iput v1, v0, Lcom/chartboost/sdk/impl/ai;->t:I

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->b()V

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai$a;->d:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai$a;->d:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->postInvalidate()V

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->o:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public g()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v1

    invoke-interface {v1}, Lcom/chartboost/sdk/impl/bg$a;->d()I

    move-result v1

    iput v1, v0, Lcom/chartboost/sdk/impl/ai;->t:I

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->b()V

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->o:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public h()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->a()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bg;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ao;->invalidate()V

    :cond_0
    return-void
.end method

.method public i()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->e()Z

    move-result v0

    return v0
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->c()I

    move-result v0

    iput v0, p1, Lcom/chartboost/sdk/impl/ai;->t:I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ai$a;->f()V

    :cond_0
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    sget-object v0, Lcom/chartboost/sdk/impl/ao;->l:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao;->o:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ai;->t()V

    const/4 p1, 0x0

    return p1
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->c()I

    move-result v0

    iput v0, p1, Lcom/chartboost/sdk/impl/ai;->u:I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/ai$a;->a(Z)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->h:Lcom/chartboost/sdk/impl/bg;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/chartboost/sdk/impl/ai;->s:Ljava/lang/String;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->i:Lcom/chartboost/sdk/impl/ai;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai;->n:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/chartboost/sdk/impl/ao;->j:Z

    invoke-static {p1, v0, v1}, Lcom/chartboost/sdk/Tracking/a;->e(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ao;->d(Z)V

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public setEnabled(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao;->e:Lcom/chartboost/sdk/impl/bk;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/bk;->setEnabled(Z)V

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ao;->a(Z)V

    :cond_1
    return-void
.end method
