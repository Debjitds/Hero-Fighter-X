.class public final Lcom/google/android/gms/internal/iw;
.super Ljava/lang/Object;


# instance fields
.field private Hp:I

.field private Hq:I

.field private Hr:I

.field private Hs:I

.field private Ht:I

.field private Hu:I

.field private Hv:I

.field private final buffer:[B


# direct methods
.method private constructor <init>([BII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    iput v0, p0, Lcom/google/android/gms/internal/iw;->Ht:I

    const/16 v0, 0x40

    iput v0, p0, Lcom/google/android/gms/internal/iw;->Hu:I

    const/high16 v0, 0x4000000

    iput v0, p0, Lcom/google/android/gms/internal/iw;->Hv:I

    iput-object p1, p0, Lcom/google/android/gms/internal/iw;->buffer:[B

    iput p2, p0, Lcom/google/android/gms/internal/iw;->Hp:I

    add-int/2addr p3, p2

    iput p3, p0, Lcom/google/android/gms/internal/iw;->Hq:I

    iput p2, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    return-void
.end method

.method public static a([BII)Lcom/google/android/gms/internal/iw;
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/iw;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/gms/internal/iw;-><init>([BII)V

    return-object v0
.end method

.method public static n(J)J
    .locals 4

    const/4 v0, 0x1

    ushr-long v0, p0, v0

    const-wide/16 v2, 0x1

    and-long/2addr p0, v2

    neg-long p0, p0

    xor-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public bI(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/iy;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/iw;->Hs:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gk()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1
.end method

.method public bJ(I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/google/android/gms/internal/jb;->bS(I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x3

    const/4 v3, 0x4

    if-eq v0, v2, :cond_2

    if-eq v0, v3, :cond_1

    const/4 p1, 0x5

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->ga()I

    return v1

    :cond_0
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gl()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fV()V

    invoke-static {p1}, Lcom/google/android/gms/internal/jb;->bT(I)I

    move-result p1

    invoke-static {p1, v3}, Lcom/google/android/gms/internal/jb;->g(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/iw;->bI(I)V

    return v1

    :cond_3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fY()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/iw;->bL(I)V

    return v1

    :cond_4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gb()J

    return v1

    :cond_5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fW()I

    return v1
.end method

.method public bK(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_2

    iget v0, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    add-int v1, v0, p1

    iget v2, p0, Lcom/google/android/gms/internal/iw;->Ht:I

    if-gt v1, v2, :cond_1

    iget v1, p0, Lcom/google/android/gms/internal/iw;->Hq:I

    sub-int/2addr v1, v0

    if-gt p1, v1, :cond_0

    new-array v1, p1, [B

    iget-object v2, p0, Lcom/google/android/gms/internal/iw;->buffer:[B

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    return-object v1

    :cond_0
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gg()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1

    :cond_1
    sub-int/2addr v2, v0

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/iw;->bL(I)V

    invoke-static {}, Lcom/google/android/gms/internal/iy;->gg()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1

    :cond_2
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gh()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1
.end method

.method public bL(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_2

    iget v0, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    add-int v1, v0, p1

    iget v2, p0, Lcom/google/android/gms/internal/iw;->Ht:I

    if-gt v1, v2, :cond_1

    iget v1, p0, Lcom/google/android/gms/internal/iw;->Hq:I

    sub-int/2addr v1, v0

    if-gt p1, v1, :cond_0

    add-int/2addr v0, p1

    iput v0, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    return-void

    :cond_0
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gg()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1

    :cond_1
    sub-int/2addr v2, v0

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/iw;->bL(I)V

    invoke-static {}, Lcom/google/android/gms/internal/iy;->gg()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1

    :cond_2
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gh()Lcom/google/android/gms/internal/iy;

    move-result-object p1

    throw p1
.end method

.method public fU()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gc()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/iw;->Hs:I

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fY()I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/iw;->Hs:I

    if-eqz v0, :cond_1

    return v0

    :cond_1
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gj()Lcom/google/android/gms/internal/iy;

    move-result-object v0

    throw v0
.end method

.method public fV()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fU()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/iw;->bJ(I)Z

    move-result v0

    if-nez v0, :cond_0

    :cond_1
    return-void
.end method

.method public fW()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fY()I

    move-result v0

    return v0
.end method

.method public fX()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fZ()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/iw;->n(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public fY()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_0
    and-int/lit8 v0, v0, 0x7f

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v1

    if-ltz v1, :cond_1

    shl-int/lit8 v1, v1, 0x7

    :goto_0
    or-int/2addr v0, v1

    return v0

    :cond_1
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v1

    if-ltz v1, :cond_2

    shl-int/lit8 v1, v1, 0xe

    goto :goto_0

    :cond_2
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0xe

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v1

    if-ltz v1, :cond_3

    shl-int/lit8 v1, v1, 0x15

    goto :goto_0

    :cond_3
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x15

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v1

    shl-int/lit8 v2, v1, 0x1c

    or-int/2addr v0, v2

    if-gez v1, :cond_6

    const/4 v1, 0x0

    :goto_1
    const/4 v2, 0x5

    if-ge v1, v2, :cond_5

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v2

    if-ltz v2, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gi()Lcom/google/android/gms/internal/iy;

    move-result-object v0

    throw v0

    :cond_6
    :goto_2
    return v0
.end method

.method public fZ()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    :goto_0
    const/16 v3, 0x40

    if-ge v0, v3, :cond_1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v3

    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v0

    or-long/2addr v1, v4

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_0

    return-wide v1

    :cond_0
    add-int/lit8 v0, v0, 0x7

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gi()Lcom/google/android/gms/internal/iy;

    move-result-object v0

    throw v0
.end method

.method public ga()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v3

    and-int/lit16 v0, v0, 0xff

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    and-int/lit16 v1, v2, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    and-int/lit16 v1, v3, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method public gb()J
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v4

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v5

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v6

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->gd()B

    move-result v7

    int-to-long v8, v0

    const-wide/16 v10, 0xff

    and-long/2addr v8, v10

    int-to-long v0, v1

    and-long/2addr v0, v10

    const/16 v12, 0x8

    shl-long/2addr v0, v12

    or-long/2addr v0, v8

    int-to-long v8, v2

    and-long/2addr v8, v10

    const/16 v2, 0x10

    shl-long/2addr v8, v2

    or-long/2addr v0, v8

    int-to-long v2, v3

    and-long/2addr v2, v10

    const/16 v8, 0x18

    shl-long/2addr v2, v8

    or-long/2addr v0, v2

    int-to-long v2, v4

    and-long/2addr v2, v10

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, v5

    and-long/2addr v2, v10

    const/16 v4, 0x28

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, v6

    and-long/2addr v2, v10

    const/16 v4, 0x30

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, v7

    and-long/2addr v2, v10

    const/16 v4, 0x38

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public gc()Z
    .locals 2

    iget v0, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    iget v1, p0, Lcom/google/android/gms/internal/iw;->Hq:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public gd()B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    iget v1, p0, Lcom/google/android/gms/internal/iw;->Hq:I

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lcom/google/android/gms/internal/iw;->buffer:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    aget-byte v0, v1, v0

    return v0

    :cond_0
    invoke-static {}, Lcom/google/android/gms/internal/iy;->gg()Lcom/google/android/gms/internal/iy;

    move-result-object v0

    throw v0
.end method

.method public readString()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/iw;->fY()I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/iw;->Hq:I

    iget v2, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    sub-int/2addr v1, v2

    const-string v2, "UTF-8"

    if-gt v0, v1, :cond_0

    if-lez v0, :cond_0

    new-instance v1, Ljava/lang/String;

    iget-object v3, p0, Lcom/google/android/gms/internal/iw;->buffer:[B

    iget v4, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    invoke-direct {v1, v3, v4, v0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iget v2, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/google/android/gms/internal/iw;->Hr:I

    return-object v1

    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/iw;->bK(I)[B

    move-result-object v0

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1
.end method
