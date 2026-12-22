.class public Lcom/chartboost/sdk/impl/cl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/ci;


# instance fields
.field protected a:Lcom/chartboost/sdk/impl/cp;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;I[B)V
    .locals 2

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    array-length p1, p3

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    add-int/lit8 p1, p1, 0x4

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {v1, p1}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {v1, p2}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    add-int/lit8 p1, p1, -0x4

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    :cond_1
    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p1

    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2, p3}, Lcom/chartboost/sdk/impl/cp;->write([B)V

    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p2

    sub-int/2addr p2, p1

    array-length p1, p3

    invoke-static {p2, p1}, Lcom/chartboost/sdk/impl/ca;->a(II)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/Iterable;)V
    .locals 4

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2, v1}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p2, p1, v0}, Lcom/chartboost/sdk/impl/cp;->a(II)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;B)V
    .locals 0

    invoke-virtual {p0, p3, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 3

    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2, v1}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p2, p1, v0}, Lcom/chartboost/sdk/impl/cp;->a(II)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/util/regex/Pattern;)V
    .locals 1

    const/16 v0, 0xb

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    invoke-virtual {p2}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cl;->c(Ljava/lang/String;)I

    invoke-virtual {p2}, Ljava/util/regex/Pattern;->flags()I

    move-result p1

    invoke-static {p1}, Lcom/chartboost/sdk/impl/cg;->a(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cl;->c(Ljava/lang/String;)I

    return-void
.end method

.method private c(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 5

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    invoke-static {p2}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v2}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2, v1}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p2, p1, v0}, Lcom/chartboost/sdk/impl/cp;->a(II)V

    return-void
.end method

.method private d(Ljava/lang/String;)V
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    return-void
.end method

.method private e(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x7f

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    return-void
.end method

.method protected a(BLjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    invoke-virtual {p0, p2}, Lcom/chartboost/sdk/impl/cl;->c(Ljava/lang/String;)I

    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/cp;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "in the middle of something"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected a(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cs;)V
    .locals 1

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cs;->b()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cs;->a()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/impl/ct;)V
    .locals 1

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/ct;->a()B

    move-result v0

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/ct;->b()[B

    move-result-object p2

    invoke-direct {p0, p1, v0, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;I[B)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cu;)V
    .locals 1

    const/16 v0, 0xd

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cu;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cv;)V
    .locals 2

    const/16 v0, 0xf

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cv;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cv;->b()Lcom/chartboost/sdk/impl/cj;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/chartboost/sdk/impl/cl;->b(Lcom/chartboost/sdk/impl/cj;)I

    iget-object p2, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p2, p1, v0}, Lcom/chartboost/sdk/impl/cp;->a(II)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cy;)V
    .locals 1

    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cy;->c()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cp;->d(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cy;->d()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cp;->d(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cy;->e()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/cp;->d(I)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cz;)V
    .locals 1

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/cz;->a()Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0xe

    invoke-direct {p0, p1, p2, v0}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/String;B)V

    return-void
.end method

.method protected a(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    return-void
.end method

.method protected a(Ljava/lang/String;Ljava/lang/Number;)V
    .locals 2

    instance-of v0, p2, Ljava/lang/Integer;

    if-nez v0, :cond_5

    instance-of v0, p2, Ljava/lang/Short;

    if-nez v0, :cond_5

    instance-of v0, p2, Ljava/lang/Byte;

    if-nez v0, :cond_5

    instance-of v0, p2, Ljava/util/concurrent/atomic/AtomicInteger;

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    instance-of v0, p2, Ljava/lang/Long;

    if-nez v0, :cond_4

    instance-of v0, p2, Ljava/util/concurrent/atomic/AtomicLong;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    instance-of v0, p2, Ljava/lang/Float;

    if-nez v0, :cond_3

    instance-of v0, p2, Ljava/lang/Double;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t serialize "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/cp;->a(D)V

    return-void

    :cond_4
    :goto_1
    const/16 v0, 0x12

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/cp;->a(J)V

    return-void

    :cond_5
    :goto_2
    const/16 v0, 0x10

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    return-void
.end method

.method protected a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/String;B)V

    return-void
.end method

.method protected a(Ljava/lang/String;Ljava/util/Date;)V
    .locals 2

    const/16 v0, 0x9

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/cp;->a(J)V

    return-void
.end method

.method protected a(Ljava/lang/String;Ljava/util/UUID;)V
    .locals 2

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/cp;->a(J)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p2}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/cp;->a(J)V

    return-void
.end method

