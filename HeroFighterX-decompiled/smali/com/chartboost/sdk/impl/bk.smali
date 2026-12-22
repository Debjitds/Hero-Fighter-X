.class public abstract Lcom/chartboost/sdk/impl/bk;
.super Landroid/widget/RelativeLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bk$a;
    }
.end annotation


# static fields
.field private static b:Landroid/graphics/Rect;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/bk$a;

.field protected c:Z

.field protected d:Landroid/widget/Button;

.field private e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bk;->b:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/bk;->c:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/bk;->e:Z

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bk;->b()V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bk;)Lcom/chartboost/sdk/impl/bk$a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    return-object p0
.end method

.method static synthetic a(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chartboost/sdk/impl/bk;->b(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private b()V
    .locals 3

    new-instance v0, Lcom/chartboost/sdk/impl/bk$a;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/impl/bk$a;-><init>(Lcom/chartboost/sdk/impl/bk;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    new-instance v1, Lcom/chartboost/sdk/impl/bk$1;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/impl/bk$1;-><init>(Lcom/chartboost/sdk/impl/bk;)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk$a;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/bk;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static b(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    sget-object v0, Lcom/chartboost/sdk/impl/bk;->b:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    sget-object v0, Lcom/chartboost/sdk/impl/bk;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    sget-object v0, Lcom/chartboost/sdk/impl/bk;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->top:I

    sget-object v0, Lcom/chartboost/sdk/impl/bk;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    sget-object v0, Lcom/chartboost/sdk/impl/bk;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p0

    sub-int/2addr v1, p0

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    sget-object p0, Lcom/chartboost/sdk/impl/bk;->b:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bk;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/chartboost/sdk/impl/bk;->e:Z

    return p0
.end method


# virtual methods
.method public a()Landroid/widget/TextView;
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    if-nez v0, :cond_0

    new-instance v0, Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setGravity(I)V

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->postInvalidate()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    return-object v0
.end method

.method protected abstract a(Landroid/view/MotionEvent;)V
.end method

.method public a(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/bk$a;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/j;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/bk$a;->a(Lcom/chartboost/sdk/Libraries/j;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/bk;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/j;Landroid/widget/RelativeLayout$LayoutParams;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/impl/bk$a;->a(Lcom/chartboost/sdk/Libraries/j;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/bk;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object p1

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v1}, Lcom/chartboost/sdk/impl/bk;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bk$a;->setVisibility(I)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/bk;->a(Z)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    new-instance v0, Lcom/chartboost/sdk/impl/bk$2;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bk$2;-><init>(Lcom/chartboost/sdk/impl/bk;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bk;->a()Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/bk;->removeView(Landroid/view/View;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bk;->d:Landroid/widget/Button;

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk;->a:Lcom/chartboost/sdk/impl/bk$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/bk$a;->setVisibility(I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/bk;->a(Z)V

    :cond_1
    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/bk;->e:Z

    return-void
.end method
