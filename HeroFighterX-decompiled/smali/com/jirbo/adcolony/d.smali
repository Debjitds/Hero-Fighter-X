.class Lcom/jirbo/adcolony/d;
.super Ljava/lang/Object;


# instance fields
.field a:Lcom/jirbo/adcolony/c;

.field b:Lcom/jirbo/adcolony/b;

.field c:Lcom/jirbo/adcolony/o;

.field d:Lcom/jirbo/adcolony/u;

.field e:Lcom/jirbo/adcolony/v;

.field f:Lcom/jirbo/adcolony/ADCStorage;

.field g:Lcom/jirbo/adcolony/ah;

.field h:Lcom/jirbo/adcolony/t;

.field i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/j;",
            ">;"
        }
    .end annotation
.end field

.field j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/j;",
            ">;"
        }
    .end annotation
.end field

.field volatile k:Z

.field l:Z

.field m:Z

.field n:Lcom/jirbo/adcolony/ab$a;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/jirbo/adcolony/c;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/c;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    new-instance v0, Lcom/jirbo/adcolony/b;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/b;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    new-instance v0, Lcom/jirbo/adcolony/o;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/o;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->c:Lcom/jirbo/adcolony/o;

    new-instance v0, Lcom/jirbo/adcolony/u;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/u;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    new-instance v0, Lcom/jirbo/adcolony/v;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/v;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    new-instance v0, Lcom/jirbo/adcolony/ADCStorage;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/ADCStorage;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    new-instance v0, Lcom/jirbo/adcolony/ah;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/ah;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->g:Lcom/jirbo/adcolony/ah;

    new-instance v0, Lcom/jirbo/adcolony/t;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/t;-><init>(Lcom/jirbo/adcolony/d;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->i:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->j:Ljava/util/ArrayList;

    new-instance v0, Lcom/jirbo/adcolony/ab$a;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ab$a;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/d;->n:Lcom/jirbo/adcolony/ab$a;

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;)D
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v0, v0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCData$g;->f(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/16 v0, 0x0

    :goto_0
    monitor-exit p0

    return-wide v0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method a()V
    .locals 3

    iget-boolean v0, p0, Lcom/jirbo/adcolony/d;->l:Z

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->d()Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_0
    const/4 v0, 0x0

    :try_start_0
    iget-boolean v1, p0, Lcom/jirbo/adcolony/d;->l:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/jirbo/adcolony/d;->k:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/d;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_1

    goto :goto_1

    :cond_1
    iput-boolean v0, p0, Lcom/jirbo/adcolony/d;->l:Z

    return-void

    :cond_2
    :goto_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/d;->l:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/d;->j:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/d;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lcom/jirbo/adcolony/d;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lcom/jirbo/adcolony/d;->j:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    iget-object v2, p0, Lcom/jirbo/adcolony/d;->j:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/jirbo/adcolony/d;->j:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jirbo/adcolony/j;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/j;->a()V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    iget-object v1, p0, Lcom/jirbo/adcolony/d;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/d;->l:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V

    :cond_5
    :goto_3
    return-void
.end method

.method a(DLcom/jirbo/adcolony/AdColonyAd;)V
    .locals 6

    new-instance v0, Lcom/jirbo/adcolony/d$5;

    move-object v2, p0

    move-object v1, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/jirbo/adcolony/d$5;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;DLcom/jirbo/adcolony/AdColonyAd;)V

    return-void
.end method

.method a(I)V
    .locals 0

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(I)V

    return-void
.end method

