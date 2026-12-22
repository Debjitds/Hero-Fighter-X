.class Lcom/chartboost/sdk/impl/cq$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/cq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:I

.field b:I


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cq$a;->a()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    return-void
.end method

.method a(I)V
    .locals 1

    div-int/lit16 v0, p1, 0x4000

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    rem-int/lit16 p1, p1, 0x4000

    iput p1, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    return-void
.end method

.method a(Lcom/chartboost/sdk/impl/cq$a;)V
    .locals 1

    iget v0, p1, Lcom/chartboost/sdk/impl/cq$a;->a:I

    iput v0, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    iget p1, p1, Lcom/chartboost/sdk/impl/cq$a;->b:I

    iput p1, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    return-void
.end method

.method b()I
    .locals 2

    iget v0, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    add-int/lit8 v0, v0, 0x1

    mul-int/lit16 v0, v0, 0x4000

    iget v1, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    add-int/2addr v0, v1

    return v0
.end method

.method b(I)V
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    const/16 p1, 0x4000

    if-gt v0, p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "something is wrong"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method c()I
    .locals 2

    iget v0, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    return v0
.end method

.method c(I)I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    if-ge p1, v0, :cond_0

    const/16 p1, 0x4000

    return p1

    :cond_0
    iget p1, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    return p1
.end method

.method d()V
    .locals 2

    iget v0, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    const/16 v1, 0x4000

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "broken"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/chartboost/sdk/impl/cq$a;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/chartboost/sdk/impl/cq$a;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