.method protected a(Ljava/lang/String;[B)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;I[B)V

    return-void
.end method

.method protected a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cj;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected a(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public a(Lcom/chartboost/sdk/impl/cj;)[B
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/impl/co;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/co;-><init>()V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/cl;->a(Lcom/chartboost/sdk/impl/cp;)V

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cl;->b(Lcom/chartboost/sdk/impl/cj;)I

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/cl;->a()V

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/co;->c()[B

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/chartboost/sdk/impl/cj;)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Lcom/chartboost/sdk/impl/cj;)I

    move-result p1

    return p1
.end method

.method protected b(Ljava/lang/String;Lcom/chartboost/sdk/impl/cj;)I
    .locals 8

    if-eqz p2, :cond_e

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result v0

    instance-of v1, p2, Ljava/util/List;

    const/4 v2, 0x3

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cj;)Z

    move-result v3

    if-eqz v3, :cond_1

    :goto_1
    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p1

    sub-int/2addr p1, v0

    return p1

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p0, v1, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    :cond_2
    iget-object v3, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result v3

    iget-object v4, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    if-ne v1, v2, :cond_3

    if-nez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    const-string v4, "_id"

    if-ne v1, v2, :cond_5

    if-eqz p1, :cond_4

    invoke-interface {p2, v4}, Lcom/chartboost/sdk/impl/cj;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p2, v4}, Lcom/chartboost/sdk/impl/cj;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v4, v1}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    const-string v1, "_transientFields"

    invoke-interface {p2, v1}, Lcom/chartboost/sdk/impl/cj;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_5

    check-cast v1, Ljava/util/List;

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    :goto_3
    instance-of v2, p2, Ljava/util/Map;

    if-eqz v2, :cond_9

    check-cast p2, Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_6
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-eqz p1, :cond_7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    :cond_7
    if-eqz v1, :cond_8

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    :cond_8
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v6, v2}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_9
    invoke-interface {p2}, Lcom/chartboost/sdk/impl/cj;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz p1, :cond_b

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    :cond_b
    if-eqz v1, :cond_c

    invoke-interface {v1, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    :cond_c
    invoke-interface {p2, v6}, Lcom/chartboost/sdk/impl/cj;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v6, v7}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5

    :cond_d
    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1, v5}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result p2

    sub-int/2addr p2, v3

    invoke-virtual {p1, v3, p2}, Lcom/chartboost/sdk/impl/cp;->a(II)V

    goto/16 :goto_1

    :cond_e
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "can\'t save a null object"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected b(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/cp;->a()I

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/cp;->c(I)V

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cl;->c(Ljava/lang/String;)I

    move-result p1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {v1, v0, p1}, Lcom/chartboost/sdk/impl/cp;->a(II)V

    return-void
.end method

.method protected b(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3

    const-string v0, "_transientFields"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v0, "$where"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_1

    const/16 v0, 0xd

    invoke-virtual {p0, v0, p1}, Lcom/chartboost/sdk/impl/cl;->a(BLjava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {p2}, Lcom/chartboost/sdk/impl/cg;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_2

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;)V

    return-void

    :cond_2
    instance-of v0, p2, Ljava/util/Date;

    if-eqz v0, :cond_3

    check-cast p2, Ljava/util/Date;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/util/Date;)V

    return-void

    :cond_3
    instance-of v0, p2, Ljava/lang/Number;

    if-eqz v0, :cond_4

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_4
    instance-of v0, p2, Ljava/lang/Character;

    if-eqz v0, :cond_5

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_6

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cy;

    if-eqz v0, :cond_7

    check-cast p2, Lcom/chartboost/sdk/impl/cy;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cy;)V

    return-void

    :cond_7
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cj;

    if-eqz v0, :cond_8

    check-cast p2, Lcom/chartboost/sdk/impl/cj;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Lcom/chartboost/sdk/impl/cj;)I

    return-void

    :cond_8
    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void

    :cond_9
    instance-of v0, p2, Ljava/util/regex/Pattern;

    if-eqz v0, :cond_a

    check-cast p2, Ljava/util/regex/Pattern;

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)V

    return-void

    :cond_a
    instance-of v0, p2, Ljava/util/Map;

    if-eqz v0, :cond_b

    check-cast p2, Ljava/util/Map;

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    :cond_b
    instance-of v0, p2, Ljava/lang/Iterable;

    if-eqz v0, :cond_c

    check-cast p2, Ljava/lang/Iterable;

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/Iterable;)V

    return-void

    :cond_c
    instance-of v0, p2, [B

    if-eqz v0, :cond_d

    check-cast p2, [B

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;[B)V

    return-void

    :cond_d
    instance-of v0, p2, Lcom/chartboost/sdk/impl/ct;

    if-eqz v0, :cond_e

    check-cast p2, Lcom/chartboost/sdk/impl/ct;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/ct;)V

    return-void

    :cond_e
    instance-of v0, p2, Ljava/util/UUID;

    if-eqz v0, :cond_f

    check-cast p2, Ljava/util/UUID;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/util/UUID;)V

    return-void

    :cond_f
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->c(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_10
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cz;

    if-eqz v0, :cond_11

    check-cast p2, Lcom/chartboost/sdk/impl/cz;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cz;)V

    return-void

    :cond_11
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cs;

    if-eqz v0, :cond_12

    check-cast p2, Lcom/chartboost/sdk/impl/cs;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cs;)V

    return-void

    :cond_12
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cv;

    if-eqz v0, :cond_13

    check-cast p2, Lcom/chartboost/sdk/impl/cv;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cv;)V

    return-void

    :cond_13
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cu;

    if-eqz v0, :cond_14

    check-cast p2, Lcom/chartboost/sdk/impl/cu;

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/cu;)V

    return-void

    :cond_14
    instance-of v0, p2, Lcom/chartboost/sdk/impl/bv;

    if-eqz v0, :cond_15

    new-instance v0, Lcom/chartboost/sdk/impl/cm;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cm;-><init>()V

    check-cast p2, Lcom/chartboost/sdk/impl/bv;

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/bv;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, "$ref"

    invoke-interface {v0, v2, v1}, Lcom/chartboost/sdk/impl/cj;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "$id"

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/bv;->a()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, v1, p2}, Lcom/chartboost/sdk/impl/cj;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/cl;->b(Ljava/lang/String;Lcom/chartboost/sdk/impl/cj;)I

    return-void

    :cond_15
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cx;

    if-eqz v0, :cond_16

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/cl;->d(Ljava/lang/String;)V

    return-void

    :cond_16
    instance-of v0, p2, Lcom/chartboost/sdk/impl/cw;

    if-eqz v0, :cond_17

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/cl;->e(Ljava/lang/String;)V

    return-void

    :cond_17
    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/cl;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    :goto_0
    return-void

    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t serialize "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected c(Ljava/lang/String;)I
    .locals 8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-static {p1, v2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v4

    const/16 v5, 0x80

    if-ge v4, v5, :cond_0

    iget-object v5, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    int-to-byte v6, v4

    invoke-virtual {v5, v6}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    const/16 v6, 0x800

    if-ge v4, v6, :cond_1

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    shr-int/lit8 v7, v4, 0x6

    add-int/lit16 v7, v7, 0xc0

    int-to-byte v7, v7

    invoke-virtual {v6, v7}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    and-int/lit8 v7, v4, 0x3f

    add-int/2addr v7, v5

    int-to-byte v5, v7

    invoke-virtual {v6, v5}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    add-int/lit8 v3, v3, 0x2

    goto :goto_1

    :cond_1
    const/high16 v6, 0x10000

    if-ge v4, v6, :cond_2

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    shr-int/lit8 v7, v4, 0xc

    add-int/lit16 v7, v7, 0xe0

    int-to-byte v7, v7

    invoke-virtual {v6, v7}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    shr-int/lit8 v7, v4, 0x6

    and-int/lit8 v7, v7, 0x3f

    add-int/2addr v7, v5

    int-to-byte v7, v7

    invoke-virtual {v6, v7}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    and-int/lit8 v7, v4, 0x3f

    add-int/2addr v7, v5

    int-to-byte v5, v7

    invoke-virtual {v6, v5}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    add-int/lit8 v3, v3, 0x3

    goto :goto_1

    :cond_2
    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    shr-int/lit8 v7, v4, 0x12

    add-int/lit16 v7, v7, 0xf0

    int-to-byte v7, v7

    invoke-virtual {v6, v7}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    shr-int/lit8 v7, v4, 0xc

    and-int/lit8 v7, v7, 0x3f

    add-int/2addr v7, v5

    int-to-byte v7, v7

    invoke-virtual {v6, v7}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    shr-int/lit8 v7, v4, 0x6

    and-int/lit8 v7, v7, 0x3f

    add-int/2addr v7, v5

    int-to-byte v7, v7

    invoke-virtual {v6, v7}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    and-int/lit8 v7, v4, 0x3f

    add-int/2addr v7, v5

    int-to-byte v5, v7

    invoke-virtual {v6, v5}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    add-int/lit8 v3, v3, 0x4

    :goto_1
    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v2, v4

    goto/16 :goto_0

    :cond_3
    iget-object p1, p0, Lcom/chartboost/sdk/impl/cl;->a:Lcom/chartboost/sdk/impl/cp;

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/cp;->write(I)V

    add-int/lit8 v3, v3, 0x1

    return v3
.end method
