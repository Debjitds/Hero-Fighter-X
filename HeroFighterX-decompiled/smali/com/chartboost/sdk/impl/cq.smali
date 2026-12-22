.class public Lcom/chartboost/sdk/impl/cq;
.super Lcom/chartboost/sdk/impl/cp;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/cq$a;
    }
.end annotation


# static fields
.field private static g:Lcom/chartboost/sdk/impl/dh;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/dh<",
            "[B>;"
        }
    .end annotation
.end field


# instance fields
.field final a:[B

.field final b:[C

.field final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field final d:Lcom/chartboost/sdk/impl/cr;

.field private final e:Lcom/chartboost/sdk/impl/cq$a;

.field private final f:Lcom/chartboost/sdk/impl/cq$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chartboost/sdk/impl/cq$1;

    const/16 v1, 0x280

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/cq$1;-><init>(I)V

    sput-object v0, Lcom/chartboost/sdk/impl/cq;->g:Lcom/chartboost/sdk/impl/dh;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/cp;-><init>()V

    const/16 v0, 0x4000

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/chartboost/sdk/impl/cq;->a:[B

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cq;->b:[C

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cq;->c:Ljava/util/List;

    new-instance v0, Lcom/chartboost/sdk/impl/cr;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cr;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cq;->d:Lcom/chartboost/sdk/impl/cr;

    new-instance v0, Lcom/chartboost/sdk/impl/cq$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cq$a;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    new-instance v0, Lcom/chartboost/sdk/impl/cq$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cq$a;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cq;->d()V

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cq$a;->b()I

    move-result v0

    return v0
.end method

.method public a(Ljava/io/OutputStream;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/chartboost/sdk/impl/cq;->c:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_0

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/cq;->b(I)[B

    move-result-object v3

    iget-object v4, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v4, v1}, Lcom/chartboost/sdk/impl/cq$a;->c(I)I

    move-result v4

    invoke-virtual {p1, v3, v0, v4}, Ljava/io/OutputStream;->write([BII)V

    add-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2

    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "out is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/cq$a;->a(I)V

    return-void
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cq$a;->b()I

    move-result v0

    return v0
.end method

.method b(I)[B
    .locals 1

    if-gez p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cq;->a:[B

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public d()V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cq$a;->a()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cq$a;->a()V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cq;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/chartboost/sdk/impl/cq;->g:Lcom/chartboost/sdk/impl/dh;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cq;->c:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/dh;->b(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method e()V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cq$a;->b()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cq$a;->b()I

    move-result v1

    const/16 v2, 0x4000

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    iget v0, v0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cq$a;->d()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cq$a;->a(Lcom/chartboost/sdk/impl/cq$a;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    iget v0, v0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    if-lt v0, v2, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->c:Ljava/util/List;

    sget-object v1, Lcom/chartboost/sdk/impl/cq;->g:Lcom/chartboost/sdk/impl/dh;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/dh;->c()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cq$a;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cq;->f:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cq$a;->a(Lcom/chartboost/sdk/impl/cq$a;)V

    :cond_1
    return-void
.end method

.method f()[B
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    iget v0, v0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/cq;->b(I)[B

    move-result-object v0

    return-object v0
.end method

.method public write(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cq;->f()[B

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/cq$a;->c()I

    move-result v1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cq;->e()V

    return-void
.end method

.method public write([B)V
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/chartboost/sdk/impl/cq;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 3

    :goto_0
    if-lez p3, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cq;->f()[B

    move-result-object v0

    array-length v1, v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    iget v2, v2, Lcom/chartboost/sdk/impl/cq$a;->b:I

    sub-int/2addr v1, v2

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    iget v2, v2, Lcom/chartboost/sdk/impl/cq$a;->b:I

    invoke-static {p1, p2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cq;->e:Lcom/chartboost/sdk/impl/cq$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cq$a;->b(I)V

    sub-int/2addr p3, v1

    add-int/2addr p2, v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cq;->e()V

    goto :goto_0

    :cond_0
    return-void
.end method
