.class Lcom/jirbo/adcolony/ADCData$c;
.super Lcom/jirbo/adcolony/ADCData$i;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/ADCData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation


# instance fields
.field a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/ADCData$i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/ADCData$i;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method a(ID)D
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/ADCData$i;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->p()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->d()D

    move-result-wide p1

    return-wide p1

    :cond_0
    return-wide p2
.end method

.method a(II)I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/ADCData$i;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->p()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->e()I

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method a(D)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/ADCData$e;

    invoke-direct {v0, p1, p2}, Lcom/jirbo/adcolony/ADCData$e;-><init>(D)V

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    return-object p0
.end method

.method a(I)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/ADCData$b;

    invoke-direct {v0, p1}, Lcom/jirbo/adcolony/ADCData$b;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    return-object p0
.end method

.method a(ILcom/jirbo/adcolony/ADCData$c;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/ADCData$i;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->h()Lcom/jirbo/adcolony/ADCData$c;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method a(Lcom/jirbo/adcolony/ADCData$c;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$c;->i()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p1, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method a(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/ADCData$f;

    invoke-direct {v0, p1}, Lcom/jirbo/adcolony/ADCData$f;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    return-object p0
.end method

.method a(Z)Lcom/jirbo/adcolony/ADCData$c;
    .locals 0

    if-eqz p1, :cond_0

    sget-object p1, Lcom/jirbo/adcolony/ADCData;->a:Lcom/jirbo/adcolony/ADCData$i;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/jirbo/adcolony/ADCData;->b:Lcom/jirbo/adcolony/ADCData$i;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    return-object p0
.end method

.method a(ILcom/jirbo/adcolony/ADCData$g;)Lcom/jirbo/adcolony/ADCData$g;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/ADCData$i;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->m()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->n()Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method a(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/ADCData$i;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->b()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method a(Lcom/jirbo/adcolony/af;)V
    .locals 6

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "[]"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v1, "]"

    const-string v2, "["

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v0, v3, :cond_1

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {v5}, Lcom/jirbo/adcolony/ADCData$i;->g()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCData$i;->a(Lcom/jirbo/adcolony/af;)V

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/af;->b(Ljava/lang/String;)V

    iget v2, p1, Lcom/jirbo/adcolony/af;->i:I

    add-int/lit8 v2, v2, 0x2

    iput v2, p1, Lcom/jirbo/adcolony/af;->i:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    const/16 v5, 0x2c

    invoke-virtual {p1, v5}, Lcom/jirbo/adcolony/af;->c(C)V

    :goto_1
    iget-object v5, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {v5, p1}, Lcom/jirbo/adcolony/ADCData$i;->a(Lcom/jirbo/adcolony/af;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lcom/jirbo/adcolony/af;->d()V

    iget v0, p1, Lcom/jirbo/adcolony/af;->i:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p1, Lcom/jirbo/adcolony/af;->i:I

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void
.end method

.method a(IZ)Z
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/ADCData$i;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->k()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$i;->l()Z

    move-result p1

    return p1

    :cond_1
    return p2
.end method

.method a_()Lcom/jirbo/adcolony/ADCData$i;
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jirbo/adcolony/ADCData$i;

    return-object v0
.end method

.method b(I)Lcom/jirbo/adcolony/ADCData$g;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(ILcom/jirbo/adcolony/ADCData$g;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    return-object p1
.end method

.method c(I)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(ILcom/jirbo/adcolony/ADCData$c;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Lcom/jirbo/adcolony/ADCData$c;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$c;-><init>()V

    return-object p1
.end method

.method d(I)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method e(I)D
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/ADCData$c;->a(ID)D

    move-result-wide v0

    return-wide v0
.end method

.method f(I)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(II)I

    move-result p1

    return p1
.end method

.method f()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method g()Z
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCData$i;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return v2

    :cond_1
    :goto_0
    return v1
.end method

.method g(I)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$c;->a(IZ)Z

    move-result p1

    return p1
.end method

.method h()Lcom/jirbo/adcolony/ADCData$c;
    .locals 0

    return-object p0
.end method

.method i()I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method j()V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
