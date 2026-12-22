.class public final Lcom/google/android/gms/common/images/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/common/images/a$a;
    }
.end annotation


# instance fields
.field final op:Lcom/google/android/gms/common/images/a$a;

.field private oq:I

.field private or:I

.field os:I

.field private ot:I

.field private ou:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/android/gms/common/images/ImageManager$OnImageLoadedListener;",
            ">;"
        }
    .end annotation
.end field

.field private ov:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private ow:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private ox:I

.field private oy:Z

.field private oz:Z


# direct methods
.method public constructor <init>(I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/common/images/a;->oq:I

    iput v0, p0, Lcom/google/android/gms/common/images/a;->or:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/google/android/gms/common/images/a;->ox:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/gms/common/images/a;->oy:Z

    iput-boolean v0, p0, Lcom/google/android/gms/common/images/a;->oz:Z

    new-instance v0, Lcom/google/android/gms/common/images/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/common/images/a$a;-><init>(Landroid/net/Uri;)V

    iput-object v0, p0, Lcom/google/android/gms/common/images/a;->op:Lcom/google/android/gms/common/images/a$a;

    iput p1, p0, Lcom/google/android/gms/common/images/a;->or:I

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/common/images/a;->oq:I

    iput v0, p0, Lcom/google/android/gms/common/images/a;->or:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/google/android/gms/common/images/a;->ox:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/gms/common/images/a;->oy:Z

    iput-boolean v0, p0, Lcom/google/android/gms/common/images/a;->oz:Z

    new-instance v1, Lcom/google/android/gms/common/images/a$a;

    invoke-direct {v1, p1}, Lcom/google/android/gms/common/images/a$a;-><init>(Landroid/net/Uri;)V

    iput-object v1, p0, Lcom/google/android/gms/common/images/a;->op:Lcom/google/android/gms/common/images/a$a;

    iput v0, p0, Lcom/google/android/gms/common/images/a;->or:I

    return-void
.end method

.method private a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Lcom/google/android/gms/internal/dq;
    .locals 1

    if-eqz p1, :cond_0

    instance-of v0, p1, Lcom/google/android/gms/internal/dq;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/google/android/gms/internal/dq;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/dq;->bC()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :cond_1
    :goto_0
    new-instance v0, Lcom/google/android/gms/internal/dq;

    invoke-direct {v0, p1, p2}, Lcom/google/android/gms/internal/dq;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private a(Landroid/graphics/drawable/Drawable;ZZZ)V
    .locals 9

    iget v0, p0, Lcom/google/android/gms/common/images/a;->os:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 p4, 0x3

    if-eq v0, p4, :cond_1

    :cond_0
    move-object v0, p0

    goto :goto_0

    :cond_1
    iget-object p4, p0, Lcom/google/android/gms/common/images/a;->ow:Ljava/lang/ref/WeakReference;

    invoke-virtual {p4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p4

    move-object v1, p4

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    iget v2, p0, Lcom/google/android/gms/common/images/a;->ox:I

    move-object v0, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/common/images/a;->a(Landroid/widget/TextView;ILandroid/graphics/drawable/Drawable;ZZ)V

    return-void

    :cond_2
    move-object v0, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    iget-object p1, v0, Lcom/google/android/gms/common/images/a;->ov:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    move v8, p4

    move v6, v4

    move v7, v5

    move-object v4, p1

    move-object v5, v3

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/google/android/gms/common/images/a;->a(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;ZZZ)V

    return-void

    :cond_3
    move-object v0, p0

    move-object v3, p1

    move v5, p3

    move v8, p4

    if-nez v5, :cond_4

    iget-object p1, v0, Lcom/google/android/gms/common/images/a;->ou:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/images/ImageManager$OnImageLoadedListener;

    if-eqz p1, :cond_4

    iget-object p2, v0, Lcom/google/android/gms/common/images/a;->op:Lcom/google/android/gms/common/images/a$a;

    iget-object p2, p2, Lcom/google/android/gms/common/images/a$a;->uri:Landroid/net/Uri;

    invoke-interface {p1, p2, v3, v8}, Lcom/google/android/gms/common/images/ImageManager$OnImageLoadedListener;->onImageLoaded(Landroid/net/Uri;Landroid/graphics/drawable/Drawable;Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method private a(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;ZZZ)V
    .locals 4

    const/4 v0, 0x0

    if-nez p4, :cond_0

    if-nez p5, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    instance-of v2, p1, Lcom/google/android/gms/internal/dr;

    if-eqz v2, :cond_1

    move-object v2, p1

    check-cast v2, Lcom/google/android/gms/internal/dr;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/dr;->bE()I

    move-result v2

    iget v3, p0, Lcom/google/android/gms/common/images/a;->or:I

    if-eqz v3, :cond_1

    if-ne v2, v3, :cond_1

    goto :goto_2

    :cond_1
    invoke-direct {p0, p3, p4}, Lcom/google/android/gms/common/images/a;->a(ZZ)Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-direct {p0, p4, p2}, Lcom/google/android/gms/common/images/a;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Lcom/google/android/gms/internal/dq;

    move-result-object p2

    :cond_2
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    instance-of p4, p1, Lcom/google/android/gms/internal/dr;

    if-eqz p4, :cond_5

    check-cast p1, Lcom/google/android/gms/internal/dr;

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/google/android/gms/common/images/a;->op:Lcom/google/android/gms/common/images/a$a;

    iget-object p4, p4, Lcom/google/android/gms/common/images/a$a;->uri:Landroid/net/Uri;

    goto :goto_1

    :cond_3
    const/4 p4, 0x0

    :goto_1
    invoke-virtual {p1, p4}, Lcom/google/android/gms/internal/dr;->d(Landroid/net/Uri;)V

    if-eqz v1, :cond_4

    iget v0, p0, Lcom/google/android/gms/common/images/a;->or:I

    :cond_4
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/dr;->H(I)V

    :cond_5
    if-eqz p3, :cond_6

    check-cast p2, Lcom/google/android/gms/internal/dq;

    const/16 p1, 0xfa

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/dq;->startTransition(I)V

    :cond_6
    :goto_2
    return-void
.end method

.method private a(Landroid/widget/TextView;ILandroid/graphics/drawable/Drawable;ZZ)V
    .locals 4

    invoke-direct {p0, p4, p5}, Lcom/google/android/gms/common/images/a;->a(ZZ)Z

    move-result p4

    invoke-static {}, Lcom/google/android/gms/internal/fg;->cI()Z

    move-result p5

    if-eqz p5, :cond_0

    invoke-virtual {p1}, Landroid/widget/TextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object p5

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p5

    :goto_0
    aget-object v0, p5, p2

    if-eqz p4, :cond_1

    invoke-direct {p0, v0, p3}, Lcom/google/android/gms/common/images/a;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Lcom/google/android/gms/internal/dq;

    move-result-object p3

    :cond_1
    if-nez p2, :cond_2

    move-object v0, p3

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    aget-object v0, p5, v0

    :goto_1
    const/4 v1, 0x1

    if-ne p2, v1, :cond_3

    move-object v1, p3

    goto :goto_2

    :cond_3
    aget-object v1, p5, v1

    :goto_2
    const/4 v2, 0x2

    if-ne p2, v2, :cond_4

    move-object v2, p3

    goto :goto_3

    :cond_4
    aget-object v2, p5, v2

    :goto_3
    const/4 v3, 0x3

    if-ne p2, v3, :cond_5

    move-object p2, p3

    goto :goto_4

    :cond_5
    aget-object p2, p5, v3

    :goto_4
    invoke-static {}, Lcom/google/android/gms/internal/fg;->cI()Z

    move-result p5

    if-eqz p5, :cond_6

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_5

    :cond_6
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :goto_5
    if-eqz p4, :cond_7

    check-cast p3, Lcom/google/android/gms/internal/dq;

    const/16 p1, 0xfa

    invoke-virtual {p3, p1}, Lcom/google/android/gms/internal/dq;->startTransition(I)V

    :cond_7
    return-void
.end method

.method private a(ZZ)Z
    .locals 1

    iget-boolean v0, p0, Lcom/google/android/gms/common/images/a;->oy:Z

    if-eqz v0, :cond_1

    if-nez p2, :cond_1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/google/android/gms/common/images/a;->oz:Z

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public F(I)V
    .locals 0

    iput p1, p0, Lcom/google/android/gms/common/images/a;->or:I

    return-void
.end method

.method a(Landroid/content/Context;Landroid/graphics/Bitmap;Z)V
    .locals 1

    invoke-static {p2}, Lcom/google/android/gms/internal/ds;->d(Ljava/lang/Object;)V

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-direct {p0, v0, p3, p1, p2}, Lcom/google/android/gms/common/images/a;->a(Landroid/graphics/drawable/Drawable;ZZZ)V

    return-void
.end method

.method public a(Landroid/widget/ImageView;)V
    .locals 2

    invoke-static {p1}, Lcom/google/android/gms/internal/ds;->d(Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/common/images/a;->ou:Ljava/lang/ref/WeakReference;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/google/android/gms/common/images/a;->ov:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lcom/google/android/gms/common/images/a;->ow:Ljava/lang/ref/WeakReference;

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/common/images/a;->ox:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/google/android/gms/common/images/a;->os:I

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/common/images/a;->ot:I

    return-void
.end method

.method public a(Lcom/google/android/gms/common/images/ImageManager$OnImageLoadedListener;)V
    .locals 4

    invoke-static {p1}, Lcom/google/android/gms/internal/ds;->d(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/gms/common/images/a;->ou:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/common/images/a;->ov:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lcom/google/android/gms/common/images/a;->ow:Ljava/lang/ref/WeakReference;

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/common/images/a;->ox:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/common/images/a;->os:I

    iget-object v1, p0, Lcom/google/android/gms/common/images/a;->op:Lcom/google/android/gms/common/images/a$a;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    aput-object v1, v2, v0

    invoke-static {v2}, Lcom/google/android/gms/internal/ee;->hashCode([Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/common/images/a;->ot:I

    return-void
.end method

.method b(Landroid/content/Context;Z)V
    .locals 1

    iget v0, p0, Lcom/google/android/gms/common/images/a;->or:I

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lcom/google/android/gms/common/images/a;->or:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Lcom/google/android/gms/common/images/a;->a(Landroid/graphics/drawable/Drawable;ZZZ)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Lcom/google/android/gms/common/images/a;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    check-cast p1, Lcom/google/android/gms/common/images/a;

    invoke-virtual {p1}, Lcom/google/android/gms/common/images/a;->hashCode()I

    move-result p1

    invoke-virtual {p0}, Lcom/google/android/gms/common/images/a;->hashCode()I

    move-result v2

    if-ne p1, v2, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/common/images/a;->ot:I

    return v0
.end method

.method r(Landroid/content/Context;)V
    .locals 2

    iget v0, p0, Lcom/google/android/gms/common/images/a;->oq:I

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lcom/google/android/gms/common/images/a;->oq:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0, v1}, Lcom/google/android/gms/common/images/a;->a(Landroid/graphics/drawable/Drawable;ZZZ)V

    return-void
.end method
