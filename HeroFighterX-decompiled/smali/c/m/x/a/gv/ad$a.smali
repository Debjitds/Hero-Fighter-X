.class final Lc/m/x/a/gv/ad$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/m/x/a/gv/ad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final a:I

.field b:I

.field c:I

.field d:Z

.field final synthetic e:Lc/m/x/a/gv/ad;


# direct methods
.method constructor <init>(Lc/m/x/a/gv/ad;I)V
    .locals 1

    iput-object p1, p0, Lc/m/x/a/gv/ad$a;->e:Lc/m/x/a/gv/ad;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/ad$a;->d:Z

    iput p2, p0, Lc/m/x/a/gv/ad$a;->a:I

    invoke-virtual {p1}, Lc/m/x/a/gv/ad;->a()I

    move-result p1

    iput p1, p0, Lc/m/x/a/gv/ad$a;->b:I

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 2

    iget v0, p0, Lc/m/x/a/gv/ad$a;->c:I

    iget v1, p0, Lc/m/x/a/gv/ad$a;->b:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lc/m/x/a/gv/ad$a;->e:Lc/m/x/a/gv/ad;

    iget v1, p0, Lc/m/x/a/gv/ad$a;->c:I

    iget v2, p0, Lc/m/x/a/gv/ad$a;->a:I

    invoke-virtual {v0, v1, v2}, Lc/m/x/a/gv/ad;->a(II)Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lc/m/x/a/gv/ad$a;->c:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lc/m/x/a/gv/ad$a;->c:I

    iput-boolean v2, p0, Lc/m/x/a/gv/ad$a;->d:Z

    return-object v0
.end method

.method public final remove()V
    .locals 2

    iget-boolean v0, p0, Lc/m/x/a/gv/ad$a;->d:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lc/m/x/a/gv/ad$a;->c:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lc/m/x/a/gv/ad$a;->c:I

    iget v1, p0, Lc/m/x/a/gv/ad$a;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lc/m/x/a/gv/ad$a;->b:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lc/m/x/a/gv/ad$a;->d:Z

    iget-object v1, p0, Lc/m/x/a/gv/ad$a;->e:Lc/m/x/a/gv/ad;

    invoke-virtual {v1, v0}, Lc/m/x/a/gv/ad;->a(I)V

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
