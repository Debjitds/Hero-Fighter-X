.class public Lcom/chartboost/sdk/impl/co;
.super Lcom/chartboost/sdk/impl/cp;


# instance fields
.field private a:I

.field private b:I

.field private c:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/cp;-><init>()V

    const/16 v0, 0x200

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/chartboost/sdk/impl/co;->c:[B

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/co;->a:I

    return v0
.end method

.method public a(Ljava/io/OutputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/chartboost/sdk/impl/co;->c:[B

    const/4 v1, 0x0

    iget v2, p0, Lcom/chartboost/sdk/impl/co;->b:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    iget p1, p0, Lcom/chartboost/sdk/impl/co;->b:I

    return p1
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/co;->a:I

    return-void
.end method

.method public b()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/co;->b:I

    return v0
.end method

.method b(I)V
    .locals 3

    iget v0, p0, Lcom/chartboost/sdk/impl/co;->a:I

    add-int/2addr v0, p1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/co;->c:[B

    array-length v1, p1

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    array-length v1, p1

    mul-int/lit8 v1, v1, 0x2

    if-gt v1, v0, :cond_1

    add-int/lit16 v1, v0, 0x80

    :cond_1
    new-array v0, v1, [B

    iget v1, p0, Lcom/chartboost/sdk/impl/co;->b:I

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/co;->c:[B

    return-void
.end method

.method public write(I)V
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/co;->b(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/co;->c:[B

    iget v1, p0, Lcom/chartboost/sdk/impl/co;->a:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/chartboost/sdk/impl/co;->a:I

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    iget p1, p0, Lcom/chartboost/sdk/impl/co;->b:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chartboost/sdk/impl/co;->b:I

    return-void
.end method

.method public write([B)V
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/chartboost/sdk/impl/co;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .locals 2

    invoke-virtual {p0, p3}, Lcom/chartboost/sdk/impl/co;->b(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/co;->c:[B

    iget v1, p0, Lcom/chartboost/sdk/impl/co;->a:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/chartboost/sdk/impl/co;->a:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/chartboost/sdk/impl/co;->a:I

    iget p2, p0, Lcom/chartboost/sdk/impl/co;->b:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chartboost/sdk/impl/co;->b:I

    return-void
.end method
