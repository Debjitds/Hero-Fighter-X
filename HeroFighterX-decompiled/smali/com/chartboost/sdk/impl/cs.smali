.class public Lcom/chartboost/sdk/impl/cs;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lcom/chartboost/sdk/impl/cs;",
        ">;"
    }
.end annotation


# static fields
.field static final a:Z


# instance fields
.field final b:I

.field final c:Ljava/util/Date;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "DEBUG.DBTIMESTAMP"

    invoke-static {v0}, Ljava/lang/Boolean;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/chartboost/sdk/impl/cs;->a:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/cs;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cs;->c:Ljava/util/Date;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cs;->c:Ljava/util/Date;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v1, v0

    return v1
.end method

.method public a(Lcom/chartboost/sdk/impl/cs;)I
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result v0

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result v0

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result p1

    :goto_0
    sub-int/2addr v0, p1

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cs;->b()I

    move-result v0

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cs;->b()I

    move-result p1

    goto :goto_0
.end method

.method public b()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/cs;->b:I

    return v0
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/chartboost/sdk/impl/cs;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cs;->a(Lcom/chartboost/sdk/impl/cs;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chartboost/sdk/impl/cs;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Lcom/chartboost/sdk/impl/cs;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result v1

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result v3

    if-ne v1, v3, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cs;->b()I

    move-result v1

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cs;->b()I

    move-result p1

    if-ne v1, p1, :cond_1

    return v0

    :cond_1
    return v2
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/chartboost/sdk/impl/cs;->b:I

    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TS time:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cs;->c:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " inc:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/chartboost/sdk/impl/cs;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