.method a(Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/jirbo/adcolony/c;->n:D

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Tracking ad event - start"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v0, p1, Lcom/jirbo/adcolony/AdColonyAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v1, v0, Lcom/jirbo/adcolony/ag;->d:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/jirbo/adcolony/ag;->d:I

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyAd;->b()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/jirbo/adcolony/AdColonyAd;->h:Lcom/jirbo/adcolony/n$ab;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$ab;->k()V

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    iget-object v1, p1, Lcom/jirbo/adcolony/AdColonyAd;->g:Ljava/lang/String;

    iget-object v2, p1, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget v2, v2, Lcom/jirbo/adcolony/n$a;->d:I

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/t;->a(Ljava/lang/String;I)V

    :cond_0
    new-instance v0, Lcom/jirbo/adcolony/d$4;

    invoke-direct {v0, p0, p0, p1}, Lcom/jirbo/adcolony/d$4;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/AdColonyAd;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Lcom/jirbo/adcolony/AdColonyInterstitialAd;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/c;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Lcom/jirbo/adcolony/AdColonyV4VCAd;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyV4VCAd;->g:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/c;->c(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Lcom/jirbo/adcolony/AdColonyVideoAd;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyVideoAd;->g:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/c;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Lcom/jirbo/adcolony/j;)V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->i:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->d()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :cond_1
    iget-object v1, p0, Lcom/jirbo/adcolony/d;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean p1, p0, Lcom/jirbo/adcolony/d;->k:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/d;->g()V

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method a(Ljava/lang/String;I)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v0, p1, p2}, Lcom/jirbo/adcolony/t;->b(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/d$7;

    invoke-direct {v0, p0, p0, p1, p2}, Lcom/jirbo/adcolony/d$7;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 6

    new-instance v0, Lcom/jirbo/adcolony/d$8;

    move-object v2, p0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/jirbo/adcolony/d$8;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    sget v0, Lcom/jirbo/adcolony/a;->n:I

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/d;->a(I)V

    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v1, "==== Configuring AdColony "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v1, v1, Lcom/jirbo/adcolony/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    const-string v1, " ===="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "package name: "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    invoke-static {}, Lcom/jirbo/adcolony/ab;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iput-object p2, v0, Lcom/jirbo/adcolony/c;->j:Ljava/lang/String;

    iget-object p2, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iput-object p3, p2, Lcom/jirbo/adcolony/c;->k:[Ljava/lang/String;

    iget-object p2, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/d;->n:Lcom/jirbo/adcolony/ab$a;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ab$a;->a()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method a(ZLcom/jirbo/adcolony/AdColonyAd;)V
    .locals 7

    monitor-enter p0

    if-nez p2, :cond_1

    :cond_0
    move-object v1, p0

    goto/16 :goto_1

    :cond_1
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    :try_start_0
    invoke-virtual {p0, v0, v1, p2}, Lcom/jirbo/adcolony/d;->a(DLcom/jirbo/adcolony/AdColonyAd;)V

    if-nez p1, :cond_0

    invoke-virtual {p2}, Lcom/jirbo/adcolony/AdColonyAd;->b()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p2, Lcom/jirbo/adcolony/AdColonyAd;->h:Lcom/jirbo/adcolony/n$ab;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$ab;->k()V

    iget-object p1, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    iget-object v0, p2, Lcom/jirbo/adcolony/AdColonyAd;->g:Ljava/lang/String;

    iget-object v1, p2, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget v1, v1, Lcom/jirbo/adcolony/n$a;->d:I

    invoke-virtual {p1, v0, v1}, Lcom/jirbo/adcolony/t;->a(Ljava/lang/String;I)V

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    check-cast p1, Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRewardName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRewardAmount()I

    move-result v4

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getViewsPerReward()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v1, 0x1

    if-le v0, v1, :cond_3

    :try_start_1
    iget-object v2, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRewardName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/jirbo/adcolony/t;->c(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v1

    const/4 v5, 0x0

    if-lt v2, v0, :cond_2

    const/4 v2, 0x0

    const/4 v5, 0x1

    :cond_2
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRewardName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v2}, Lcom/jirbo/adcolony/t;->b(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto :goto_3

    :cond_3
    const/4 v5, 0x1

    :goto_0
    if-eqz v5, :cond_0

    :try_start_2
    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyV4VCAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object p1, p1, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/n$ad;->e:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_4

    :try_start_3
    invoke-virtual {p0, v1, v3, v4}, Lcom/jirbo/adcolony/d;->a(ZLjava/lang/String;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_4
    :try_start_4
    new-instance v0, Lcom/jirbo/adcolony/d$6;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object v2, p0

    move-object v1, p0

    move-object v5, p2

    :try_start_5
    invoke-direct/range {v0 .. v5}, Lcom/jirbo/adcolony/d$6;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;Ljava/lang/String;ILcom/jirbo/adcolony/AdColonyAd;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_2

    :goto_1
    monitor-exit p0

    return-void

    :catchall_2
    move-exception v0

    move-object v1, p0

    :goto_2
    move-object p1, v0

    :goto_3
    monitor-exit p0

    throw p1
.end method

.method a(ZLjava/lang/String;I)V
    .locals 1

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/jirbo/adcolony/a;->N:Lcom/jirbo/adcolony/a$b;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jirbo/adcolony/a$b;->a(ZLjava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Ljava/lang/String;ZZ)Z
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->d()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v1, p1, p2}, Lcom/jirbo/adcolony/b;->b(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object p2, p2, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/n$ae;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/jirbo/adcolony/n$ab;->b(Z)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return v0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method b(Ljava/lang/String;)I
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v0, v0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method b()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/d;->k:Z

    new-instance v0, Lcom/jirbo/adcolony/d$1;

    invoke-direct {v0, p0, p0}, Lcom/jirbo/adcolony/d$1;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;)V

    return-void
.end method

.method b(Lcom/jirbo/adcolony/AdColonyAd;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v0, v0, Lcom/jirbo/adcolony/c;->l:Lcom/jirbo/adcolony/n$ab;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$ab;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    const/4 v0, 0x3

    iput v0, p1, Lcom/jirbo/adcolony/AdColonyAd;->f:I

    const/4 p1, 0x0

    goto :goto_2

    :cond_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/AdColonyAd;)V

    invoke-static {}, Lcom/jirbo/adcolony/ADCVideo;->a()V

    sget-boolean p1, Lcom/jirbo/adcolony/a;->m:Z

    if-eqz p1, :cond_1

    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v0, "Launching AdColonyOverlay"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance p1, Landroid/content/Intent;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lcom/jirbo/adcolony/AdColonyOverlay;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_1
    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v0, "Launching AdColonyFullscreen"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance p1, Landroid/content/Intent;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lcom/jirbo/adcolony/AdColonyFullscreen;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :goto_1
    const/4 p1, 0x1

    :goto_2
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method b(Lcom/jirbo/adcolony/AdColonyInterstitialAd;)Z
    .locals 4

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    sput-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v1, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/d;->f(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v3, "Showing ad for zone "

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/AdColonyInterstitialAd;)V

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/d;->b(Lcom/jirbo/adcolony/AdColonyAd;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return v0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method b(Lcom/jirbo/adcolony/AdColonyV4VCAd;)Z
    .locals 4

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    sput-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v1, p1, Lcom/jirbo/adcolony/AdColonyV4VCAd;->g:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/d;->g(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v3, "Showing v4vc for zone "

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/AdColonyV4VCAd;)V

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/d;->b(Lcom/jirbo/adcolony/AdColonyAd;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return v0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method b(Lcom/jirbo/adcolony/AdColonyVideoAd;)Z
    .locals 4

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    sput-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v1, p1, Lcom/jirbo/adcolony/AdColonyVideoAd;->g:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/d;->f(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v3, "Showing ad for zone "

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/AdColonyVideoAd;)V

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/d;->b(Lcom/jirbo/adcolony/AdColonyAd;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return v0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method b(Ljava/lang/String;ZZ)Z
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->d()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v1, p1, p2}, Lcom/jirbo/adcolony/b;->b(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object p2, p2, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/n$ae;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/jirbo/adcolony/n$ab;->c(Z)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return v0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method c()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/d;->k:Z

    new-instance v0, Lcom/jirbo/adcolony/d$2;

    invoke-direct {v0, p0, p0}, Lcom/jirbo/adcolony/d$2;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;)V

    return-void
.end method

.method c(Ljava/lang/String;)Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v0, v0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return p1

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method d(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v0, v0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x0

    :goto_0
    monitor-exit p0

    return-object p1

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method d()V
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/d$3;

    invoke-direct {v0, p0, p0}, Lcom/jirbo/adcolony/d$3;-><init>(Lcom/jirbo/adcolony/d;Lcom/jirbo/adcolony/d;)V

    return-void
.end method

.method e(Ljava/lang/String;)I
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/t;->c(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method e()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/b;->c()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method f()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/b;->d()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method f(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;ZZ)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method g()V
    .locals 6

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->c()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/jirbo/adcolony/d;->a()V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->p:Z

    if-nez v0, :cond_3

    invoke-static {}, Lcom/jirbo/adcolony/g;->n()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->n:Lcom/jirbo/adcolony/ab$a;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ab$a;->b()D

    move-result-wide v2

    const-wide/high16 v4, 0x4014000000000000L    # 5.0

    cmpl-double v0, v2, v4

    if-lez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/c;->a()V

    sput-boolean v1, Lcom/jirbo/adcolony/a;->p:Z

    :cond_2
    sput-boolean v1, Lcom/jirbo/adcolony/a;->r:Z

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/b;->f()V

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->c:Lcom/jirbo/adcolony/o;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/o;->e()V

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/v;->b()V

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/u;->d()V

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/t;->d()V

    iget-object v0, p0, Lcom/jirbo/adcolony/d;->g:Lcom/jirbo/adcolony/ah;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ah;->d()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    invoke-static {v0}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/RuntimeException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method g(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/d;->b(Ljava/lang/String;ZZ)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method h(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/n$ae;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
