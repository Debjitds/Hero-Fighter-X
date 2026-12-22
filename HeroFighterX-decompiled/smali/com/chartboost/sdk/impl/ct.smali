.class public Lcom/chartboost/sdk/impl/ct;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field final a:B

.field final b:[B


# virtual methods
.method public a()B
    .locals 1

    iget-byte v0, p0, Lcom/chartboost/sdk/impl/ct;->a:B

    return v0
.end method

.method public b()[B
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ct;->b:[B

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chartboost/sdk/impl/ct;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/chartboost/sdk/impl/ct;

    iget-byte v1, p0, Lcom/chartboost/sdk/impl/ct;->a:B

    iget-byte v3, p1, Lcom/chartboost/sdk/impl/ct;->a:B

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ct;->b:[B

    iget-object p1, p1, Lcom/chartboost/sdk/impl/ct;->b:[B

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public hashCode()I
    .locals 2

    iget-byte v0, p0, Lcom/chartboost/sdk/impl/ct;->a:B

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ct;->b:[B

    if-eqz v1, :cond_0

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v1

    return v0
.end method
