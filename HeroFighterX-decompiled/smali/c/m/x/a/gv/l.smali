.class final Lc/m/x/a/gv/l;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field final synthetic a:Lc/m/x/a/gv/d;

.field final synthetic b:Lc/m/x/a/gv/j;


# direct methods
.method constructor <init>(Lc/m/x/a/gv/j;Lc/m/x/a/gv/d;)V
    .locals 0

    iput-object p1, p0, Lc/m/x/a/gv/l;->b:Lc/m/x/a/gv/j;

    iput-object p2, p0, Lc/m/x/a/gv/l;->a:Lc/m/x/a/gv/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 7

    iget-object p1, p0, Lc/m/x/a/gv/l;->a:Lc/m/x/a/gv/d;

    iget-object p1, p1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lc/m/x/a/gv/l;->a:Lc/m/x/a/gv/d;

    const/4 v0, 0x0

    iput-object v0, p1, Lc/m/x/a/gv/d;->mAnimatingAway:Landroid/view/View;

    iget-object v1, p0, Lc/m/x/a/gv/l;->b:Lc/m/x/a/gv/j;

    iget-object v2, p0, Lc/m/x/a/gv/l;->a:Lc/m/x/a/gv/d;

    iget v3, v2, Lc/m/x/a/gv/d;->mStateAfterAnimating:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Lc/m/x/a/gv/j;->a(Lc/m/x/a/gv/d;IIIZ)V

    :cond_0
    return-void
.end method

.method public final onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public final onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
