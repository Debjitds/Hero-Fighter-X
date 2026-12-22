.class public final Lcom/google/android/gms/internal/do;
.super Ljava/lang/Object;


# static fields
.field private static final lA:Lcom/google/android/gms/internal/dk;

.field public static final mw:Ljava/lang/Object;


# instance fields
.field private ms:J

.field private mt:J

.field private mu:J

.field private mv:Lcom/google/android/gms/internal/dn;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/dk;

    const-string v1, "RequestTracker"

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/dk;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/do;->lA:Lcom/google/android/gms/internal/dk;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/do;->mw:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/gms/internal/do;->ms:J

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/google/android/gms/internal/do;->mt:J

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/google/android/gms/internal/do;->mu:J

    return-void
.end method

.method private be()V
    .locals 2

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/google/android/gms/internal/do;->mt:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/do;->mv:Lcom/google/android/gms/internal/dn;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/google/android/gms/internal/do;->mu:J

    return-void
.end method


# virtual methods
.method public a(JLcom/google/android/gms/internal/dn;)V
    .locals 4

    sget-object v0, Lcom/google/android/gms/internal/do;->mw:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/do;->mv:Lcom/google/android/gms/internal/dn;

    iget-wide v2, p0, Lcom/google/android/gms/internal/do;->mt:J

    iput-wide p1, p0, Lcom/google/android/gms/internal/do;->mt:J

    iput-object p3, p0, Lcom/google/android/gms/internal/do;->mv:Lcom/google/android/gms/internal/dn;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/do;->mu:J

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    invoke-interface {v1, v2, v3}, Lcom/google/android/gms/internal/dn;->g(J)V

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public b(JILorg/json/JSONObject;)Z
    .locals 7

    sget-object v0, Lcom/google/android/gms/internal/do;->mw:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/google/android/gms/internal/do;->mt:J

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    cmp-long v6, v1, v3

    if-eqz v6, :cond_0

    cmp-long v3, v1, p1

    if-nez v3, :cond_0

    sget-object v3, Lcom/google/android/gms/internal/do;->lA:Lcom/google/android/gms/internal/dk;

    const-string v4, "request %d completed"

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v1, v6, v5

    invoke-virtual {v3, v4, v6}, Lcom/google/android/gms/internal/dk;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/do;->mv:Lcom/google/android/gms/internal/dn;

    invoke-direct {p0}, Lcom/google/android/gms/internal/do;->be()V

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/google/android/gms/internal/dn;->a(JILorg/json/JSONObject;)V

    :cond_1
    return v5

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public bf()Z
    .locals 6

    sget-object v0, Lcom/google/android/gms/internal/do;->mw:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/google/android/gms/internal/do;->mt:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public c(JI)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    move-result p1

    return p1
.end method

.method public clear()V
    .locals 6

    sget-object v0, Lcom/google/android/gms/internal/do;->mw:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/google/android/gms/internal/do;->mt:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    invoke-direct {p0}, Lcom/google/android/gms/internal/do;->be()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public d(JI)Z
    .locals 8

    sget-object v0, Lcom/google/android/gms/internal/do;->mw:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/google/android/gms/internal/do;->mt:J

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    cmp-long v7, v1, v3

    if-eqz v7, :cond_0

    iget-wide v3, p0, Lcom/google/android/gms/internal/do;->mu:J

    sub-long/2addr p1, v3

    iget-wide v3, p0, Lcom/google/android/gms/internal/do;->ms:J

    cmp-long v7, p1, v3

    if-ltz v7, :cond_0

    sget-object p1, Lcom/google/android/gms/internal/do;->lA:Lcom/google/android/gms/internal/dk;

    const-string p2, "request %d timed out"

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v1, v3, v5

    invoke-virtual {p1, p2, v3}, Lcom/google/android/gms/internal/dk;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-wide p1, p0, Lcom/google/android/gms/internal/do;->mt:J

    iget-object v1, p0, Lcom/google/android/gms/internal/do;->mv:Lcom/google/android/gms/internal/dn;

    invoke-direct {p0}, Lcom/google/android/gms/internal/do;->be()V

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x0

    move-object v1, v6

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    invoke-interface {v1, p1, p2, p3, v6}, Lcom/google/android/gms/internal/dn;->a(JILorg/json/JSONObject;)V

    :cond_1
    return v5

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public i(J)Z
    .locals 6

    sget-object v0, Lcom/google/android/gms/internal/do;->mw:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/google/android/gms/internal/do;->mt:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    cmp-long v3, v1, p1

    if-nez v3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
