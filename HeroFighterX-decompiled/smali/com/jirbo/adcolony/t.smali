.class Lcom/jirbo/adcolony/t;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/t$a;
    }
.end annotation


# instance fields
.field a:Lcom/jirbo/adcolony/d;

.field b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/t$a;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field e:Z

.field f:Z


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/t;->e:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/t;->f:Z

    iput-object p1, p0, Lcom/jirbo/adcolony/t;->a:Lcom/jirbo/adcolony/d;

    return-void
.end method


# virtual methods
.method a(I)I
    .locals 2

    const-wide v0, 0x40f5180000000000L    # 86400.0

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/t;->a(ID)I

    move-result p1

    return p1
.end method

.method a(ID)I
    .locals 9

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    iget-object v2, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ltz v2, :cond_2

    iget-object v4, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jirbo/adcolony/t$a;

    iget-wide v4, v4, Lcom/jirbo/adcolony/t$a;->d:D

    sub-double v6, v0, p2

    cmpg-double v8, v4, v6

    if-gez v8, :cond_0

    goto :goto_1

    :cond_0
    iget-object v4, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jirbo/adcolony/t$a;

    iget v4, v4, Lcom/jirbo/adcolony/t$a;->b:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    monitor-exit p0

    return v3

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Ljava/lang/String;)I
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/t;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-object v0, v0, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    iget-object v1, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ltz v1, :cond_3

    iget-object v4, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jirbo/adcolony/t$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/t$a;->c:Ljava/lang/String;

    if-nez v4, :cond_0

    goto :goto_2

    :cond_0
    iget-object v4, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jirbo/adcolony/t$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/t$a;->c:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v2, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jirbo/adcolony/t$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/t$a;->a:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    if-nez v2, :cond_3

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    monitor-exit p0

    return v3

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Ljava/lang/String;D)I
    .locals 9

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    iget-object v2, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ltz v2, :cond_2

    iget-object v4, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jirbo/adcolony/t$a;

    iget-wide v4, v4, Lcom/jirbo/adcolony/t$a;->d:D

    sub-double v6, v0, p2

    cmpg-double v8, v4, v6

    if-gez v8, :cond_0

    goto :goto_1

    :cond_0
    iget-object v4, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jirbo/adcolony/t$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/t$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    monitor-exit p0

    return v3

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a()V
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/t;->b()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/t;->e:Z

    return-void
.end method

.method a(Ljava/lang/String;I)V
    .locals 8

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Adding play event to play history"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/t;->e:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    new-instance v2, Lcom/jirbo/adcolony/t$a;

    iget-object v3, p0, Lcom/jirbo/adcolony/t;->a:Lcom/jirbo/adcolony/d;

    iget-object v3, v3, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-object v3, v3, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v4

    move-object v6, p1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/jirbo/adcolony/t$a;-><init>(Ljava/lang/String;DLjava/lang/String;I)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    sget-object p2, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Got play count of "

    invoke-virtual {p2, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    move-result-object p2

    const-string v1, " for this ad"

    invoke-virtual {p2, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    iget-object p2, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method b(I)I
    .locals 2

    const-wide v0, 0x4122750000000000L    # 604800.0

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/t;->a(ID)I

    move-result p1

    return p1
.end method

.method b(Ljava/lang/String;)I
    .locals 2

    const-wide v0, 0x40f5180000000000L    # 86400.0

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/t;->a(Ljava/lang/String;D)I

    move-result p1

    return p1
.end method

.method b()V
    .locals 13

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    iget-boolean v1, p0, Lcom/jirbo/adcolony/t;->f:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jirbo/adcolony/t$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/t$a;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/jirbo/adcolony/t;->a:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-object v2, v2, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    if-ne v1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v1, Lcom/jirbo/adcolony/f;

    const-string v2, "play_history_info.txt"

    invoke-direct {v1, v2}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v2, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    const-string v2, "reward_credit"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCData$g;->o()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v6

    iget-object v7, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const-string v2, "play_events"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->c(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object v2

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCData$c;->i()I

    move-result v5

    if-ge v4, v5, :cond_3

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$c;->b(I)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v5

    const-string v6, "timestamp"

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->f(Ljava/lang/String;)D

    move-result-wide v9

    const-string v6, "zone_id"

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v6, "ad_id"

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v12

    const-wide/16 v5, 0x0

    cmpl-double v7, v9, v5

    if-eqz v7, :cond_2

    if-eqz v11, :cond_2

    if-eqz v12, :cond_2

    iget-object v5, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    new-instance v7, Lcom/jirbo/adcolony/t$a;

    const/4 v8, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/jirbo/adcolony/t$a;-><init>(Ljava/lang/String;DLjava/lang/String;I)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    const-string v2, "play_counts"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v1

    :goto_2
    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCData$g;->o()I

    move-result v2

    if-ge v3, v2, :cond_4

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v4

    iget-object v5, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    iput-boolean v0, p0, Lcom/jirbo/adcolony/t;->f:Z

    :cond_5
    :goto_3
    return-void
.end method

.method b(Ljava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jirbo/adcolony/t;->e:Z

    return-void
.end method

.method c(I)I
    .locals 2

    const-wide v0, 0x41440cd000000000L    # 2628000.0

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/t;->a(ID)I

    move-result p1

    return p1
.end method

.method c(Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method c()V
    .locals 12

    new-instance v0, Lcom/jirbo/adcolony/ADCData$c;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$c;-><init>()V

    new-instance v1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    new-instance v2, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v2}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v3

    iget-object v5, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    :goto_0
    if-ltz v5, :cond_1

    iget-object v6, p0, Lcom/jirbo/adcolony/t;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/jirbo/adcolony/t$a;

    iget-wide v7, v6, Lcom/jirbo/adcolony/t$a;->d:D

    const-wide v9, 0x41446f4000000000L    # 2678400.0

    sub-double v9, v3, v9

    cmpg-double v11, v7, v9

    if-gez v11, :cond_0

    goto :goto_1

    :cond_0
    new-instance v7, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v7}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v8, "zone_id"

    iget-object v9, v6, Lcom/jirbo/adcolony/t$a;->a:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "ad_id"

    iget v9, v6, Lcom/jirbo/adcolony/t$a;->b:I

    invoke-virtual {v7, v8, v9}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    const-string v8, "timestamp"

    iget-wide v9, v6, Lcom/jirbo/adcolony/t$a;->d:D

    invoke-virtual {v7, v8, v9, v10}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    invoke-virtual {v0, v7}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    :cond_1
    :goto_1
    const-string v3, "play_events"

    invoke-virtual {v1, v3, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcom/jirbo/adcolony/t;->c:Ljava/util/HashMap;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    goto :goto_2

    :cond_2
    const-string v0, "play_counts"

    invoke-virtual {v1, v0, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    iget-object v2, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    if-lez v2, :cond_3

    iget-object v2, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/jirbo/adcolony/t;->d:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    goto :goto_3

    :cond_3
    const-string v2, "reward_credit"

    invoke-virtual {v1, v2, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v2, "Saving play history"

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/f;

    const-string v2, "play_history_info.txt"

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$g;)V

    return-void
.end method

.method d(I)I
    .locals 2

    const-wide v0, 0x416e133800000000L    # 1.5768E7

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/t;->a(ID)I

    move-result p1

    return p1
.end method

.method d()V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/t;->e:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/t;->e:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/t;->c()V

    :cond_0
    return-void
.end method
