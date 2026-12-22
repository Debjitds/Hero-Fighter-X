.class public Lcom/google/android/gms/internal/dl;
.super Lcom/google/android/gms/internal/df;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/dl$a;
    }
.end annotation


# static fields
.field private static final me:J

.field private static final mf:J

.field private static final mg:J

.field private static final mh:J


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private mi:J

.field private mj:Lcom/google/android/gms/cast/MediaStatus;

.field private final mk:Lcom/google/android/gms/internal/do;

.field private final ml:Lcom/google/android/gms/internal/do;

.field private final mm:Lcom/google/android/gms/internal/do;

.field private final mn:Lcom/google/android/gms/internal/do;

.field private final mo:Lcom/google/android/gms/internal/do;

.field private final mp:Ljava/lang/Runnable;

.field private mq:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/gms/internal/dl;->me:J

    sget-object v0, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x18

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/gms/internal/dl;->mf:J

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x5

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/gms/internal/dl;->mg:J

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/google/android/gms/internal/dl;->mh:J

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const-string v0, "urn:x-cast:com.google.cast.media"

    const-string v1, "MediaControlChannel"

    invoke-direct {p0, v0, v1}, Lcom/google/android/gms/internal/df;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/google/android/gms/internal/dl$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/dl$a;-><init>(Lcom/google/android/gms/internal/dl;Lcom/google/android/gms/internal/dl$1;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mp:Ljava/lang/Runnable;

    new-instance v0, Lcom/google/android/gms/internal/do;

    sget-wide v1, Lcom/google/android/gms/internal/dl;->mf:J

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/do;-><init>(J)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    new-instance v0, Lcom/google/android/gms/internal/do;

    sget-wide v1, Lcom/google/android/gms/internal/dl;->mg:J

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/do;-><init>(J)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    new-instance v0, Lcom/google/android/gms/internal/do;

    sget-wide v1, Lcom/google/android/gms/internal/dl;->me:J

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/do;-><init>(J)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    new-instance v0, Lcom/google/android/gms/internal/do;

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/do;-><init>(J)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    new-instance v0, Lcom/google/android/gms/internal/do;

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/do;-><init>(J)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;

    invoke-direct {p0}, Lcom/google/android/gms/internal/dl;->bd()V

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dl;)Lcom/google/android/gms/internal/do;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    return-object p0
.end method

