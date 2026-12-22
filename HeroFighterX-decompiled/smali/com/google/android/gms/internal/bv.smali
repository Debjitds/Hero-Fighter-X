.class public final Lcom/google/android/gms/internal/bv;
.super Lcom/google/android/gms/internal/cm;

# interfaces
.implements Lcom/google/android/gms/internal/bw$a;
.implements Lcom/google/android/gms/internal/cx$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/bv$a;
    }
.end annotation


# instance fields
.field private final ed:Lcom/google/android/gms/internal/bb;

.field private final fx:Ljava/lang/Object;

.field private fy:Lcom/google/android/gms/internal/au;

.field private final gv:Lcom/google/android/gms/internal/cw;

.field private final hb:Lcom/google/android/gms/internal/bu$a;

.field private final hc:Ljava/lang/Object;

.field private final hd:Lcom/google/android/gms/internal/bz$a;

.field private final he:Lcom/google/android/gms/internal/h;

.field private hf:Lcom/google/android/gms/internal/cm;

.field private hg:Lcom/google/android/gms/internal/cb;

.field private hh:Z

.field private hi:Lcom/google/android/gms/internal/as;

.field private hj:Lcom/google/android/gms/internal/ay;

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz$a;Lcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/cw;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/bu$a;)V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/cm;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/bv;->hc:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bv;->hh:Z

    iput-object p5, p0, Lcom/google/android/gms/internal/bv;->ed:Lcom/google/android/gms/internal/bb;

    iput-object p6, p0, Lcom/google/android/gms/internal/bv;->hb:Lcom/google/android/gms/internal/bu$a;

    iput-object p4, p0, Lcom/google/android/gms/internal/bv;->gv:Lcom/google/android/gms/internal/cw;

    iput-object p1, p0, Lcom/google/android/gms/internal/bv;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/internal/bv;->hd:Lcom/google/android/gms/internal/bz$a;

    iput-object p3, p0, Lcom/google/android/gms/internal/bv;->he:Lcom/google/android/gms/internal/h;

    return-void
.end method

