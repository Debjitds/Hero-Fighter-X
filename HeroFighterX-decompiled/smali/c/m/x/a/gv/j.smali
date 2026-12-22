.class final Lc/m/x/a/gv/j;
.super Lc/m/x/a/gv/i;


# static fields
.field static final A:Landroid/view/animation/Interpolator;

.field static final B:Landroid/view/animation/Interpolator;

.field static final C:Landroid/view/animation/Interpolator;

.field static a:Z = false

.field static final b:Z

.field static final z:Landroid/view/animation/Interpolator;


# instance fields
.field c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field d:[Ljava/lang/Runnable;

.field e:Z

.field f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc/m/x/a/gv/d;",
            ">;"
        }
    .end annotation
.end field

.field g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc/m/x/a/gv/d;",
            ">;"
        }
    .end annotation
.end field

.field h:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc/m/x/a/gv/a;",
            ">;"
        }
    .end annotation
.end field

.field j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc/m/x/a/gv/d;",
            ">;"
        }
    .end annotation
.end field

.field k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lc/m/x/a/gv/a;",
            ">;"
        }
    .end annotation
.end field

.field l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/FragmentManager$OnBackStackChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field n:I

.field o:Lc/m/x/a/gv/g;

.field p:Lc/m/x/a/gv/h;

.field q:Lc/m/x/a/gv/d;

.field r:Z

.field s:Z

.field t:Z

.field u:Ljava/lang/String;

.field v:Z

.field w:Landroid/os/Bundle;

.field x:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field y:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    sput-boolean v0, Lc/m/x/a/gv/j;->b:Z

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40200000    # 2.5f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lc/m/x/a/gv/j;->z:Landroid/view/animation/Interpolator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v0, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    sput-object v0, Lc/m/x/a/gv/j;->A:Landroid/view/animation/Interpolator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    sput-object v0, Lc/m/x/a/gv/j;->B:Landroid/view/animation/Interpolator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0, v2}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    sput-object v0, Lc/m/x/a/gv/j;->C:Landroid/view/animation/Interpolator;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lc/m/x/a/gv/i;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lc/m/x/a/gv/j;->n:I

    const/4 v0, 0x0

    iput-object v0, p0, Lc/m/x/a/gv/j;->w:Landroid/os/Bundle;

    iput-object v0, p0, Lc/m/x/a/gv/j;->x:Landroid/util/SparseArray;

    new-instance v0, Lc/m/x/a/gv/k;

    invoke-direct {v0, p0}, Lc/m/x/a/gv/k;-><init>(Lc/m/x/a/gv/j;)V

    iput-object v0, p0, Lc/m/x/a/gv/j;->y:Ljava/lang/Runnable;

    return-void
.end method

.method private static a(FF)Landroid/view/animation/Animation;
    .locals 1

    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, p0, p1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    sget-object p0, Lc/m/x/a/gv/j;->A:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, p0}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 p0, 0xdc

    invoke-virtual {v0, p0, p1}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    return-object v0
.end method

.method private static a(FFFF)Landroid/view/animation/Animation;
    .locals 11

    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    new-instance v2, Landroid/view/animation/ScaleAnimation;

    const/4 v9, 0x1

    const/high16 v10, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    move v5, p0

    move v6, p1

    move v3, p0

    move v4, p1

    invoke-direct/range {v2 .. v10}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    sget-object p0, Lc/m/x/a/gv/j;->z:Landroid/view/animation/Interpolator;

    invoke-virtual {v2, p0}, Landroid/view/animation/ScaleAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 p0, 0xdc

    invoke-virtual {v2, p0, p1}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v1, p2, p3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    sget-object p2, Lc/m/x/a/gv/j;->A:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, p2}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {v1, p0, p1}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    return-object v0
.end method

.method private a(Lc/m/x/a/gv/d;IZI)Landroid/view/animation/Animation;
    .locals 2

    iget v0, p1, Lc/m/x/a/gv/d;->mNextAnim:I

    invoke-virtual {p1, p2, p3, v0}, Lc/m/x/a/gv/d;->onCreateAnimation(IZI)Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget v0, p1, Lc/m/x/a/gv/d;->mNextAnim:I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iget p1, p1, Lc/m/x/a/gv/d;->mNextAnim:I

    invoke-static {v0, p1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    if-nez p2, :cond_3

    return-object p1

    :cond_3
    const/16 v0, 0x1001

    if-eq p2, v0, :cond_8

    const/16 v0, 0x1003

    if-eq p2, v0, :cond_6

    const/16 v0, 0x2002

    if-eq p2, v0, :cond_4

    const/4 p2, -0x1

    goto :goto_1

    :cond_4
    if-eqz p3, :cond_5

    const/4 p2, 0x3

    goto :goto_1

    :cond_5
    const/4 p2, 0x4

    goto :goto_1

    :cond_6
    if-eqz p3, :cond_7

    const/4 p2, 0x5

    goto :goto_1

    :cond_7
    const/4 p2, 0x6

    goto :goto_1

    :cond_8
    if-eqz p3, :cond_9

    const/4 p2, 0x1

    goto :goto_1

    :cond_9
    const/4 p2, 0x2

    :goto_1
    if-gez p2, :cond_a

    return-object p1

    :cond_a
    const p3, 0x3f79999a    # 0.975f

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    packed-switch p2, :pswitch_data_0

    if-nez p4, :cond_b

    iget-object p2, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    invoke-virtual {p2}, Lc/m/x/a/gv/g;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_b

    iget-object p2, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    invoke-virtual {p2}, Lc/m/x/a/gv/g;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    goto :goto_2

    :pswitch_0
    invoke-static {v1, v0}, Lc/m/x/a/gv/j;->a(FF)Landroid/view/animation/Animation;

    move-result-object p1

    return-object p1

    :pswitch_1
    invoke-static {v0, v1}, Lc/m/x/a/gv/j;->a(FF)Landroid/view/animation/Animation;

    move-result-object p1

    return-object p1

    :pswitch_2
    const p1, 0x3f89999a    # 1.075f

    invoke-static {v1, p1, v1, v0}, Lc/m/x/a/gv/j;->a(FFFF)Landroid/view/animation/Animation;

    move-result-object p1

    return-object p1

    :pswitch_3
    invoke-static {p3, v1, v0, v1}, Lc/m/x/a/gv/j;->a(FFFF)Landroid/view/animation/Animation;

    move-result-object p1

    return-object p1

    :pswitch_4
    invoke-static {v1, p3, v1, v0}, Lc/m/x/a/gv/j;->a(FFFF)Landroid/view/animation/Animation;

    move-result-object p1

    return-object p1

    :pswitch_5
    const/high16 p1, 0x3f900000    # 1.125f

    invoke-static {p1, v1, v0, v1}, Lc/m/x/a/gv/j;->a(FFFF)Landroid/view/animation/Animation;

    move-result-object p1

    :cond_b
    :goto_2
    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Landroid/os/Bundle;Ljava/lang/String;)Lc/m/x/a/gv/d;
    .locals 5

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, ": index "

    const-string v2, "Fragement no longer exists for key "

    if-lt p1, v0, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/m/x/a/gv/d;

    if-nez v0, :cond_2

    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    :cond_2
    return-object v0
.end method

