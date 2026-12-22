.class Lcom/jirbo/adcolony/n$ab;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ab"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:I

.field c:I

.field d:I

.field e:Z

.field f:Z

.field g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field h:Lcom/jirbo/adcolony/n$ac;

.field i:Lcom/jirbo/adcolony/n$d;

.field j:Lcom/jirbo/adcolony/n$ad;

.field k:Lcom/jirbo/adcolony/ag;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(II)I
    .locals 1

    if-gtz p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    if-ge p1, p2, :cond_2

    return p1

    :cond_2
    :goto_0
    return p2
.end method

.method a(Lcom/jirbo/adcolony/n$a;)I
    .locals 14

    const-string v0, "Ad is not ready to be played due to the session play cap for zone "

    const-string v1, "Ad is not ready to be played due to the daily play cap for zone "

    monitor-enter p0

    :try_start_0
    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    iget-object v3, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/t;->b(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget v3, v3, Lcom/jirbo/adcolony/n$n;->g:I

    const-wide/16 v4, 0x3e8

    const/4 v6, 0x7

    if-eqz v3, :cond_0

    sget-wide v7, Lcom/jirbo/adcolony/a;->ab:J

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-eqz v11, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lcom/jirbo/adcolony/a;->ab:J

    sub-long/2addr v7, v9

    div-long/2addr v7, v4

    int-to-long v9, v3

    cmp-long v3, v7, v9

    if-ltz v3, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->c()V

    sput v6, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "The volatile expiration for this ad has been hit."

    :goto_0
    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->c(Ljava/lang/String;)I

    move-result p1

    goto/16 :goto_2

    :cond_0
    iget-object v3, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget v3, v3, Lcom/jirbo/adcolony/n$n;->h:I

    const/4 v7, -0x1

    if-lez v3, :cond_1

    sget-object v8, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v8, v8, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    iget v9, p1, Lcom/jirbo/adcolony/n$a;->d:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lcom/jirbo/adcolony/a;->ab:J

    sub-long/2addr v10, v12

    div-long/2addr v10, v4

    long-to-double v4, v10

    invoke-virtual {v8, v9, v4, v5}, Lcom/jirbo/adcolony/t;->a(ID)I

    move-result v4

    sub-int v4, v3, v4

    invoke-virtual {p0, v7, v4}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v7

    :cond_1
    if-nez v7, :cond_2

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->c()V

    sput v6, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Ad is not ready to be played due to the volatile play cap."

    goto :goto_0

    :cond_2
    iget v3, p0, Lcom/jirbo/adcolony/n$ab;->c:I

    if-lez v3, :cond_3

    sub-int/2addr v3, v2

    invoke-virtual {p0, v7, v3}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v7

    :cond_3
    if-nez v7, :cond_4

    const/4 p1, 0x5

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    iget v1, p0, Lcom/jirbo/adcolony/n$ab;->d:I

    if-lez v1, :cond_5

    sget-object v3, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v3, v3, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    iget-object v4, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/jirbo/adcolony/t;->a(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {p0, v7, v1}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v7

    :cond_5
    if-nez v7, :cond_6

    const/4 p1, 0x3

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$ad;->a:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ad;->b:Lcom/jirbo/adcolony/n$z;

    iget v0, v0, Lcom/jirbo/adcolony/n$z;->a:I

    if-lez v0, :cond_7

    sub-int/2addr v0, v2

    invoke-virtual {p0, v7, v0}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v7

    :cond_7
    const/4 v0, 0x4

    if-nez v7, :cond_8

    sput v0, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Ad is not ready to be played due to the V4VC daily play cap."

    goto/16 :goto_0

    :cond_8
    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$ad;->b:Lcom/jirbo/adcolony/n$z;

    iget v1, v1, Lcom/jirbo/adcolony/n$z;->c:I

    iget-object v2, p0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ad;->b:Lcom/jirbo/adcolony/n$z;

    iget v2, v2, Lcom/jirbo/adcolony/n$z;->b:I

    if-lez v2, :cond_9

    sget-object v3, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v3, v3, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    iget-object v4, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    int-to-double v8, v1

    invoke-virtual {v3, v4, v8, v9}, Lcom/jirbo/adcolony/t;->a(Ljava/lang/String;D)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-virtual {p0, v7, v2}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v1

    move v7, v1

    :cond_9
    if-nez v7, :cond_a

    sput v0, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Ad is not ready to be played due to the V4VC custom play cap."

    goto/16 :goto_0

    :cond_a
    iget v0, p1, Lcom/jirbo/adcolony/n$a;->d:I

    iget-object v1, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget v1, v1, Lcom/jirbo/adcolony/n$n;->a:I

    if-lez v1, :cond_b

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/t;->a(I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v7, v1}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v7

    :cond_b
    if-nez v7, :cond_c

    sput v6, Lcom/jirbo/adcolony/a;->ac:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->c()V

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Ad is not ready to be played due to the daily play cap."

    goto/16 :goto_0

    :cond_c
    iget-object v1, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget v1, v1, Lcom/jirbo/adcolony/n$n;->f:I

    if-lez v1, :cond_d

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/t;->b(I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v7, v1}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v7

    :cond_d
    if-nez v7, :cond_e

    sput v6, Lcom/jirbo/adcolony/a;->ac:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->c()V

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Ad is not ready to be played due to the weekly play cap."

    goto/16 :goto_0

    :cond_e
    iget-object v1, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget v1, v1, Lcom/jirbo/adcolony/n$n;->e:I

    if-lez v1, :cond_f

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/t;->c(I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v7, v1}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v7

    :cond_f
    if-nez v7, :cond_10

    sput v6, Lcom/jirbo/adcolony/a;->ac:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->c()V

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Ad is not ready to be played due to the monthly play cap."

    goto/16 :goto_0

    :cond_10
    iget-object v1, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget v1, v1, Lcom/jirbo/adcolony/n$n;->d:I

    if-lez v1, :cond_11

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/t;->d(I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v7, v1}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result v1

    goto :goto_1

    :cond_11
    move v1, v7

    :goto_1
    if-nez v1, :cond_12

    sput v6, Lcom/jirbo/adcolony/a;->ac:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->c()V

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "Ad is not ready to be played due to the half-year play cap."

    goto/16 :goto_0

    :cond_12
    iget-object v2, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget v2, v2, Lcom/jirbo/adcolony/n$n;->c:I

    iget-object p1, p1, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    iget p1, p1, Lcom/jirbo/adcolony/n$n;->b:I

    if-lez p1, :cond_13

    sget-object v3, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v3, v3, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    int-to-double v4, v2

    invoke-virtual {v3, v0, v4, v5}, Lcom/jirbo/adcolony/t;->a(ID)I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, v1, p1}, Lcom/jirbo/adcolony/n$ab;->a(II)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_13
    move p1, v1

    :goto_2
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a()Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/n$ab;->a(ZZ)Z

    move-result v0

    return v0
.end method

.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "uuid"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    const-string v1, "enabled"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const-string v1, "active"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    iget-boolean v2, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "play_interval"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$ab;->b:I

    const-string v1, "daily_play_cap"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$ab;->c:I

    const-string v1, "session_play_cap"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$ab;->d:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    const-string v1, "play_order"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->d(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    if-nez v1, :cond_2

    return v0

    :cond_2
    new-instance v1, Lcom/jirbo/adcolony/n$ac;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$ac;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$ab;->h:Lcom/jirbo/adcolony/n$ac;

    const-string v2, "tracking"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$ac;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    :cond_3
    new-instance v1, Lcom/jirbo/adcolony/n$d;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$d;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    const-string v2, "ads"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->c(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$d;->a(Lcom/jirbo/adcolony/ADCData$c;)Z

    move-result v1

    if-nez v1, :cond_4

    return v0

    :cond_4
    new-instance v1, Lcom/jirbo/adcolony/n$ad;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$ad;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    const-string v2, "v4vc"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/n$ad;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result p1

    if-nez p1, :cond_5

    return v0

    :cond_5
    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->g:Lcom/jirbo/adcolony/ah;

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/ah;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/ag;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    :cond_6
    :goto_0
    return v3
.end method

.method a(Z)Z
    .locals 4

    if-nez p1, :cond_0

    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    :cond_0
    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$d;->a()I

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_5

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->i()Lcom/jirbo/adcolony/n$a;

    move-result-object v2

    if-nez v2, :cond_3

    return v0

    :cond_3
    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$a;->a()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->k()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_6

    return v0

    :cond_6
    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/n$ab;->a(Lcom/jirbo/adcolony/n$a;)I

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    :goto_2
    return v0
.end method

.method a(ZZ)Z
    .locals 4

    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/n$ab;->a(Z)Z

    move-result p1

    return p1

    :cond_0
    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const/4 p2, 0x1

    if-eqz p1, :cond_9

    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    if-nez p1, :cond_1

    goto :goto_5

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$d;->a()I

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_3

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_5

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->i()Lcom/jirbo/adcolony/n$a;

    move-result-object v2

    if-nez v2, :cond_3

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string p2, "Ad is not ready to be played due to an unknown error."

    :goto_1
    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_3
    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$a;->a()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->k()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_6

    const/4 p1, 0x6

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string p2, "Ad is not ready to be played as required assets are still downloading or otherwise missing."

    goto :goto_1

    :cond_6
    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/n$ab;->a(Lcom/jirbo/adcolony/n$a;)I

    move-result p1

    if-eqz p1, :cond_7

    return p2

    :cond_7
    return v0

    :cond_8
    :goto_3
    const/4 p1, 0x5

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Ad is not ready to be played, as AdColony currently has no videos available to be played in zone "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    :goto_4
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_9
    :goto_5
    sput p2, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Ad is not ready to be played, as zone "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is disabled or inactive."

    goto :goto_4
.end method

.method b()Z
    .locals 5

    iget v0, p0, Lcom/jirbo/adcolony/n$ab;->b:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    return v1

    :cond_0
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->g:Lcom/jirbo/adcolony/ah;

    iput-boolean v2, v0, Lcom/jirbo/adcolony/ah;->b:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v3, v0, Lcom/jirbo/adcolony/ag;->b:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v0, Lcom/jirbo/adcolony/ag;->b:I

    if-nez v3, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v0, v0, Lcom/jirbo/adcolony/ag;->b:I

    iget v3, p0, Lcom/jirbo/adcolony/n$ab;->b:I

    if-lt v0, v3, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iput v1, v0, Lcom/jirbo/adcolony/ag;->b:I

    :cond_2
    return v2
.end method

.method b(Z)Z
    .locals 2

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->f()Z

    move-result p1

    return p1

    :cond_0
    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const-string v0, "Ad is not ready, as zone "

    const/4 v1, 0x1

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$d;->a()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x5

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ad is not ready, as there are currently no ads to play in zone "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$d;->b()Lcom/jirbo/adcolony/n$a;

    move-result-object p1

    iget-object p1, p1, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/n$c;->a:Z

    if-eqz p1, :cond_3

    const/16 p1, 0xe

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is V4VC enabled and must be played using an AdColonyV4VCAd object."

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    return v1

    :cond_4
    :goto_2
    sput v1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is disabled or inactive."

    goto :goto_1
.end method

.method c()V
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/b;->e()V

    return-void
.end method

.method c(Z)Z
    .locals 2

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->h()Z

    move-result p1

    return p1

    :cond_0
    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const-string v0, "Ad is not ready, as zone "

    const/4 v1, 0x1

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$d;->a()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x5

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ad is not ready, as there are currently no ads to play in zone "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$d;->b()Lcom/jirbo/adcolony/n$a;

    move-result-object p1

    iget-object p1, p1, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/n$c;->a:Z

    if-eqz p1, :cond_3

    return v1

    :cond_3
    const/16 p1, 0xf

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not V4VC enabled and must be played using an AdColonyVideoAd object."

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    :goto_2
    sput v1, Lcom/jirbo/adcolony/a;->ac:I

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is disabled or inactive."

    goto :goto_1
.end method

.method d()I
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/n$ab;->i()Lcom/jirbo/adcolony/n$a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/n$ab;->a(Lcom/jirbo/adcolony/n$a;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method e()Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/n$ab;->b(Z)Z

    move-result v0

    return v0
.end method

.method f()Z
    .locals 2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$d;->a()I

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$d;->b()Lcom/jirbo/adcolony/n$a;

    move-result-object v0

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$c;->a:Z

    if-eqz v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x1

    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method g()Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/n$ab;->c(Z)Z

    move-result v0

    return v0
.end method

.method h()Z
    .locals 2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$d;->a()I

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$d;->b()Lcom/jirbo/adcolony/n$a;

    move-result-object v0

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$c;->a:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method i()Lcom/jirbo/adcolony/n$a;
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v2, v2, Lcom/jirbo/adcolony/ag;->c:I

    iget-object v3, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    rem-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/n$d;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$a;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method j()Lcom/jirbo/adcolony/n$a;
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v1, v1, Lcom/jirbo/adcolony/ag;->c:I

    iget-object v2, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/n$d;->b(I)Lcom/jirbo/adcolony/n$a;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method k()V
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v1, v0, Lcom/jirbo/adcolony/ag;->c:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/jirbo/adcolony/n$ab;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    rem-int/2addr v1, v2

    iput v1, v0, Lcom/jirbo/adcolony/ag;->c:I

    :cond_0
    return-void
.end method

.method l()V
    .locals 2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$ab;->e:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$ab;->f:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/n$d;->a()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/n$ab;->i:Lcom/jirbo/adcolony/n$d;

    invoke-virtual {v1, v0}, Lcom/jirbo/adcolony/n$d;->a(I)Lcom/jirbo/adcolony/n$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/jirbo/adcolony/n$a;->b()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
