.class public Lcom/chartboost/sdk/impl/cv;
.super Lcom/chartboost/sdk/impl/cu;


# instance fields
.field final b:Lcom/chartboost/sdk/impl/cj;


# virtual methods
.method public b()Lcom/chartboost/sdk/impl/cj;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cv;->b:Lcom/chartboost/sdk/impl/cj;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Lcom/chartboost/sdk/impl/cv;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Lcom/chartboost/sdk/impl/cv;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cv;->a:Ljava/lang/String;

    iget-object v2, p1, Lcom/chartboost/sdk/impl/cv;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cv;->b:Lcom/chartboost/sdk/impl/cj;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/cv;->b:Lcom/chartboost/sdk/impl/cj;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cv;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cv;->b:Lcom/chartboost/sdk/impl/cj;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method