.method private a(JLorg/json/JSONObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/do;->i(J)Z

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/do;->bf()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {v1, p1, p2}, Lcom/google/android/gms/internal/do;->i(J)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/do;->bf()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, p1, p2}, Lcom/google/android/gms/internal/do;->i(J)Z

    move-result v4

    if-eqz v4, :cond_3

    :cond_1
    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/do;->bf()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, p1, p2}, Lcom/google/android/gms/internal/do;->i(J)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    const/4 v1, 0x2

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    if-eqz v2, :cond_5

    or-int/lit8 v1, v1, 0x1

    :cond_5
    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v0, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v0, p3, v1}, Lcom/google/android/gms/cast/MediaStatus;->a(Lorg/json/JSONObject;I)I

    move-result p3

    goto :goto_4

    :cond_7
    :goto_3
    new-instance v0, Lcom/google/android/gms/cast/MediaStatus;

    invoke-direct {v0, p3}, Lcom/google/android/gms/cast/MediaStatus;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/dl;->mi:J

    const/4 p3, 0x7

    :goto_4
    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/dl;->mi:J

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->onStatusUpdated()V

    :cond_8
    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/gms/internal/dl;->mi:J

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->onStatusUpdated()V

    :cond_9
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_a

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->onMetadataUpdated()V

    :cond_a
    iget-object p3, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {p3, p1, p2, v3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object p3, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {p3, p1, p2, v3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object p3, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {p3, p1, p2, v3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object p3, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    invoke-virtual {p3, p1, p2, v3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object p3, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;

    invoke-virtual {p3, p1, p2, v3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/dl;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/gms/internal/dl;->mq:Z

    return p1
.end method

.method static synthetic b(Lcom/google/android/gms/internal/dl;)Lcom/google/android/gms/internal/do;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    return-object p0
.end method

.method static synthetic b(Lcom/google/android/gms/internal/dl;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/dl;->o(Z)V

    return-void
.end method

.method private bd()V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/dl;->o(Z)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/google/android/gms/internal/dl;->mi:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/do;->clear()V

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/do;->clear()V

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/do;->clear()V

    return-void
.end method

.method static synthetic c(Lcom/google/android/gms/internal/dl;)Lcom/google/android/gms/internal/do;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    return-object p0
.end method

.method static synthetic d(Lcom/google/android/gms/internal/dl;)Lcom/google/android/gms/internal/do;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    return-object p0
.end method

.method static synthetic e(Lcom/google/android/gms/internal/dl;)Lcom/google/android/gms/internal/do;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;

    return-object p0
.end method

.method private o(Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/google/android/gms/internal/dl;->mq:Z

    if-eq v0, p1, :cond_1

    iput-boolean p1, p0, Lcom/google/android/gms/internal/dl;->mq:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/google/android/gms/internal/dl;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mp:Ljava/lang/Runnable;

    sget-wide v1, Lcom/google/android/gms/internal/dl;->mh:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/dl;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mp:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final B(Ljava/lang/String;)V
    .locals 10

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->lx:Lcom/google/android/gms/internal/dk;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v4, "message received: %s"

    invoke-virtual {v0, v4, v2}, Lcom/google/android/gms/internal/dk;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x2

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "type"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "requestId"

    const-wide/16 v6, -0x1

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-string v7, "MEDIA_STATUS"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v4, "status"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v5, v6, v2}, Lcom/google/android/gms/internal/dl;->a(JLorg/json/JSONObject;)V

    return-void

    :cond_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->onStatusUpdated()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->onMetadataUpdated()V

    iget-object v2, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;

    invoke-virtual {v2, v5, v6, v3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    return-void

    :cond_1
    const-string v7, "INVALID_PLAYER_STATE"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v8, "customData"

    if-eqz v7, :cond_2

    :try_start_1
    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->lx:Lcom/google/android/gms/internal/dk;

    const-string v7, "received unexpected error: Invalid Player State."

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v7, v9}, Lcom/google/android/gms/internal/dk;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;

    :goto_0
    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    return-void

    :cond_2
    const-string v7, "LOAD_FAILED"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    goto :goto_0

    :cond_3
    const-string v7, "LOAD_CANCELLED"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v0, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    return-void

    :cond_4
    const-string v7, "INVALID_REQUEST"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->lx:Lcom/google/android/gms/internal/dk;

    const-string v7, "received unexpected error: Invalid Request."

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v7, v9}, Lcom/google/android/gms/internal/dk;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    invoke-virtual {v4, v5, v6, v1, v2}, Lcom/google/android/gms/internal/do;->b(JILorg/json/JSONObject;)Z

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    iget-object v4, p0, Lcom/google/android/gms/internal/dl;->lx:Lcom/google/android/gms/internal/dk;

    invoke-virtual {v2}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v3

    aput-object p1, v0, v1

    const-string p1, "Message is malformed (%s); ignoring: %s"

    invoke-virtual {v4, p1, v0}, Lcom/google/android/gms/internal/dk;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public a(Lcom/google/android/gms/internal/dn;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    iget-object v3, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;

    invoke-virtual {v3, v1, v2, p1}, Lcom/google/android/gms/internal/do;->a(JLcom/google/android/gms/internal/dn;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/dl;->o(Z)V

    :try_start_0
    const-string p1, "requestId"

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "type"

    const-string v3, "GET_STATUS"

    invoke-virtual {v0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    if-eqz p1, :cond_0

    const-string v3, "mediaSessionId"

    invoke-virtual {p1}, Lcom/google/android/gms/cast/MediaStatus;->aQ()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v1, v2, v0}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-wide v1
.end method

.method public a(Lcom/google/android/gms/internal/dn;DLorg/json/JSONObject;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalStateException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-static {p2, p3}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    iget-object v3, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {v3, v1, v2, p1}, Lcom/google/android/gms/internal/do;->a(JLcom/google/android/gms/internal/dn;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/dl;->o(Z)V

    :try_start_0
    const-string p1, "requestId"

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "type"

    const-string v3, "SET_VOLUME"

    invoke-virtual {v0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "mediaSessionId"

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aQ()J

    move-result-wide v3

    invoke-virtual {v0, p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "level"

    invoke-virtual {p1, v3, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string p2, "volume"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p4, :cond_0

    const-string p1, "customData"

    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v1, v2, p2}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-wide v1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Volume cannot be "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lcom/google/android/gms/internal/dn;JILorg/json/JSONObject;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    iget-object v3, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {v3, v1, v2, p1}, Lcom/google/android/gms/internal/do;->a(JLcom/google/android/gms/internal/dn;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/dl;->o(Z)V

    :try_start_0
    const-string v3, "requestId"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "type"

    const-string v4, "SEEK"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "mediaSessionId"

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aQ()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "currentTime"

    invoke-static {p2, p3}, Lcom/google/android/gms/internal/dh;->h(J)D

    move-result-wide p2

    invoke-virtual {v0, v3, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p2, "resumeState"

    if-ne p4, p1, :cond_0

    :try_start_1
    const-string p1, "PLAYBACK_START"

    :goto_0
    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_0
    const/4 p1, 0x2

    if-ne p4, p1, :cond_1

    const-string p1, "PLAYBACK_PAUSE"

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz p5, :cond_2

    const-string p1, "customData"

    invoke-virtual {v0, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_2
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v1, v2, p2}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-wide v1
.end method

.method public a(Lcom/google/android/gms/internal/dn;Lcom/google/android/gms/cast/MediaInfo;ZJLorg/json/JSONObject;)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    iget-object v3, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {v3, v1, v2, p1}, Lcom/google/android/gms/internal/do;->a(JLcom/google/android/gms/internal/dn;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/dl;->o(Z)V

    :try_start_0
    const-string p1, "requestId"

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "type"

    const-string v3, "LOAD"

    invoke-virtual {v0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "media"

    invoke-virtual {p2}, Lcom/google/android/gms/cast/MediaInfo;->aP()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "autoplay"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p1, "currentTime"

    invoke-static {p4, p5}, Lcom/google/android/gms/internal/dh;->h(J)D

    move-result-wide p2

    invoke-virtual {v0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    if-eqz p6, :cond_0

    const-string p1, "customData"

    invoke-virtual {v0, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v1, v2, p2}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-wide v1
.end method

.method public a(Lcom/google/android/gms/internal/dn;ZLorg/json/JSONObject;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    iget-object v3, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    invoke-virtual {v3, v1, v2, p1}, Lcom/google/android/gms/internal/do;->a(JLcom/google/android/gms/internal/dn;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/dl;->o(Z)V

    :try_start_0
    const-string p1, "requestId"

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "type"

    const-string v3, "SET_VOLUME"

    invoke-virtual {v0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "mediaSessionId"

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aQ()J

    move-result-wide v3

    invoke-virtual {v0, p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "muted"

    invoke-virtual {p1, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p2, "volume"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p3, :cond_0

    const-string p1, "customData"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v1, v2, p2}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-wide v1
.end method

.method public a(JI)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mk:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->ml:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mm:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mn:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mo:Lcom/google/android/gms/internal/do;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/do;->c(JI)Z

    return-void
.end method

.method public aQ()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaStatus;->aQ()J

    move-result-wide v0

    return-wide v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No current media session"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aT()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/dl;->bd()V

    return-void
.end method

.method public c(Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    :try_start_0
    const-string v3, "requestId"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "type"

    const-string v4, "PAUSE"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "mediaSessionId"

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aQ()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const-string v3, "customData"

    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v1, v2, v0}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public d(Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    :try_start_0
    const-string v3, "requestId"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "type"

    const-string v4, "STOP"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "mediaSessionId"

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aQ()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const-string v3, "customData"

    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v1, v2, v0}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public e(Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aS()J

    move-result-wide v1

    :try_start_0
    const-string v3, "requestId"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "type"

    const-string v4, "PLAY"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "mediaSessionId"

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->aQ()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const-string v3, "customData"

    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v1, v2, v0}, Lcom/google/android/gms/internal/dl;->a(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public getApproximateStreamPosition()J
    .locals 11

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->getMediaInfo()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    :cond_0
    iget-wide v3, p0, Lcom/google/android/gms/internal/dl;->mi:J

    cmp-long v5, v3, v1

    if-nez v5, :cond_1

    return-wide v1

    :cond_1
    iget-object v3, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    invoke-virtual {v3}, Lcom/google/android/gms/cast/MediaStatus;->getPlaybackRate()D

    move-result-wide v3

    iget-object v5, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    invoke-virtual {v5}, Lcom/google/android/gms/cast/MediaStatus;->getStreamPosition()J

    move-result-wide v5

    iget-object v7, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    invoke-virtual {v7}, Lcom/google/android/gms/cast/MediaStatus;->getPlayerState()I

    move-result v7

    const-wide/16 v8, 0x0

    cmpl-double v10, v3, v8

    if-eqz v10, :cond_6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/google/android/gms/internal/dl;->mi:J

    sub-long/2addr v7, v9

    cmp-long v9, v7, v1

    if-gez v9, :cond_3

    move-wide v7, v1

    :cond_3
    cmp-long v9, v7, v1

    if-nez v9, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaInfo;->getStreamDuration()J

    move-result-wide v9

    long-to-double v7, v7

    mul-double v7, v7, v3

    double-to-long v3, v7

    add-long/2addr v5, v3

    cmp-long v0, v5, v9

    if-lez v0, :cond_5

    return-wide v9

    :cond_5
    cmp-long v0, v5, v1

    if-gez v0, :cond_6

    return-wide v1

    :cond_6
    :goto_0
    return-wide v5
.end method

.method public getMediaInfo()Lcom/google/android/gms/cast/MediaInfo;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaStatus;->getMediaInfo()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    return-object v0
.end method

.method public getMediaStatus()Lcom/google/android/gms/cast/MediaStatus;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/dl;->mj:Lcom/google/android/gms/cast/MediaStatus;

    return-object v0
.end method

.method public getStreamDuration()J
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/gms/internal/dl;->getMediaInfo()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaInfo;->getStreamDuration()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected onMetadataUpdated()V
    .locals 0

    return-void
.end method

.method protected onStatusUpdated()V
    .locals 0

    return-void
.end method