.method private a(Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/x;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bv$a;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v0, v0, Lcom/google/android/gms/internal/cb;->hB:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v0, v0, Lcom/google/android/gms/internal/cb;->hB:Ljava/lang/String;

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x2

    const-string v4, "Could not parse the ad size from the ad response: "

    if-ne v2, v3, :cond_4

    :try_start_0
    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v3, p1, Lcom/google/android/gms/internal/bz;->em:Lcom/google/android/gms/internal/x;

    iget-object v3, v3, Lcom/google/android/gms/internal/x;->eH:[Lcom/google/android/gms/internal/x;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    iget-object v7, p0, Lcom/google/android/gms/internal/bv;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    iget v8, v6, Lcom/google/android/gms/internal/x;->width:I

    const/4 v9, -0x1

    if-ne v8, v9, :cond_0

    iget v8, v6, Lcom/google/android/gms/internal/x;->widthPixels:I

    int-to-float v8, v8

    div-float/2addr v8, v7

    float-to-int v8, v8

    goto :goto_1

    :cond_0
    iget v8, v6, Lcom/google/android/gms/internal/x;->width:I

    :goto_1
    iget v9, v6, Lcom/google/android/gms/internal/x;->height:I

    const/4 v10, -0x2

    if-ne v9, v10, :cond_1

    iget v9, v6, Lcom/google/android/gms/internal/x;->heightPixels:I

    int-to-float v9, v9

    div-float/2addr v9, v7

    float-to-int v7, v9

    goto :goto_2

    :cond_1
    iget v7, v6, Lcom/google/android/gms/internal/x;->height:I

    :goto_2
    if-ne v2, v8, :cond_2

    if-ne v0, v7, :cond_2

    new-instance v0, Lcom/google/android/gms/internal/x;

    iget-object p1, p1, Lcom/google/android/gms/internal/bz;->em:Lcom/google/android/gms/internal/x;

    iget-object p1, p1, Lcom/google/android/gms/internal/x;->eH:[Lcom/google/android/gms/internal/x;

    invoke-direct {v0, v6, p1}, Lcom/google/android/gms/internal/x;-><init>(Lcom/google/android/gms/internal/x;[Lcom/google/android/gms/internal/x;)V

    return-object v0

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "The ad size from the ad response was not one of the requested sizes: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v2, v2, Lcom/google/android/gms/internal/cb;->hB:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, v1}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1

    :catch_0
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v2, v2, Lcom/google/android/gms/internal/cb;->hB:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, v1}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1

    :cond_4
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v2, v2, Lcom/google/android/gms/internal/cb;->hB:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, v1}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1

    :cond_5
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    const-string v0, "The ad response must specify one of the supported ad sizes."

    invoke-direct {p1, v0, v1}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/bv;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    return-object p0
.end method

.method private a(Lcom/google/android/gms/internal/bz;J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bv$a;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hc:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lcom/google/android/gms/internal/as;

    iget-object v2, p0, Lcom/google/android/gms/internal/bv;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/android/gms/internal/bv;->ed:Lcom/google/android/gms/internal/bb;

    iget-object v4, p0, Lcom/google/android/gms/internal/bv;->fy:Lcom/google/android/gms/internal/au;

    invoke-direct {v1, v2, p1, v3, v4}, Lcom/google/android/gms/internal/as;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/au;)V

    iput-object v1, p0, Lcom/google/android/gms/internal/bv;->hi:Lcom/google/android/gms/internal/as;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/32 v2, 0xea60

    invoke-virtual {v1, p2, p3, v2, v3}, Lcom/google/android/gms/internal/as;->a(JJ)Lcom/google/android/gms/internal/ay;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/bv;->hj:Lcom/google/android/gms/internal/ay;

    iget p1, p1, Lcom/google/android/gms/internal/ay;->ga:I

    if-eqz p1, :cond_1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unexpected mediation result: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/google/android/gms/internal/bv;->hj:Lcom/google/android/gms/internal/ay;

    iget p3, p3, Lcom/google/android/gms/internal/ay;->ga:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {p1, p2, p3}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1

    :cond_0
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    const-string p2, "No fill from any mediation ad networks."

    const/4 p3, 0x3

    invoke-direct {p1, p2, p3}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private aj()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bv$a;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget v0, v0, Lcom/google/android/gms/internal/cb;->errorCode:I

    const/4 v1, -0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v0, v0, Lcom/google/android/gms/internal/cb;->hw:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/cb;->hy:Z

    if-eqz v0, :cond_1

    :try_start_0
    new-instance v0, Lcom/google/android/gms/internal/au;

    iget-object v1, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v1, v1, Lcom/google/android/gms/internal/cb;->hw:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/au;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bv;->fy:Lcom/google/android/gms/internal/au;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    new-instance v0, Lcom/google/android/gms/internal/bv$a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not parse mediation config: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v2, v2, Lcom/google/android/gms/internal/cb;->hw:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw v0

    :cond_1
    :goto_0
    return-void

    :cond_2
    new-instance v0, Lcom/google/android/gms/internal/bv$a;

    const-string v1, "No fill from ad server."

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method static synthetic b(Lcom/google/android/gms/internal/bv;)Lcom/google/android/gms/internal/bu$a;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/bv;->hb:Lcom/google/android/gms/internal/bu$a;

    return-object p0
.end method

.method private b(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bv$a;
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/cs;->iI:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/gms/internal/bv$3;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/bv$3;-><init>(Lcom/google/android/gms/internal/bv;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/bv;->d(J)V

    return-void
.end method

.method static synthetic c(Lcom/google/android/gms/internal/bv;)Lcom/google/android/gms/internal/cb;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    return-object p0
.end method

.method private c(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bv$a;
        }
    .end annotation

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/bv;->e(J)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hc:Ljava/lang/Object;

    monitor-enter v0

    const/4 p1, 0x0

    :try_start_0
    iput-object p1, p0, Lcom/google/android/gms/internal/bv;->hf:Lcom/google/android/gms/internal/cm;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget p1, p1, Lcom/google/android/gms/internal/cb;->errorCode:I

    const/4 p2, -0x2

    if-eq p1, p2, :cond_2

    iget-object p1, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget p1, p1, Lcom/google/android/gms/internal/cb;->errorCode:I

    const/4 p2, -0x3

    if-ne p1, p2, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "There was a problem getting an ad response. ErrorCode: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget v0, v0, Lcom/google/android/gms/internal/cb;->errorCode:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget v0, v0, Lcom/google/android/gms/internal/cb;->errorCode:I

    invoke-direct {p1, p2, v0}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_3
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    const-string p2, "Timed out waiting for ad response."

    const/4 v0, 0x2

    invoke-direct {p1, p2, v0}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1
.end method

.method static synthetic d(Lcom/google/android/gms/internal/bv;)Lcom/google/android/gms/internal/cw;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/bv;->gv:Lcom/google/android/gms/internal/cw;

    return-object p0
.end method

.method private d(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bv$a;
        }
    .end annotation

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/bv;->e(J)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/google/android/gms/internal/bv;->hh:Z

    if-eqz v0, :cond_0

    return-void

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    const-string p2, "Timed out waiting for WebView to finish loading."

    const/4 v0, 0x2

    invoke-direct {p1, p2, v0}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1
.end method

.method private e(J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/bv$a;
        }
    .end annotation

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/32 p1, 0xea60

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    invoke-virtual {v0, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    new-instance p1, Lcom/google/android/gms/internal/bv$a;

    const-string p2, "Ad request cancelled."

    const/4 v0, -0x1

    invoke-direct {p1, p2, v0}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw p1
.end method


# virtual methods
.method public a(Lcom/google/android/gms/internal/cb;)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, "Received ad response."

    invoke-static {v1}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object p1, p0, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Lcom/google/android/gms/internal/cw;)V
    .locals 1

    iget-object p1, p0, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    const-string v0, "WebView finished loading."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bv;->hh:Z

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public ai()V
    .locals 30

    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/google/android/gms/internal/bv;->fx:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    const-string v0, "AdLoaderBackgroundTask started."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->he:Lcom/google/android/gms/internal/h;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/h;->g()Lcom/google/android/gms/internal/d;

    move-result-object v0

    iget-object v3, v1, Lcom/google/android/gms/internal/bv;->mContext:Landroid/content/Context;

    invoke-interface {v0, v3}, Lcom/google/android/gms/internal/d;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/google/android/gms/internal/bz;

    iget-object v4, v1, Lcom/google/android/gms/internal/bv;->hd:Lcom/google/android/gms/internal/bz$a;

    invoke-direct {v3, v4, v0}, Lcom/google/android/gms/internal/bz;-><init>(Lcom/google/android/gms/internal/bz$a;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->mContext:Landroid/content/Context;

    invoke-static {v0, v3, v1}, Lcom/google/android/gms/internal/bw;->a(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bw$a;)Lcom/google/android/gms/internal/cm;

    move-result-object v0

    iget-object v7, v1, Lcom/google/android/gms/internal/bv;->hc:Ljava/lang/Object;

    monitor-enter v7
    :try_end_1
    .catch Lcom/google/android/gms/internal/bv$a; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iput-object v0, v1, Lcom/google/android/gms/internal/bv;->hf:Lcom/google/android/gms/internal/cm;

    if-eqz v0, :cond_2

    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-direct {v1, v5, v6}, Lcom/google/android/gms/internal/bv;->c(J)V

    invoke-direct {v1}, Lcom/google/android/gms/internal/bv;->aj()V

    iget-object v0, v3, Lcom/google/android/gms/internal/bz;->em:Lcom/google/android/gms/internal/x;

    iget-object v0, v0, Lcom/google/android/gms/internal/x;->eH:[Lcom/google/android/gms/internal/x;

    if-eqz v0, :cond_0

    invoke-direct {v1, v3}, Lcom/google/android/gms/internal/bv;->a(Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/x;

    move-result-object v0
    :try_end_3
    .catch Lcom/google/android/gms/internal/bv$a; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v7, v0

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    :try_start_4
    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/cb;->hy:Z

    if-eqz v0, :cond_1

    invoke-direct {v1, v3, v5, v6}, Lcom/google/android/gms/internal/bv;->a(Lcom/google/android/gms/internal/bz;J)V

    goto :goto_1

    :cond_1
    invoke-direct {v1, v5, v6}, Lcom/google/android/gms/internal/bv;->b(J)V
    :try_end_4
    .catch Lcom/google/android/gms/internal/bv$a; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_1
    const/4 v0, -0x2

    const/4 v12, -0x2

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_2

    :cond_2
    :try_start_5
    new-instance v0, Lcom/google/android/gms/internal/bv$a;

    const-string v5, "Could not start the ad request service."

    const/4 v6, 0x0

    invoke-direct {v0, v5, v6}, Lcom/google/android/gms/internal/bv$a;-><init>(Ljava/lang/String;I)V

    throw v0

    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Lcom/google/android/gms/internal/bv$a; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catch_1
    move-exception v0

    const/4 v7, 0x0

    :goto_2
    :try_start_7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/bv$a;->getErrorCode()I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_4

    const/4 v6, -0x1

    if-ne v5, v6, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/bv$a;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    goto :goto_4

    :cond_4
    :goto_3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/bv$a;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    :goto_4
    new-instance v0, Lcom/google/android/gms/internal/cb;

    invoke-direct {v0, v5}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    iput-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    sget-object v0, Lcom/google/android/gms/internal/cs;->iI:Landroid/os/Handler;

    new-instance v6, Lcom/google/android/gms/internal/bv$1;

    invoke-direct {v6, v1}, Lcom/google/android/gms/internal/bv$1;-><init>(Lcom/google/android/gms/internal/bv;)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move v12, v5

    :goto_5
    move-object/from16 v27, v7

    new-instance v8, Lcom/google/android/gms/internal/cj;

    iget-object v9, v3, Lcom/google/android/gms/internal/bz;->hr:Lcom/google/android/gms/internal/v;

    iget-object v10, v1, Lcom/google/android/gms/internal/bv;->gv:Lcom/google/android/gms/internal/cw;

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v11, v0, Lcom/google/android/gms/internal/cb;->fK:Ljava/util/List;

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v13, v0, Lcom/google/android/gms/internal/cb;->fL:Ljava/util/List;

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-object v14, v0, Lcom/google/android/gms/internal/cb;->hA:Ljava/util/List;

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget v15, v0, Lcom/google/android/gms/internal/cb;->orientation:I

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-wide v5, v0, Lcom/google/android/gms/internal/cb;->fO:J

    iget-object v0, v3, Lcom/google/android/gms/internal/bz;->hu:Ljava/lang/String;

    iget-object v3, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    iget-boolean v3, v3, Lcom/google/android/gms/internal/cb;->hy:Z

    iget-object v7, v1, Lcom/google/android/gms/internal/bv;->hj:Lcom/google/android/gms/internal/ay;

    if-eqz v7, :cond_5

    iget-object v7, v7, Lcom/google/android/gms/internal/ay;->gb:Lcom/google/android/gms/internal/at;

    move-object/from16 v20, v7

    goto :goto_6

    :cond_5
    const/16 v20, 0x0

    :goto_6
    iget-object v7, v1, Lcom/google/android/gms/internal/bv;->hj:Lcom/google/android/gms/internal/ay;

    if-eqz v7, :cond_6

    iget-object v7, v7, Lcom/google/android/gms/internal/ay;->gc:Lcom/google/android/gms/internal/bc;

    move-object/from16 v21, v7

    goto :goto_7

    :cond_6
    const/16 v21, 0x0

    :goto_7
    iget-object v7, v1, Lcom/google/android/gms/internal/bv;->hj:Lcom/google/android/gms/internal/ay;

    if-eqz v7, :cond_7

    iget-object v7, v7, Lcom/google/android/gms/internal/ay;->gd:Ljava/lang/String;

    move-object/from16 v22, v7

    goto :goto_8

    :cond_7
    const/16 v22, 0x0

    :goto_8
    iget-object v7, v1, Lcom/google/android/gms/internal/bv;->fy:Lcom/google/android/gms/internal/au;

    iget-object v4, v1, Lcom/google/android/gms/internal/bv;->hj:Lcom/google/android/gms/internal/ay;

    if-eqz v4, :cond_8

    iget-object v4, v4, Lcom/google/android/gms/internal/ay;->ge:Lcom/google/android/gms/internal/aw;

    move-object/from16 v24, v4

    goto :goto_9

    :cond_8
    const/16 v24, 0x0

    :goto_9
    iget-object v4, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    move/from16 v19, v3

    iget-wide v3, v4, Lcom/google/android/gms/internal/cb;->hz:J

    move-object/from16 v18, v0

    iget-object v0, v1, Lcom/google/android/gms/internal/bv;->hg:Lcom/google/android/gms/internal/cb;

    move-wide/from16 v25, v3

    iget-wide v3, v0, Lcom/google/android/gms/internal/cb;->hx:J

    move-wide/from16 v28, v3

    move-wide/from16 v16, v5

    move-object/from16 v23, v7

    invoke-direct/range {v8 .. v29}, Lcom/google/android/gms/internal/cj;-><init>(Lcom/google/android/gms/internal/v;Lcom/google/android/gms/internal/cw;Ljava/util/List;ILjava/util/List;Ljava/util/List;IJLjava/lang/String;ZLcom/google/android/gms/internal/at;Lcom/google/android/gms/internal/bc;Ljava/lang/String;Lcom/google/android/gms/internal/au;Lcom/google/android/gms/internal/aw;JLcom/google/android/gms/internal/x;J)V

    sget-object v0, Lcom/google/android/gms/internal/cs;->iI:Landroid/os/Handler;

    new-instance v3, Lcom/google/android/gms/internal/bv$2;

    invoke-direct {v3, v1, v8}, Lcom/google/android/gms/internal/bv$2;-><init>(Lcom/google/android/gms/internal/bv;Lcom/google/android/gms/internal/cj;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    monitor-exit v2

    return-void

    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw v0
.end method

.method public onStop()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bv;->hc:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/bv;->hf:Lcom/google/android/gms/internal/cm;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cm;->cancel()V

    :cond_0
    iget-object v1, p0, Lcom/google/android/gms/internal/bv;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cw;->stopLoading()V

    iget-object v1, p0, Lcom/google/android/gms/internal/bv;->gv:Lcom/google/android/gms/internal/cw;

    invoke-static {v1}, Lcom/google/android/gms/internal/co;->a(Landroid/webkit/WebView;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/bv;->hi:Lcom/google/android/gms/internal/as;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/google/android/gms/internal/as;->cancel()V

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