.method private a(ILc/m/x/a/gv/a;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting back stack index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "FragmentManager"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    :goto_0
    if-ge v0, p1, :cond_5

    iget-object v1, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    if-nez v1, :cond_3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    :cond_3
    sget-boolean v1, Lc/m/x/a/gv/j;->a:Z

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Adding available back stack index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "FragmentManager"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v1, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Adding back stack index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "FragmentManager"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " with "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    iget-object p1, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private a(Ljava/lang/RuntimeException;)V
    .locals 7

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "Activity state:"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/io/PrintWriter;

    new-instance v2, Lc/m/x/a/gv/ac;

    invoke-direct {v2, v1}, Lc/m/x/a/gv/ac;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    iget-object v2, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    const-string v3, "Failed dumping state"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v6, "  "

    if-eqz v2, :cond_0

    :try_start_0
    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v2, v6, v5, v0, v4}, Lc/m/x/a/gv/g;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-array v2, v4, [Ljava/lang/String;

    invoke-virtual {p0, v6, v5, v0, v2}, Lc/m/x/a/gv/j;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    throw p1
.end method

.method public static c(I)I
    .locals 3

    const/16 v0, 0x2002

    const/16 v1, 0x1001

    if-eq p0, v1, :cond_2

    const/16 v2, 0x1003

    if-eq p0, v2, :cond_1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v1

    :cond_1
    return v2

    :cond_2
    return v0
.end method

.method private c(Lc/m/x/a/gv/d;)V
    .locals 2

    iget-object v0, p1, Lc/m/x/a/gv/d;->mInnerView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->x:Landroid/util/SparseArray;

    if-nez v0, :cond_1

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/j;->x:Landroid/util/SparseArray;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    :goto_0
    iget-object v0, p1, Lc/m/x/a/gv/d;->mInnerView:Landroid/view/View;

    iget-object v1, p0, Lc/m/x/a/gv/j;->x:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V

    iget-object v0, p0, Lc/m/x/a/gv/j;->x:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lc/m/x/a/gv/j;->x:Landroid/util/SparseArray;

    iput-object v0, p1, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    const/4 p1, 0x0

    iput-object p1, p0, Lc/m/x/a/gv/j;->x:Landroid/util/SparseArray;

    :cond_2
    :goto_1
    return-void
.end method

.method private d(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0, v0}, Lc/m/x/a/gv/j;->a(IIIZ)V

    return-void
.end method

.method private q()V
    .locals 2

    iget-object v0, p0, Lc/m/x/a/gv/j;->m:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lc/m/x/a/gv/j;->m:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lc/m/x/a/gv/j;->m:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(I)Lc/m/x/a/gv/d;
    .locals 3

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_0

    iget v2, v1, Lc/m/x/a/gv/d;->mFragmentId:I

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_4

    iget-object v1, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_3

    iget v2, v1, Lc/m/x/a/gv/d;->mFragmentId:I

    if-eq v2, p1, :cond_2

    goto :goto_2

    :cond_2
    return-object v1

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(Ljava/lang/String;)Lc/m/x/a/gv/d;
    .locals 3

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lc/m/x/a/gv/d;->mTag:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_4

    iget-object v1, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_3

    iget-object v2, v1, Lc/m/x/a/gv/d;->mTag:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    return-object v1

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method final a(IIIZ)V
    .locals 9

    iget-object v0, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No activity"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-nez p4, :cond_2

    iget p4, p0, Lc/m/x/a/gv/j;->n:I

    if-ne p4, p1, :cond_2

    goto :goto_3

    :cond_2
    iput p1, p0, Lc/m/x/a/gv/j;->n:I

    iget-object p4, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    if-eqz p4, :cond_7

    const/4 p4, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_1
    iget-object v2, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_5

    iget-object v2, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lc/m/x/a/gv/d;

    if-eqz v4, :cond_3

    const/4 v8, 0x0

    move-object v3, p0

    move v5, p1

    move v6, p2

    move v7, p3

    invoke-virtual/range {v3 .. v8}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    iget-object p1, v4, Lc/m/x/a/gv/d;->mLoaderManager:Lc/m/x/a/gv/s;

    if-eqz p1, :cond_4

    iget-object p1, v4, Lc/m/x/a/gv/d;->mLoaderManager:Lc/m/x/a/gv/s;

    invoke-virtual {p1}, Lc/m/x/a/gv/s;->a()Z

    move-result p1

    or-int/2addr v1, p1

    goto :goto_2

    :cond_3
    move-object v3, p0

    move v5, p1

    move v6, p2

    move v7, p3

    :cond_4
    :goto_2
    add-int/lit8 v0, v0, 0x1

    move p1, v5

    move p2, v6

    move p3, v7

    goto :goto_1

    :cond_5
    move-object v3, p0

    if-nez v1, :cond_6

    invoke-virtual {p0}, Lc/m/x/a/gv/j;->b()V

    :cond_6
    iget-boolean p1, v3, Lc/m/x/a/gv/j;->r:Z

    if-eqz p1, :cond_8

    iget-object p1, v3, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    if-eqz p1, :cond_8

    iget p2, v3, Lc/m/x/a/gv/j;->n:I

    const/4 p3, 0x5

    if-ne p2, p3, :cond_8

    invoke-virtual {p1}, Lc/m/x/a/gv/g;->a()V

    iput-boolean p4, v3, Lc/m/x/a/gv/j;->r:Z

    return-void

    :cond_7
    :goto_3
    move-object v3, p0

    :cond_8
    return-void
.end method

.method public final a(Landroid/content/res/Configuration;)V
    .locals 2

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lc/m/x/a/gv/d;->performConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method final a(Landroid/os/Parcelable;Ljava/util/ArrayList;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcelable;",
            "Ljava/util/ArrayList<",
            "Lc/m/x/a/gv/d;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    goto/16 :goto_7

    :cond_0
    check-cast p1, Lc/m/x/a/gv/m;

    iget-object v0, p1, Lc/m/x/a/gv/m;->a:[Lc/m/x/a/gv/o;

    if-eqz v0, :cond_15

    const-string v0, "FragmentManager"

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/d;

    sget-boolean v5, Lc/m/x/a/gv/j;->a:Z

    if-eqz v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "restoreAllState: re-attaching retained "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v5, p1, Lc/m/x/a/gv/m;->a:[Lc/m/x/a/gv/o;

    iget v6, v4, Lc/m/x/a/gv/d;->mIndex:I

    aget-object v5, v5, v6

    iput-object v4, v5, Lc/m/x/a/gv/o;->k:Lc/m/x/a/gv/d;

    iput-object v1, v4, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    iput v2, v4, Lc/m/x/a/gv/d;->mBackStackNesting:I

    iput-boolean v2, v4, Lc/m/x/a/gv/d;->mInLayout:Z

    iput-boolean v2, v4, Lc/m/x/a/gv/d;->mAdded:Z

    iput-object v1, v4, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    iget-object v6, v5, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    if-eqz v6, :cond_2

    iget-object v6, v5, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    iget-object v7, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    invoke-virtual {v7}, Lc/m/x/a/gv/g;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    iget-object v5, v5, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    const-string v6, "android:view_state"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v5

    iput-object v5, v4, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p1, Lc/m/x/a/gv/m;->a:[Lc/m/x/a/gv/o;

    array-length v4, v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v3, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    iget-object v3, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    :cond_4
    const/4 v3, 0x0

    :goto_1
    iget-object v4, p1, Lc/m/x/a/gv/m;->a:[Lc/m/x/a/gv/o;

    array-length v4, v4

    const-string v5, ": "

    if-ge v3, v4, :cond_9

    iget-object v4, p1, Lc/m/x/a/gv/m;->a:[Lc/m/x/a/gv/o;

    aget-object v4, v4, v3

    if-eqz v4, :cond_6

    iget-object v6, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iget-object v7, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    invoke-virtual {v4, v6, v7}, Lc/m/x/a/gv/o;->a(Lc/m/x/a/gv/g;Lc/m/x/a/gv/d;)Lc/m/x/a/gv/d;

    move-result-object v6

    sget-boolean v7, Lc/m/x/a/gv/j;->a:Z

    if-eqz v7, :cond_5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "restoreAllState: active #"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    iget-object v5, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v1, v4, Lc/m/x/a/gv/o;->k:Lc/m/x/a/gv/d;

    goto :goto_2

    :cond_6
    iget-object v4, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    if-nez v4, :cond_7

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    :cond_7
    sget-boolean v4, Lc/m/x/a/gv/j;->a:Z

    if-eqz v4, :cond_8

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "restoreAllState: avail #"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    iget-object v4, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_9
    if-eqz p2, :cond_c

    const/4 v3, 0x0

    :goto_3
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_c

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/d;

    iget v6, v4, Lc/m/x/a/gv/d;->mTargetIndex:I

    if-ltz v6, :cond_b

    iget v6, v4, Lc/m/x/a/gv/d;->mTargetIndex:I

    iget-object v7, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_a

    iget-object v6, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    iget v7, v4, Lc/m/x/a/gv/d;->mTargetIndex:I

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/m/x/a/gv/d;

    iput-object v6, v4, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    goto :goto_4

    :cond_a
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Re-attaching retained fragment "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " target no longer exists: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v4, Lc/m/x/a/gv/d;->mTargetIndex:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v1, v4, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    :cond_b
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_c
    iget-object p2, p1, Lc/m/x/a/gv/m;->b:[I

    if-eqz p2, :cond_10

    new-instance p2, Ljava/util/ArrayList;

    iget-object v3, p1, Lc/m/x/a/gv/m;->b:[I

    array-length v3, v3

    invoke-direct {p2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    const/4 p2, 0x0

    :goto_5
    iget-object v3, p1, Lc/m/x/a/gv/m;->b:[I

    array-length v3, v3

    if-ge p2, v3, :cond_11

    iget-object v3, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    iget-object v4, p1, Lc/m/x/a/gv/m;->b:[I

    aget v4, v4, p2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/m/x/a/gv/d;

    if-nez v3, :cond_d

    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "No instantiated fragment for index #"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p1, Lc/m/x/a/gv/m;->b:[I

    aget v7, v7, p2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    :cond_d
    const/4 v4, 0x1

    iput-boolean v4, v3, Lc/m/x/a/gv/d;->mAdded:Z

    sget-boolean v4, Lc/m/x/a/gv/j;->a:Z

    if-eqz v4, :cond_e

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "restoreAllState: added #"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    iget-object v4, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    iget-object v4, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Already added!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    iput-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    :cond_11
    iget-object p2, p1, Lc/m/x/a/gv/m;->c:[Lc/m/x/a/gv/b;

    if-eqz p2, :cond_14

    new-instance p2, Ljava/util/ArrayList;

    iget-object v1, p1, Lc/m/x/a/gv/m;->c:[Lc/m/x/a/gv/b;

    array-length v1, v1

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    const/4 p2, 0x0

    :goto_6
    iget-object v1, p1, Lc/m/x/a/gv/m;->c:[Lc/m/x/a/gv/b;

    array-length v1, v1

    if-ge p2, v1, :cond_15

    iget-object v1, p1, Lc/m/x/a/gv/m;->c:[Lc/m/x/a/gv/b;

    aget-object v1, v1, p2

    invoke-virtual {v1, p0}, Lc/m/x/a/gv/b;->a(Lc/m/x/a/gv/j;)Lc/m/x/a/gv/a;

    move-result-object v1

    sget-boolean v3, Lc/m/x/a/gv/j;->a:Z

    if-eqz v3, :cond_12

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "restoreAllState: back stack #"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " (index "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lc/m/x/a/gv/a;->o:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/io/PrintWriter;

    new-instance v4, Lc/m/x/a/gv/ac;

    invoke-direct {v4, v0}, Lc/m/x/a/gv/ac;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    const-string v4, "  "

    invoke-virtual {v1, v4, v3, v2}, Lc/m/x/a/gv/a;->a(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    :cond_12
    iget-object v3, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v3, v1, Lc/m/x/a/gv/a;->o:I

    if-ltz v3, :cond_13

    iget v3, v1, Lc/m/x/a/gv/a;->o:I

    invoke-direct {p0, v3, v1}, Lc/m/x/a/gv/j;->a(ILc/m/x/a/gv/a;)V

    :cond_13
    add-int/lit8 p2, p2, 0x1

    goto :goto_6

    :cond_14
    iput-object v1, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    :cond_15
    :goto_7
    return-void
.end method

.method final a(Lc/m/x/a/gv/a;)V
    .locals 1

    iget-object v0, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lc/m/x/a/gv/j;->q()V

    return-void
.end method

.method public final a(Lc/m/x/a/gv/d;)V
    .locals 7

    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mDeferStart:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lc/m/x/a/gv/j;->e:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc/m/x/a/gv/j;->v:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mDeferStart:Z

    iget v3, p0, Lc/m/x/a/gv/j;->n:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    :cond_1
    return-void
.end method

.method public final a(Lc/m/x/a/gv/d;II)V
    .locals 8

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "remove: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " nesting="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lc/m/x/a/gv/d;->mBackStackNesting:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p1}, Lc/m/x/a/gv/d;->isInBackStack()Z

    move-result v4

    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mDetached:Z

    if-eqz v0, :cond_2

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_3
    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mHasMenu:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mMenuVisible:Z

    if-eqz v0, :cond_4

    iput-boolean v1, p0, Lc/m/x/a/gv/j;->r:Z

    :cond_4
    const/4 v0, 0x0

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mAdded:Z

    iput-boolean v1, p1, Lc/m/x/a/gv/d;->mRemoving:Z

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v2 .. v7}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    return-void
.end method

.method final a(Lc/m/x/a/gv/d;IIIZ)V
    .locals 16

    move-object/from16 v1, p1

    move/from16 v6, p3

    move/from16 v7, p4

    iget-boolean v0, v1, Lc/m/x/a/gv/d;->mAdded:Z

    const/4 v8, 0x1

    if-eqz v0, :cond_1

    iget-boolean v0, v1, Lc/m/x/a/gv/d;->mDetached:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move/from16 v0, p2

    goto :goto_1

    :cond_1
    :goto_0
    move/from16 v0, p2

    if-le v0, v8, :cond_2

    const/4 v0, 0x1

    :cond_2
    :goto_1
    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mRemoving:Z

    if-eqz v2, :cond_3

    iget v2, v1, Lc/m/x/a/gv/d;->mState:I

    if-le v0, v2, :cond_3

    iget v0, v1, Lc/m/x/a/gv/d;->mState:I

    :cond_3
    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mDeferStart:Z

    const/4 v9, 0x4

    const/4 v10, 0x3

    if-eqz v2, :cond_4

    iget v2, v1, Lc/m/x/a/gv/d;->mState:I

    if-ge v2, v9, :cond_4

    if-le v0, v10, :cond_4

    const/4 v11, 0x3

    goto :goto_2

    :cond_4
    move v11, v0

    :goto_2
    iget v0, v1, Lc/m/x/a/gv/d;->mState:I

    const-string v12, "Fragment "

    const/4 v13, 0x2

    const/4 v14, 0x0

    const-string v15, "FragmentManager"

    const/4 v2, 0x0

    if-ge v0, v11, :cond_21

    iget-boolean v0, v1, Lc/m/x/a/gv/d;->mFromLayout:Z

    if-eqz v0, :cond_5

    iget-boolean v0, v1, Lc/m/x/a/gv/d;->mInLayout:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, v1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    if-eqz v0, :cond_6

    iput-object v2, v1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    move-object v0, v2

    iget v2, v1, Lc/m/x/a/gv/d;->mStateAfterAnimating:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    goto :goto_3

    :cond_6
    move-object/from16 v0, p0

    :goto_3
    iget v2, v1, Lc/m/x/a/gv/d;->mState:I

    const/16 v3, 0x8

    if-eqz v2, :cond_a

    if-eq v2, v8, :cond_9

    if-eq v2, v13, :cond_8

    if-eq v2, v10, :cond_8

    if-eq v2, v9, :cond_7

    goto/16 :goto_b

    :cond_7
    const/4 v5, 0x0

    goto/16 :goto_9

    :cond_8
    const/4 v5, 0x0

    goto/16 :goto_8

    :cond_9
    const/4 v5, 0x0

    goto/16 :goto_5

    :cond_a
    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_b

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "moveto CREATED: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    if-eqz v2, :cond_d

    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    const-string v4, "android:view_state"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v2

    iput-object v2, v1, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    const-string v4, "android:target_state"

    invoke-direct {v0, v2, v4}, Lc/m/x/a/gv/j;->a(Landroid/os/Bundle;Ljava/lang/String;)Lc/m/x/a/gv/d;

    move-result-object v2

    iput-object v2, v1, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    iget-object v2, v1, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    if-eqz v2, :cond_c

    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    const-string v4, "android:target_req_state"

    invoke-virtual {v2, v4, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lc/m/x/a/gv/d;->mTargetRequestCode:I

    :cond_c
    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    const-string v4, "android:user_visible_hint"

    invoke-virtual {v2, v4, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v1, Lc/m/x/a/gv/d;->mUserVisibleHint:Z

    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mUserVisibleHint:Z

    if-nez v2, :cond_d

    iput-boolean v8, v1, Lc/m/x/a/gv/d;->mDeferStart:Z

    if-le v11, v10, :cond_d

    const/4 v11, 0x3

    :cond_d
    iget-object v2, v0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iput-object v2, v1, Lc/m/x/a/gv/d;->mActivity:Lc/m/x/a/gv/g;

    iget-object v2, v0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    iput-object v2, v1, Lc/m/x/a/gv/d;->mParentFragment:Lc/m/x/a/gv/d;

    iget-object v2, v0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    if-eqz v2, :cond_e

    iget-object v2, v2, Lc/m/x/a/gv/d;->mChildFragmentManager:Lc/m/x/a/gv/j;

    goto :goto_4

    :cond_e
    iget-object v2, v0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iget-object v2, v2, Lc/m/x/a/gv/g;->b:Lc/m/x/a/gv/j;

    :goto_4
    iput-object v2, v1, Lc/m/x/a/gv/d;->mFragmentManager:Lc/m/x/a/gv/j;

    iput-boolean v14, v1, Lc/m/x/a/gv/d;->mCalled:Z

    iget-object v2, v0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    invoke-virtual {v1, v2}, Lc/m/x/a/gv/d;->onAttach(Landroid/app/Activity;)V

    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mCalled:Z

    if-eqz v2, :cond_20

    iget-object v2, v1, Lc/m/x/a/gv/d;->mParentFragment:Lc/m/x/a/gv/d;

    if-nez v2, :cond_f

    invoke-static {}, Lc/m/x/a/gv/g;->b()V

    :cond_f
    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mRetaining:Z

    if-nez v2, :cond_10

    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v2}, Lc/m/x/a/gv/d;->performCreate(Landroid/os/Bundle;)V

    :cond_10
    iput-boolean v14, v1, Lc/m/x/a/gv/d;->mRetaining:Z

    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mFromLayout:Z

    if-eqz v2, :cond_9

    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v2}, Lc/m/x/a/gv/d;->getLayoutInflater(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v2

    iget-object v4, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v4}, Lc/m/x/a/gv/d;->performCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v2, :cond_12

    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iput-object v2, v1, Lc/m/x/a/gv/d;->mInnerView:Landroid/view/View;

    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-static {v2}, Lc/m/x/a/gv/t;->a(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v2

    iput-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mHidden:Z

    if-eqz v2, :cond_11

    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_11
    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iget-object v4, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v2, v4}, Lc/m/x/a/gv/d;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    goto :goto_5

    :cond_12
    iput-object v5, v1, Lc/m/x/a/gv/d;->mInnerView:Landroid/view/View;

    :goto_5
    if-le v11, v8, :cond_1c

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_13

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "moveto ACTIVITY_CREATED: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mFromLayout:Z

    if-nez v2, :cond_1a

    iget v2, v1, Lc/m/x/a/gv/d;->mContainerId:I

    if-eqz v2, :cond_14

    iget-object v2, v0, Lc/m/x/a/gv/j;->p:Lc/m/x/a/gv/h;

    iget v4, v1, Lc/m/x/a/gv/d;->mContainerId:I

    invoke-interface {v2, v4}, Lc/m/x/a/gv/h;->a(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_15

    iget-boolean v4, v1, Lc/m/x/a/gv/d;->mRestored:Z

    if-nez v4, :cond_15

    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "No view found for id 0x"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v13, v1, Lc/m/x/a/gv/d;->mContainerId:I

    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " ("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    iget v14, v1, Lc/m/x/a/gv/d;->mContainerId:I

    invoke-virtual {v13, v14}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ") for fragment "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v4, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v4}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    goto :goto_6

    :cond_14
    move-object v2, v5

    :cond_15
    :goto_6
    iput-object v2, v1, Lc/m/x/a/gv/d;->mContainer:Landroid/view/ViewGroup;

    iget-object v4, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v4}, Lc/m/x/a/gv/d;->getLayoutInflater(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v4

    iget-object v12, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v4, v2, v12}, Lc/m/x/a/gv/d;->performCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object v4

    iput-object v4, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iget-object v4, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v4, :cond_19

    iget-object v4, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iput-object v4, v1, Lc/m/x/a/gv/d;->mInnerView:Landroid/view/View;

    iget-object v4, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-static {v4}, Lc/m/x/a/gv/t;->a(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v4

    iput-object v4, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v2, :cond_17

    invoke-direct {v0, v1, v6, v8, v7}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IZI)Landroid/view/animation/Animation;

    move-result-object v4

    if-eqz v4, :cond_16

    iget-object v6, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {v6, v4}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_16
    iget-object v4, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_17
    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mHidden:Z

    if-eqz v2, :cond_18

    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_18
    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iget-object v3, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v2, v3}, Lc/m/x/a/gv/d;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    goto :goto_7

    :cond_19
    iput-object v5, v1, Lc/m/x/a/gv/d;->mInnerView:Landroid/view/View;

    :cond_1a
    :goto_7
    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v2}, Lc/m/x/a/gv/d;->performActivityCreated(Landroid/os/Bundle;)V

    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v2, :cond_1b

    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    invoke-virtual {v1, v2}, Lc/m/x/a/gv/d;->restoreViewState(Landroid/os/Bundle;)V

    :cond_1b
    iput-object v5, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    :cond_1c
    :goto_8
    if-le v11, v10, :cond_1e

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_1d

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "moveto STARTED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performStart()V

    :cond_1e
    :goto_9
    if-le v11, v9, :cond_37

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_1f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "moveto RESUMED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    iput-boolean v8, v1, Lc/m/x/a/gv/d;->mResumed:Z

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performResume()V

    iput-object v5, v1, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    iput-object v5, v1, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    goto/16 :goto_b

    :cond_20
    new-instance v2, Lc/m/x/a/gv/u;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onAttach()"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lc/m/x/a/gv/u;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_21
    move-object/from16 v0, p0

    move-object v5, v2

    iget v2, v1, Lc/m/x/a/gv/d;->mState:I

    if-le v2, v11, :cond_37

    iget v2, v1, Lc/m/x/a/gv/d;->mState:I

    if-eq v2, v8, :cond_2e

    if-eq v2, v13, :cond_28

    if-eq v2, v10, :cond_26

    if-eq v2, v9, :cond_24

    const/4 v3, 0x5

    if-eq v2, v3, :cond_22

    goto/16 :goto_b

    :cond_22
    if-ge v11, v3, :cond_24

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_23

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "movefrom RESUMED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_23
    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performPause()V

    iput-boolean v14, v1, Lc/m/x/a/gv/d;->mResumed:Z

    :cond_24
    if-ge v11, v9, :cond_26

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_25

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "movefrom STARTED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performStop()V

    :cond_26
    if-ge v11, v10, :cond_28

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_27

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "movefrom STOPPED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performReallyStop()V

    :cond_28
    if-ge v11, v13, :cond_2e

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_29

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "movefrom ACTIVITY_CREATED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v2, :cond_2a

    iget-object v2, v0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    invoke-virtual {v2}, Lc/m/x/a/gv/g;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_2a

    iget-object v2, v1, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    if-nez v2, :cond_2a

    invoke-direct/range {p0 .. p1}, Lc/m/x/a/gv/j;->c(Lc/m/x/a/gv/d;)V

    :cond_2a
    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performDestroyView()V

    iget-object v2, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v2, :cond_2d

    iget-object v2, v1, Lc/m/x/a/gv/d;->mContainer:Landroid/view/ViewGroup;

    if-eqz v2, :cond_2d

    iget v2, v0, Lc/m/x/a/gv/j;->n:I

    if-lez v2, :cond_2b

    iget-boolean v2, v0, Lc/m/x/a/gv/j;->t:Z

    if-nez v2, :cond_2b

    invoke-direct {v0, v1, v6, v14, v7}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IZI)Landroid/view/animation/Animation;

    move-result-object v2

    goto :goto_a

    :cond_2b
    move-object v2, v5

    :goto_a
    if-eqz v2, :cond_2c

    iget-object v3, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iput-object v3, v1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    iput v11, v1, Lc/m/x/a/gv/d;->mStateAfterAnimating:I

    new-instance v3, Lc/m/x/a/gv/l;

    invoke-direct {v3, v0, v1}, Lc/m/x/a/gv/l;-><init>(Lc/m/x/a/gv/j;Lc/m/x/a/gv/d;)V

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v3, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_2c
    iget-object v2, v1, Lc/m/x/a/gv/d;->mContainer:Landroid/view/ViewGroup;

    iget-object v3, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2d
    iput-object v5, v1, Lc/m/x/a/gv/d;->mContainer:Landroid/view/ViewGroup;

    iput-object v5, v1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    iput-object v5, v1, Lc/m/x/a/gv/d;->mInnerView:Landroid/view/View;

    :cond_2e
    if-gtz v11, :cond_37

    iget-boolean v2, v0, Lc/m/x/a/gv/j;->t:Z

    if-eqz v2, :cond_2f

    iget-object v2, v1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    if-eqz v2, :cond_2f

    iget-object v2, v1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    iput-object v5, v1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->clearAnimation()V

    :cond_2f
    iget-object v2, v1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    if-eqz v2, :cond_30

    iput v11, v1, Lc/m/x/a/gv/d;->mStateAfterAnimating:I

    goto/16 :goto_c

    :cond_30
    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_31

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "movefrom CREATED: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_31
    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mRetaining:Z

    if-nez v2, :cond_32

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performDestroy()V

    :cond_32
    iput-boolean v14, v1, Lc/m/x/a/gv/d;->mCalled:Z

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->onDetach()V

    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mCalled:Z

    if-eqz v2, :cond_36

    if-nez p5, :cond_37

    iget-boolean v2, v1, Lc/m/x/a/gv/d;->mRetaining:Z

    if-nez v2, :cond_35

    iget v2, v1, Lc/m/x/a/gv/d;->mIndex:I

    if-ltz v2, :cond_37

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_33

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Freeing fragment index "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    iget-object v2, v0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    iget v3, v1, Lc/m/x/a/gv/d;->mIndex:I

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    if-nez v2, :cond_34

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    :cond_34
    iget-object v2, v0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    iget v3, v1, Lc/m/x/a/gv/d;->mIndex:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iget-object v3, v1, Lc/m/x/a/gv/d;->mWho:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lc/m/x/a/gv/g;->a(Ljava/lang/String;)V

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->initState()V

    goto :goto_b

    :cond_35
    iput-object v5, v1, Lc/m/x/a/gv/d;->mActivity:Lc/m/x/a/gv/g;

    iput-object v5, v1, Lc/m/x/a/gv/d;->mFragmentManager:Lc/m/x/a/gv/j;

    goto :goto_b

    :cond_36
    new-instance v2, Lc/m/x/a/gv/u;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onDetach()"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lc/m/x/a/gv/u;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_37
    :goto_b
    move v8, v11

    :goto_c
    iput v8, v1, Lc/m/x/a/gv/d;->mState:I

    return-void
.end method

.method public final a(Lc/m/x/a/gv/d;Z)V
    .locals 4

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    :cond_0
    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    const-string v1, "FragmentManager"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "add: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget v0, p1, Lc/m/x/a/gv/d;->mIndex:I

    const/4 v2, 0x1

    if-gez v0, :cond_5

    iget-object v0, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v3, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    invoke-virtual {p1, v0, v3}, Lc/m/x/a/gv/d;->setIndex(ILc/m/x/a/gv/d;)V

    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    iget v3, p1, Lc/m/x/a/gv/d;->mIndex:I

    invoke-virtual {v0, v3, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    if-nez v0, :cond_4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    :cond_4
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v3, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    invoke-virtual {p1, v0, v3}, Lc/m/x/a/gv/d;->setIndex(ILc/m/x/a/gv/d;)V

    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Allocated fragment index "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mDetached:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-boolean v2, p1, Lc/m/x/a/gv/d;->mAdded:Z

    const/4 v0, 0x0

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mRemoving:Z

    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mHasMenu:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mMenuVisible:Z

    if-eqz v0, :cond_6

    iput-boolean v2, p0, Lc/m/x/a/gv/j;->r:Z

    :cond_6
    if-eqz p2, :cond_8

    invoke-virtual {p0, p1}, Lc/m/x/a/gv/j;->b(Lc/m/x/a/gv/d;)V

    return-void

    :cond_7
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fragment already added: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_8
    return-void
.end method

.method public final a(Lc/m/x/a/gv/g;Lc/m/x/a/gv/h;Lc/m/x/a/gv/d;)V
    .locals 1

    iget-object v0, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    if-nez v0, :cond_0

    iput-object p1, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iput-object p2, p0, Lc/m/x/a/gv/j;->p:Lc/m/x/a/gv/h;

    iput-object p3, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Already attached"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "Active Fragments in "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, ":"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    iget-object v4, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/d;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, "  #"

    invoke-virtual {p3, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(I)V

    const-string v5, ": "

    invoke-virtual {p3, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    if-eqz v4, :cond_0

    invoke-virtual {v4, v0, p2, p3, p4}, Lc/m/x/a/gv/d;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_2

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p4, "Added Fragments:"

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p4, 0x0

    :goto_1
    if-ge p4, p2, :cond_2

    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "  #"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(I)V

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lc/m/x/a/gv/j;->j:Ljava/util/ArrayList;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_3

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p4, "Fragments Created Menus:"

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p4, 0x0

    :goto_2
    if-ge p4, p2, :cond_3

    iget-object v1, p0, Lc/m/x/a/gv/j;->j:Ljava/util/ArrayList;

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "  #"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(I)V

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_2

    :cond_3
    iget-object p2, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_4

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p4, "Back Stack:"

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p4, 0x0

    :goto_3
    if-ge p4, p2, :cond_4

    iget-object v1, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/a;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "  #"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(I)V

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v1}, Lc/m/x/a/gv/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {v1, v0, p3}, Lc/m/x/a/gv/a;->a(Ljava/lang/String;Ljava/io/PrintWriter;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_3

    :cond_4
    monitor-enter p0

    :try_start_0
    iget-object p2, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_5

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p4, "Back Stack Indices:"

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p4, 0x0

    :goto_4
    if-ge p4, p2, :cond_5

    iget-object v0, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/m/x/a/gv/a;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "  #"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(I)V

    const-string v1, ": "

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_4

    :cond_5
    iget-object p2, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_6

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "mAvailBackStackIndices: "

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_6
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p2, p0, Lc/m/x/a/gv/j;->c:Ljava/util/ArrayList;

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_7

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p4, "Pending Actions:"

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_5
    if-ge v2, p2, :cond_7

    iget-object p4, p0, Lc/m/x/a/gv/j;->c:Ljava/util/ArrayList;

    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Runnable;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "  #"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(I)V

    const-string v0, ": "

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_7
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "FragmentManager misc state:"

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mActivity="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mContainer="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lc/m/x/a/gv/j;->p:Lc/m/x/a/gv/h;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    iget-object p2, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    if-eqz p2, :cond_8

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mParent="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_8
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mCurState="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget p2, p0, Lc/m/x/a/gv/j;->n:I

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(I)V

    const-string p2, " mStateSaved="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Lc/m/x/a/gv/j;->s:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Z)V

    const-string p2, " mDestroyed="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Lc/m/x/a/gv/j;->t:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Z)V

    iget-boolean p2, p0, Lc/m/x/a/gv/j;->r:Z

    if-eqz p2, :cond_9

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mNeedMenuInvalidate="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Lc/m/x/a/gv/j;->r:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Z)V

    :cond_9
    iget-object p2, p0, Lc/m/x/a/gv/j;->u:Ljava/lang/String;

    if-eqz p2, :cond_a

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mNoTransactionsBecause="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Lc/m/x/a/gv/j;->u:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_a
    iget-object p2, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    if-eqz p2, :cond_b

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_b

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p1, "  mAvailIndices: "

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p1, p0, Lc/m/x/a/gv/j;->h:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_b
    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a()Z
    .locals 3

    iget-boolean v0, p0, Lc/m/x/a/gv/j;->s:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lc/m/x/a/gv/j;->u:Ljava/lang/String;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lc/m/x/a/gv/j;->c()Z

    iget-object v0, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iget-object v0, v0, Lc/m/x/a/gv/g;->a:Landroid/os/Handler;

    iget-object v0, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-gez v0, :cond_1

    return v1

    :cond_1
    iget-object v1, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/m/x/a/gv/a;

    invoke-virtual {v0}, Lc/m/x/a/gv/a;->a()V

    invoke-direct {p0}, Lc/m/x/a/gv/j;->q()V

    return v2

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can not perform this action inside of "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lc/m/x/a/gv/j;->u:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can not perform this action after onSaveInstanceState"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final a(Landroid/view/Menu;)Z
    .locals 3

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/gv/d;

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Lc/m/x/a/gv/d;->performPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    return v1
.end method

.method public final a(Landroid/view/Menu;Landroid/view/MenuInflater;)Z
    .locals 6

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_0
    iget-object v4, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v0, v4, :cond_3

    iget-object v4, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/d;

    if-eqz v4, :cond_1

    invoke-virtual {v4, p1, p2}, Lc/m/x/a/gv/d;->performCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)Z

    move-result v5

    if-eqz v5, :cond_1

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :cond_3
    iget-object p1, p0, Lc/m/x/a/gv/j;->j:Ljava/util/ArrayList;

    if-eqz p1, :cond_6

    :goto_1
    iget-object p1, p0, Lc/m/x/a/gv/j;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v2, p1, :cond_6

    iget-object p1, p0, Lc/m/x/a/gv/j;->j:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_4

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    :cond_4
    invoke-virtual {p1}, Lc/m/x/a/gv/d;->onDestroyOptionsMenu()V

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    iput-object v1, p0, Lc/m/x/a/gv/j;->j:Ljava/util/ArrayList;

    return v3
.end method

.method public final a(Landroid/view/MenuItem;)Z
    .locals 3

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/gv/d;

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Lc/m/x/a/gv/d;->performOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public final b(Ljava/lang/String;)Lc/m/x/a/gv/d;
    .locals 2

    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lc/m/x/a/gv/d;->findFragmentByWho(Ljava/lang/String;)Lc/m/x/a/gv/d;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method final b()V
    .locals 2

    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_1

    invoke-virtual {p0, v1}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public final b(I)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->k:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    :cond_0
    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Freeing back stack index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "FragmentManager"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/j;->l:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final b(Landroid/view/Menu;)V
    .locals 2

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lc/m/x/a/gv/d;->performOptionsMenuClosed(Landroid/view/Menu;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method final b(Lc/m/x/a/gv/d;)V
    .locals 6

    iget v2, p0, Lc/m/x/a/gv/j;->n:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    return-void
.end method

.method public final b(Lc/m/x/a/gv/d;II)V
    .locals 2

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hide: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mHidden:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mHidden:Z

    iget-object v1, p1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1, p3}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IZI)Landroid/view/animation/Animation;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p3, p1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {p3, p2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_1
    iget-object p2, p1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    iget-boolean p2, p1, Lc/m/x/a/gv/d;->mAdded:Z

    if-eqz p2, :cond_3

    iget-boolean p2, p1, Lc/m/x/a/gv/d;->mHasMenu:Z

    if-eqz p2, :cond_3

    iget-boolean p2, p1, Lc/m/x/a/gv/d;->mMenuVisible:Z

    if-eqz p2, :cond_3

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->r:Z

    :cond_3
    invoke-virtual {p1, v0}, Lc/m/x/a/gv/d;->onHiddenChanged(Z)V

    :cond_4
    return-void
.end method

.method public final b(Landroid/view/MenuItem;)Z
    .locals 3

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/gv/d;

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Lc/m/x/a/gv/d;->performContextItemSelected(Landroid/view/MenuItem;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public final c(Lc/m/x/a/gv/d;II)V
    .locals 3

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "show: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mHidden:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mHidden:Z

    iget-object v1, p1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-direct {p0, p1, p2, v2, p3}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IZI)Landroid/view/animation/Animation;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p3, p1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {p3, p2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_1
    iget-object p2, p1, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    iget-boolean p2, p1, Lc/m/x/a/gv/d;->mAdded:Z

    if-eqz p2, :cond_3

    iget-boolean p2, p1, Lc/m/x/a/gv/d;->mHasMenu:Z

    if-eqz p2, :cond_3

    iget-boolean p2, p1, Lc/m/x/a/gv/d;->mMenuVisible:Z

    if-eqz p2, :cond_3

    iput-boolean v2, p0, Lc/m/x/a/gv/j;->r:Z

    :cond_3
    invoke-virtual {p1, v0}, Lc/m/x/a/gv/d;->onHiddenChanged(Z)V

    :cond_4
    return-void
.end method

.method public final c()Z
    .locals 6

    iget-boolean v0, p0, Lc/m/x/a/gv/j;->e:Z

    if-nez v0, :cond_9

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iget-object v1, v1, Lc/m/x/a/gv/g;->a:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lc/m/x/a/gv/j;->c:Ljava/util/ArrayList;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, p0, Lc/m/x/a/gv/j;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Lc/m/x/a/gv/j;->d:[Ljava/lang/Runnable;

    if-eqz v2, :cond_1

    array-length v2, v2

    if-ge v2, v1, :cond_2

    :cond_1
    new-array v2, v1, [Ljava/lang/Runnable;

    iput-object v2, p0, Lc/m/x/a/gv/j;->d:[Ljava/lang/Runnable;

    :cond_2
    iget-object v2, p0, Lc/m/x/a/gv/j;->c:Ljava/util/ArrayList;

    iget-object v3, p0, Lc/m/x/a/gv/j;->d:[Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-object v2, p0, Lc/m/x/a/gv/j;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iget-object v2, v2, Lc/m/x/a/gv/g;->a:Landroid/os/Handler;

    iget-object v3, p0, Lc/m/x/a/gv/j;->y:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    iput-boolean v2, p0, Lc/m/x/a/gv/j;->e:Z

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_3

    iget-object v4, p0, Lc/m/x/a/gv/j;->d:[Ljava/lang/Runnable;

    aget-object v4, v4, v3

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    iget-object v4, p0, Lc/m/x/a/gv/j;->d:[Ljava/lang/Runnable;

    const/4 v5, 0x0

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    iput-boolean v0, p0, Lc/m/x/a/gv/j;->e:Z

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-boolean v2, p0, Lc/m/x/a/gv/j;->v:Z

    if-eqz v2, :cond_7

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3
    iget-object v4, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_6

    iget-object v4, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/d;

    if-eqz v4, :cond_5

    iget-object v5, v4, Lc/m/x/a/gv/d;->mLoaderManager:Lc/m/x/a/gv/s;

    if-eqz v5, :cond_5

    iget-object v4, v4, Lc/m/x/a/gv/d;->mLoaderManager:Lc/m/x/a/gv/s;

    invoke-virtual {v4}, Lc/m/x/a/gv/s;->a()Z

    move-result v4

    or-int/2addr v3, v4

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_6
    if-nez v3, :cond_7

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->v:Z

    invoke-virtual {p0}, Lc/m/x/a/gv/j;->b()V

    :cond_7
    return v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must be called from main thread of process"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Recursive entry to executePendingTransactions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final d()Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lc/m/x/a/gv/d;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    iget-object v2, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/gv/d;

    if-eqz v2, :cond_2

    iget-boolean v3, v2, Lc/m/x/a/gv/d;->mRetainInstance:Z

    if-eqz v3, :cond_2

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    iput-boolean v3, v2, Lc/m/x/a/gv/d;->mRetaining:Z

    iget-object v3, v2, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    iget v3, v3, Lc/m/x/a/gv/d;->mIndex:I

    goto :goto_1

    :cond_1
    const/4 v3, -0x1

    :goto_1
    iput v3, v2, Lc/m/x/a/gv/d;->mTargetIndex:I

    sget-boolean v3, Lc/m/x/a/gv/j;->a:Z

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "retainNonConfig: keeping retained "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "FragmentManager"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public final d(Lc/m/x/a/gv/d;II)V
    .locals 7

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    const-string v1, "FragmentManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "detach: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mDetached:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mDetached:Z

    iget-boolean v2, p1, Lc/m/x/a/gv/d;->mAdded:Z

    if-eqz v2, :cond_4

    iget-object v2, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v2, :cond_2

    sget-boolean v2, Lc/m/x/a/gv/j;->a:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "remove from detach: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2
    iget-boolean v1, p1, Lc/m/x/a/gv/d;->mHasMenu:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p1, Lc/m/x/a/gv/d;->mMenuVisible:Z

    if-eqz v1, :cond_3

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->r:Z

    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mAdded:Z

    const/4 v3, 0x1

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v1 .. v6}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    :cond_4
    return-void
.end method

.method final e()Landroid/os/Parcelable;
    .locals 15

    invoke-virtual {p0}, Lc/m/x/a/gv/j;->c()Z

    sget-boolean v0, Lc/m/x/a/gv/j;->b:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lc/m/x/a/gv/j;->s:Z

    :cond_0
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_5

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [Lc/m/x/a/gv/o;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const-string v7, " has cleared index: "

    const-string v8, "Failure saving state: active "

    const-string v9, ": "

    const-string v10, "FragmentManager"

    if-ge v5, v0, :cond_11

    iget-object v11, p0, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lc/m/x/a/gv/d;

    if-eqz v11, :cond_10

    iget v6, v11, Lc/m/x/a/gv/d;->mIndex:I

    if-gez v6, :cond_2

    new-instance v6, Ljava/lang/IllegalStateException;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v11, Lc/m/x/a/gv/d;->mIndex:I

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v6}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    :cond_2
    new-instance v6, Lc/m/x/a/gv/o;

    invoke-direct {v6, v11}, Lc/m/x/a/gv/o;-><init>(Lc/m/x/a/gv/d;)V

    aput-object v6, v3, v5

    iget v7, v11, Lc/m/x/a/gv/d;->mState:I

    if-lez v7, :cond_d

    iget-object v7, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    if-nez v7, :cond_d

    iget-object v7, p0, Lc/m/x/a/gv/j;->w:Landroid/os/Bundle;

    if-nez v7, :cond_3

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    iput-object v7, p0, Lc/m/x/a/gv/j;->w:Landroid/os/Bundle;

    :cond_3
    iget-object v7, p0, Lc/m/x/a/gv/j;->w:Landroid/os/Bundle;

    invoke-virtual {v11, v7}, Lc/m/x/a/gv/d;->performSaveInstanceState(Landroid/os/Bundle;)V

    iget-object v7, p0, Lc/m/x/a/gv/j;->w:Landroid/os/Bundle;

    invoke-virtual {v7}, Landroid/os/Bundle;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    iget-object v7, p0, Lc/m/x/a/gv/j;->w:Landroid/os/Bundle;

    iput-object v2, p0, Lc/m/x/a/gv/j;->w:Landroid/os/Bundle;

    goto :goto_1

    :cond_4
    move-object v7, v2

    :goto_1
    iget-object v8, v11, Lc/m/x/a/gv/d;->mView:Landroid/view/View;

    if-eqz v8, :cond_5

    invoke-direct {p0, v11}, Lc/m/x/a/gv/j;->c(Lc/m/x/a/gv/d;)V

    :cond_5
    iget-object v8, v11, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    if-eqz v8, :cond_7

    if-nez v7, :cond_6

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    :cond_6
    const-string v8, "android:view_state"

    iget-object v12, v11, Lc/m/x/a/gv/d;->mSavedViewState:Landroid/util/SparseArray;

    invoke-virtual {v7, v8, v12}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    :cond_7
    iget-boolean v8, v11, Lc/m/x/a/gv/d;->mUserVisibleHint:Z

    if-nez v8, :cond_9

    if-nez v7, :cond_8

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    :cond_8
    const-string v8, "android:user_visible_hint"

    iget-boolean v12, v11, Lc/m/x/a/gv/d;->mUserVisibleHint:Z

    invoke-virtual {v7, v8, v12}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_9
    iput-object v7, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    iget-object v7, v11, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    if-eqz v7, :cond_e

    iget-object v7, v11, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    iget v7, v7, Lc/m/x/a/gv/d;->mIndex:I

    if-gez v7, :cond_a

    new-instance v7, Ljava/lang/IllegalStateException;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "Failure saving state: "

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, " has target not in fragment manager: "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v11, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v7}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    :cond_a
    iget-object v7, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    if-nez v7, :cond_b

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    iput-object v7, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    :cond_b
    iget-object v7, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    iget-object v8, v11, Lc/m/x/a/gv/d;->mTarget:Lc/m/x/a/gv/d;

    iget v12, v8, Lc/m/x/a/gv/d;->mIndex:I

    if-gez v12, :cond_c

    new-instance v12, Ljava/lang/IllegalStateException;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Fragment "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v14, " is not currently in the FragmentManager"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v12}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    :cond_c
    const-string v12, "android:target_state"

    iget v8, v8, Lc/m/x/a/gv/d;->mIndex:I

    invoke-virtual {v7, v12, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v7, v11, Lc/m/x/a/gv/d;->mTargetRequestCode:I

    if-eqz v7, :cond_e

    iget-object v7, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    const-string v8, "android:target_req_state"

    iget v12, v11, Lc/m/x/a/gv/d;->mTargetRequestCode:I

    invoke-virtual {v7, v8, v12}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_2

    :cond_d
    iget-object v7, v11, Lc/m/x/a/gv/d;->mSavedFragmentState:Landroid/os/Bundle;

    iput-object v7, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    :cond_e
    :goto_2
    sget-boolean v7, Lc/m/x/a/gv/j;->a:Z

    if-eqz v7, :cond_f

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Saved state of "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v6, Lc/m/x/a/gv/o;->j:Landroid/os/Bundle;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    const/4 v6, 0x1

    :cond_10
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_11
    if-nez v6, :cond_13

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_12

    const-string v0, "saveAllState: no fragments!"

    invoke-static {v10, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    return-object v2

    :cond_13
    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_16

    new-array v1, v0, [I

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v0, :cond_17

    iget-object v6, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/m/x/a/gv/d;

    iget v6, v6, Lc/m/x/a/gv/d;->mIndex:I

    aput v6, v1, v5

    if-gez v6, :cond_14

    new-instance v6, Ljava/lang/IllegalStateException;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v12, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v12, v1, v5

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v6, v11}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v6}, Lc/m/x/a/gv/j;->a(Ljava/lang/RuntimeException;)V

    :cond_14
    sget-boolean v6, Lc/m/x/a/gv/j;->a:Z

    if-eqz v6, :cond_15

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v11, "saveAllState: adding fragment #"

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_16
    move-object v1, v2

    :cond_17
    iget-object v0, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_19

    new-array v2, v0, [Lc/m/x/a/gv/b;

    :goto_4
    if-ge v4, v0, :cond_19

    new-instance v5, Lc/m/x/a/gv/b;

    iget-object v6, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/m/x/a/gv/a;

    invoke-direct {v5, v6}, Lc/m/x/a/gv/b;-><init>(Lc/m/x/a/gv/a;)V

    aput-object v5, v2, v4

    sget-boolean v5, Lc/m/x/a/gv/j;->a:Z

    if-eqz v5, :cond_18

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "saveAllState: adding back stack #"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lc/m/x/a/gv/j;->i:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_19
    new-instance v0, Lc/m/x/a/gv/m;

    invoke-direct {v0}, Lc/m/x/a/gv/m;-><init>()V

    iput-object v3, v0, Lc/m/x/a/gv/m;->a:[Lc/m/x/a/gv/o;

    iput-object v1, v0, Lc/m/x/a/gv/m;->b:[I

    iput-object v2, v0, Lc/m/x/a/gv/m;->c:[Lc/m/x/a/gv/b;

    return-object v0

    :cond_1a
    :goto_5
    return-object v2
.end method

.method public final e(Lc/m/x/a/gv/d;II)V
    .locals 8

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    const-string v1, "FragmentManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "attach: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mDetached:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mDetached:Z

    iget-boolean v0, p1, Lc/m/x/a/gv/d;->mAdded:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-boolean v0, Lc/m/x/a/gv/j;->a:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "add from attach: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    iput-boolean v0, p1, Lc/m/x/a/gv/d;->mAdded:Z

    iget-boolean v1, p1, Lc/m/x/a/gv/d;->mHasMenu:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p1, Lc/m/x/a/gv/d;->mMenuVisible:Z

    if-eqz v1, :cond_3

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->r:Z

    :cond_3
    iget v4, p0, Lc/m/x/a/gv/j;->n:I

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v2 .. v7}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    return-void

    :cond_4
    move-object v3, p1

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Fragment already added: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    return-void
.end method

.method public final f()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->s:Z

    return-void
.end method

.method public final g()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->s:Z

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final h()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->s:Z

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final i()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->s:Z

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final j()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->s:Z

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final k()V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final l()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->s:Z

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final m()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final n()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    return-void
.end method

.method public final o()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc/m/x/a/gv/j;->t:Z

    invoke-virtual {p0}, Lc/m/x/a/gv/j;->c()Z

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lc/m/x/a/gv/j;->d(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    iput-object v0, p0, Lc/m/x/a/gv/j;->p:Lc/m/x/a/gv/h;

    iput-object v0, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    return-void
.end method

.method public final p()V
    .locals 2

    iget-object v0, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lc/m/x/a/gv/j;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/d;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lc/m/x/a/gv/d;->performLowMemory()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "FragmentManager{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/m/x/a/gv/j;->q:Lc/m/x/a/gv/d;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lc/m/x/a/gv/j;->o:Lc/m/x/a/gv/g;

    :goto_0
    invoke-static {v1, v0}, Lc/m/x/a/gv/ab;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    const-string v1, "}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
