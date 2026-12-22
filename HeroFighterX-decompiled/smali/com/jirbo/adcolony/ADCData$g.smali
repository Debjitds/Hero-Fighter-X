.class Lcom/jirbo/adcolony/ADCData$g;
.super Lcom/jirbo/adcolony/ADCData$i;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/ADCData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "g"
.end annotation


# instance fields
.field a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/jirbo/adcolony/ADCData$i;",
            ">;"
        }
    .end annotation
.end field

.field b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/ADCData$i;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;D)D
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

.method a(Ljava/lang/String;I)I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

.method a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$c;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

.method a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)Lcom/jirbo/adcolony/ADCData$g;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

.method a(I)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

.method a(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCData$g;->c(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$c;->i()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/ADCData$c;->d(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object p2
.end method

.method a(Lcom/jirbo/adcolony/af;)V
    .locals 8

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "{}"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v1, "}"

    const/16 v2, 0x3a

    const-string v3, "{"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v0, v4, :cond_1

    iget-object v6, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    iget-object v7, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {v6}, Lcom/jirbo/adcolony/ADCData$i;->g()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Lcom/jirbo/adcolony/af;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/af;->b(C)V

    invoke-virtual {v3, p1}, Lcom/jirbo/adcolony/ADCData$i;->a(Lcom/jirbo/adcolony/af;)V

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/af;->b(Ljava/lang/String;)V

    iget v3, p1, Lcom/jirbo/adcolony/af;->i:I

    add-int/lit8 v3, v3, 0x2

    iput v3, p1, Lcom/jirbo/adcolony/af;->i:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_4

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    const/16 v6, 0x2c

    invoke-virtual {p1, v6}, Lcom/jirbo/adcolony/af;->c(C)V

    :goto_1
    iget-object v6, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v7, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/jirbo/adcolony/ADCData$i;

    invoke-virtual {p0, p1, v6}, Lcom/jirbo/adcolony/ADCData$g;->a(Lcom/jirbo/adcolony/af;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/af;->b(C)V

    invoke-virtual {v7}, Lcom/jirbo/adcolony/ADCData$i;->g()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {p1}, Lcom/jirbo/adcolony/af;->d()V

    :cond_3
    invoke-virtual {v7, p1}, Lcom/jirbo/adcolony/ADCData$i;->a(Lcom/jirbo/adcolony/af;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lcom/jirbo/adcolony/af;->d()V

    iget v0, p1, Lcom/jirbo/adcolony/af;->i:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p1, Lcom/jirbo/adcolony/af;->i:I

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void
.end method

.method a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method a(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method a(Ljava/lang/String;Z)Z
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

.method b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    return-object p1
.end method

.method b(Ljava/lang/String;D)V
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/ADCData$e;

    invoke-direct {v0, p2, p3}, Lcom/jirbo/adcolony/ADCData$e;-><init>(D)V

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    return-void
.end method

.method b(Ljava/lang/String;I)V
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/ADCData$b;

    invoke-direct {v0, p2}, Lcom/jirbo/adcolony/ADCData$b;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    return-void
.end method

.method b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/ADCData$f;

    invoke-direct {v0, p2}, Lcom/jirbo/adcolony/ADCData$f;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    return-void
.end method

.method b(Ljava/lang/String;Z)V
    .locals 0

    if-eqz p2, :cond_0

    sget-object p2, Lcom/jirbo/adcolony/ADCData;->a:Lcom/jirbo/adcolony/ADCData$i;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/jirbo/adcolony/ADCData;->b:Lcom/jirbo/adcolony/ADCData$i;

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    return-void
.end method

.method c(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$c;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Lcom/jirbo/adcolony/ADCData$c;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$c;-><init>()V

    return-object p1
.end method

.method d(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    return-object p1
.end method

.method e(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method f(Ljava/lang/String;)D
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;D)D

    move-result-wide v0

    return-wide v0
.end method

.method g(Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method g()Z
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->a:Ljava/util/HashMap;

    iget-object v3, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

.method h(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method m()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method n()Lcom/jirbo/adcolony/ADCData$g;
    .locals 0

    return-object p0
.end method

.method o()I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method
