.class public Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrrrrrr/ccrcrr;,
        Lrrrrrr/crcrrr;,
        Lrrrrrr/rccrrr;,
        Lrrrrrr/rrcrrr;
    }
.end annotation


# static fields
.field private static final D:J = 0x64L

.field private static final E:I = 0x5

.field public static final HAPTIC_BYTES_AVAILABLE_TO_DOWNLOAD:I = 0x3

.field public static final HAPTIC_DOWNLOAD_ERROR:I = 0x8

.field public static final HAPTIC_DOWNLOAD_EXCEPTION_KEY:Ljava/lang/String; = "haptic_download_exception"

.field public static final HAPTIC_PAUSE_PLAYBACK:I = 0x5

.field public static final HAPTIC_PLAYBACK_FOR_TIME_CODE:I = 0x2

.field public static final HAPTIC_PLAYBACK_IS_READY:I = 0x6

.field public static final HAPTIC_QUIT_PLAYBACK:I = 0x9

.field public static final HAPTIC_SET_BUFFERING_POSITION:I = 0x1

.field public static final HAPTIC_STOP_PLAYBACK:I = 0x4

.field public static final PAUSE_AV_FOR_HAPTIC_BUFFERING:I = 0x7

.field private static final a:Ljava/lang/String; = "HapticPlaybackThread"

.field private static final b:I = -0x80000000

.field public static b0427042704270427ЧЧ:I = 0x1

.field public static b0427Ч0427Ч0427Ч:I = 0x0

.field public static bЧ042704270427ЧЧ:I = 0x56

.field public static bЧЧЧЧ0427Ч:I = 0x2

.field private static final c:Ljava/lang/String; = "playback_timecode"

.field private static final d:Ljava/lang/String; = "playback_uptime"


# instance fields
.field private A:Lcom/immersion/hapticmediasdk/utils/RuntimeInfo;

.field private B:Z

.field private C:Lcom/immersion/hapticmediasdk/utils/FileManager;

.field private final F:Ljava/lang/Runnable;

.field private final G:Ljava/lang/Runnable;

.field public volatile b044404440444фф0444:Z

.field public bф04440444фф0444:Landroid/content/Context;

.field public volatile bффф0444ф0444:Z

.field private e:I

.field private final f:Ljava/lang/String;

.field private g:Landroid/os/Handler;

.field private final h:Landroid/os/Handler;

.field private i:Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

.field private j:Landroid/os/Looper;

.field private k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

.field private l:Lcom/immersion/content/EndpointWarp;

.field private final m:Lcom/immersion/hapticmediasdk/utils/Profiler;

.field private n:Ljava/lang/Object;

.field private o:Ljava/lang/Object;

.field private p:I

.field private q:I

.field private r:I

.field private s:J

.field private t:I

.field private u:I

.field private v:I

.field private w:J

.field private x:Z

.field private y:Z

.field private z:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;ZLcom/immersion/hapticmediasdk/utils/RuntimeInfo;)V
    .locals 3

    const-string v0, "HapticPlaybackThread"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->e:I

    new-instance v1, Lcom/immersion/hapticmediasdk/utils/Profiler;

    invoke-direct {v1}, Lcom/immersion/hapticmediasdk/utils/Profiler;-><init>()V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->m:Lcom/immersion/hapticmediasdk/utils/Profiler;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->n:Ljava/lang/Object;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->o:Ljava/lang/Object;

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    :cond_0
    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->x:Z

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b044404440444фф0444:Z

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bффф0444ф0444:Z

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->B:Z

    new-instance v0, Lrrrrrr/rrcrrr;

    invoke-direct {v0, p0}, Lrrrrrr/rrcrrr;-><init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->F:Ljava/lang/Runnable;

    new-instance v0, Lrrrrrr/crcrrr;

    invoke-direct {v0, p0}, Lrrrrrr/crcrrr;-><init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->G:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->f:Ljava/lang/String;

    iput-object p3, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h:Landroid/os/Handler;

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bф04440444фф0444:Landroid/content/Context;

    iput-boolean p4, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->B:Z

    new-instance p2, Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-direct {p2, p1}, Lcom/immersion/hapticmediasdk/utils/FileManager;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->C:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iput-object p5, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->A:Lcom/immersion/hapticmediasdk/utils/RuntimeInfo;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->z:Ljava/util/ArrayList;

    return-void
.end method

.method private a()V
    .locals 2

    :goto_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->i:Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧ0427Ч0427Ч()I

    move-result v0

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x41

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    :cond_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->i:Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->terminate()V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->i:Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->interrupt()V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->yield()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(IJ)V
    .locals 5

    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    if-nez v0, :cond_3

    :try_start_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    if-nez v1, :cond_2

    invoke-interface {v0}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->getEncryptedHapticHeader()[B

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "HapticPlaybackThread"

    const-string p2, "corrupted hapt file or unsupported format"

    invoke-static {p1, p2}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v1, Lcom/immersion/content/EndpointWarp;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bф04440444фф0444:Landroid/content/Context;

    array-length v3, v0

    invoke-direct {v1, v2, v0, v3}, Lcom/immersion/content/EndpointWarp;-><init>(Landroid/content/Context;[BI)V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    :cond_2
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    invoke-virtual {v0}, Lcom/immersion/content/EndpointWarp;->start()V
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string p2, "HapticPlaybackThread"

    invoke-virtual {p1}, Ljava/lang/Error;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_3
    :goto_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bффф0444ф0444:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->v:I

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1
    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->t:I

    iget-wide v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->w:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-eqz p1, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->w:J

    :cond_4
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-wide p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->s:J

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private a(Landroid/os/Message;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->x:Z

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    sget p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v0, p1

    mul-int v0, v0, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v0, p1, :cond_0

    const/16 p1, 0x29

    sput p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result p1

    sput p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return-void
.end method

.method private b()V
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->i:Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->a()V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->i:Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

    :cond_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->j:Landroid/os/Looper;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->j:Landroid/os/Looper;

    :cond_1
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->close()V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    :cond_2
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/immersion/content/EndpointWarp;->stop()V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    invoke-virtual {v0}, Lcom/immersion/content/EndpointWarp;->dispose()V

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    :cond_3
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->C:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/utils/FileManager;->deleteHapticStorage()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static synthetic b04110411041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;IJ)V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x2d

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->a(IJ)V

    return-void
.end method

.method public static synthetic b0411041104110411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/content/EndpointWarp;
    .locals 2

    :try_start_0
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "divide by zero"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    :try_start_1
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    return-object p0
.end method

.method public static synthetic b041104110411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x24

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g()V

    return-void
.end method

.method public static synthetic b04110411Б04110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x4a

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->p:I

    return p1
.end method

.method public static synthetic b04110411Б0411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Z
    .locals 2

    iget-boolean p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return p0
.end method

.method public static synthetic b04110411ББ04110411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)I
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v1

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    return p0
.end method

.method public static synthetic b04110411БББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/utils/FileManager;
    .locals 1

    :try_start_0
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/16 v0, 0x5a

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->C:Lcom/immersion/hapticmediasdk/utils/FileManager;

    return-object p0
.end method

.method public static synthetic b0411Б041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x57

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->r:I

    return p1
.end method

.method public static synthetic b0411Б04110411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/util/ArrayList;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x5c

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->z:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static synthetic b0411Б0411Б04110411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/lang/Runnable;
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v1

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->G:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static synthetic b0411Б0411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x17

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->e:I

    return p1
.end method

.method public static synthetic b0411ББ04110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/lang/Runnable;
    .locals 2

    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->F:Ljava/lang/Runnable;

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧ0427Ч0427Ч()I

    move-result v0

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x12

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return-object p0
.end method

.method public static synthetic b0411ББ0411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V
    .locals 0

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->e()V

    :try_start_0
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Ljava/lang/NullPointerException;-><init>()V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    return-void
.end method

.method public static synthetic b0411БББ04110411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I
    .locals 2

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    add-int/2addr v0, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, p1

    mul-int v1, v1, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, p1, :cond_0

    const/16 p1, 0x37

    sput p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/4 p1, 0x1

    sput p1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    return v0
.end method

.method public static synthetic b0411ББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    return-object p1
.end method

.method public static b04270427Ч04270427Ч()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static b0427ЧЧЧ0427Ч()I
    .locals 1

    const/16 v0, 0x29

    return v0
.end method

.method public static synthetic bБ0411041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V
    .locals 1

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->d()V

    sget p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v0, p0

    mul-int p0, p0, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr p0, v0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return-void
.end method

.method public static synthetic bБ041104110411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/utils/RuntimeInfo;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x40

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->A:Lcom/immersion/hapticmediasdk/utils/RuntimeInfo;

    return-object p0
.end method

.method public static synthetic bБ04110411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->f()V

    return-void
.end method

.method public static synthetic bБ0411Б04110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Landroid/os/Handler;
    .locals 2

    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x3e

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return-object p0
.end method

.method public static synthetic bБ0411Б0411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V
    .locals 0

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h()V

    :try_start_0
    new-instance p0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {p0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    return-void
.end method

.method public static synthetic bБ0411ББ04110411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I
    .locals 1

    :try_start_0
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    :try_start_1
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->t:I

    return p1
.end method

.method public static synthetic bБ0411БББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->f:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic bББ041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b04270427Ч04270427Ч()I

    move-result v0

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x8

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->q:I

    return p1
.end method

.method public static synthetic bББ04110411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->o:Ljava/lang/Object;

    return-object p0
.end method

.method public static synthetic bББ0411Б04110411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;J)J
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x5a

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iput-wide p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->w:J

    return-wide p1
.end method

.method public static synthetic bББ0411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)I
    .locals 0

    iget p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->e:I

    return p0
.end method

.method public static synthetic bБББ0411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;Landroid/os/Message;)V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ0427Ч04270427Ч()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x38

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x5c

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->a(Landroid/os/Message;)V

    return-void
.end method

.method public static synthetic bББББ04110411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/lang/Object;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x12

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->n:Ljava/lang/Object;

    return-object p0
.end method

.method public static synthetic bБББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x13

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget-object p0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    return-object p0
.end method

.method public static bЧ0427Ч04270427Ч()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bЧЧ0427Ч0427Ч()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private c()V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private d()V
    .locals 6

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x4a

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x15

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->x:Z

    if-nez v0, :cond_3

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->r:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->r:I

    const/4 v1, 0x5

    const-wide/16 v2, 0x64

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h:Landroid/os/Handler;

    iget v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->p:I

    const/4 v4, 0x0

    const/4 v5, 0x7

    invoke-virtual {v0, v5, v1, v4}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->F:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->p:I

    invoke-interface {v0, v1}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->bufferAtPlaybackPosition(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->q:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_3

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h:Landroid/os/Handler;

    const/4 v2, 0x6

    iget v3, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->p:I

    invoke-virtual {v1, v2, v3, v0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :cond_2
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->F:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method

.method private e()V
    .locals 4

    const-string v0, "quit() : "

    const/4 v1, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    :try_start_2
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    :try_start_3
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    const/16 v0, 0x26

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    :goto_0
    iput-boolean v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b044404440444фф0444:Z

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->c()V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception v2

    :try_start_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "HapticPlaybackThread"

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    :goto_1
    return-void

    :goto_2
    iput-boolean v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b044404440444фф0444:Z

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->c()V

    throw v0
.end method

.method private f()V
    .locals 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->l:Lcom/immersion/content/EndpointWarp;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/immersion/content/EndpointWarp;->stop()V

    :cond_0
    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->F:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->removePlaybackCallbacks()V

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->t:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->w:J

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->v:I

    iput-wide v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->s:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bффф0444ф0444:Z

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private g()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    invoke-virtual {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->removePlaybackCallbacks()V

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ0427Ч04270427Ч()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return-void
.end method

.method private h()V
    .locals 17

    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    if-eqz v0, :cond_1

    iget-object v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->n:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget v0, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    iget v3, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->t:I

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v2, 0x0

    :try_start_1
    iget-object v4, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    invoke-interface {v4, v0}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->getBufferForPlaybackPosition(I)[B

    move-result-object v6

    iget-object v4, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    int-to-long v7, v0

    invoke-interface {v4, v7, v8}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->getHapticBlockIndex(J)I

    move-result v4

    iget-object v5, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->k:Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    invoke-interface {v5, v7, v8}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->getBlockOffset(J)J

    move-result-wide v9
    :try_end_1
    .catch Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v6, :cond_0

    iget-wide v11, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->s:J

    iget v0, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->v:I

    int-to-long v13, v0

    new-instance v0, Lrrrrrr/ccrcrr;

    int-to-long v2, v3

    move-wide v15, v7

    move v7, v4

    move-wide v4, v2

    move-wide v2, v15

    move-wide v8, v9

    invoke-direct/range {v0 .. v9}, Lrrrrrr/ccrcrr;-><init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;JJ[BIJ)V

    iget-object v3, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->o:Ljava/lang/Object;

    monitor-enter v3

    :try_start_2
    iget-object v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->z:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    iget v3, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->e:I

    int-to-long v3, v3

    add-long/2addr v13, v11

    add-long/2addr v3, v13

    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    iget v0, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->v:I

    iget v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->e:I

    add-int/2addr v0, v2

    iput v0, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->v:I

    iget-object v0, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->m:Lcom/immersion/hapticmediasdk/utils/Profiler;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/utils/Profiler;->startTimingII()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :cond_0
    iget-object v3, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->n:Ljava/lang/Object;

    monitor-enter v3

    :try_start_4
    iput v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    iput v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->t:I

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    iput v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->v:I

    const-wide/16 v3, 0x0

    iput-wide v3, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->s:J

    iput-boolean v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    return-void

    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :catch_0
    iput-boolean v2, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->y:Z

    iget-object v3, v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->h:Landroid/os/Handler;

    const/4 v4, 0x7

    invoke-virtual {v3, v4, v0, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :catchall_2
    move-exception v0

    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getHandler()Landroid/os/Handler;
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v2, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v1, 0x3a

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return-object v0
.end method

.method public isStarted()Z
    .locals 3

    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b044404440444фф0444:Z

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/16 v1, 0x45

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return v0
.end method

.method public isStopped()Z
    .locals 3

    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bффф0444ф0444:Z

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ0427Ч04270427Ч()I

    move-result v2

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return v0
.end method

.method public pauseHapticPlayback()V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b04270427Ч04270427Ч()I

    move-result v0

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧ0427Ч0427Ч()I

    move-result v0

    if-eq v1, v0, :cond_0

    const/16 v0, 0x62

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x44

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public playHapticForPlaybackPosition(IJ)V
    .locals 3

    invoke-virtual {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->removePlaybackCallbacks()V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "playback_timecode"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "playback_uptime"

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    :try_start_0
    new-instance p2, Ljava/lang/NullPointerException;

    invoke-direct {p2}, Ljava/lang/NullPointerException;-><init>()V

    throw p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/16 p2, 0x4b

    sput p2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    :try_start_1
    new-instance p2, Ljava/lang/ArithmeticException;

    const-string p3, "divide by zero"

    invoke-direct {p2, p3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result p2

    sput p2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    :try_start_2
    new-instance p2, Ljava/lang/NullPointerException;

    invoke-direct {p2}, Ljava/lang/NullPointerException;-><init>()V

    throw p2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/16 p2, 0x26

    sput p2, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-virtual {p1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public prepareHapticPlayback(II)V
    .locals 2

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public quitHapticPlayback()V
    .locals 2

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ0427Ч04270427Ч()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x10

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b044404440444фф0444:Z

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->c()V

    :cond_1
    return-void
.end method

.method public removePlaybackCallbacks()V
    .locals 4

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->z:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lrrrrrr/ccrcrr;

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->z:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public run()V
    .locals 5

    const/16 v0, -0x13

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    invoke-static {}, Landroid/os/Looper;->prepare()V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->j:Landroid/os/Looper;

    new-instance v0, Lrrrrrr/rccrrr;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lrrrrrr/rccrrr;-><init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;Lrrrrrr/rrcrrr;)V

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    :try_start_0
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427ЧЧЧ0427Ч()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    new-instance v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->f:Ljava/lang/String;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    iget-boolean v3, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->B:Z

    iget-object v4, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->C:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;-><init>(Ljava/lang/String;Landroid/os/Handler;ZLcom/immersion/hapticmediasdk/utils/FileManager;)V

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->i:Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->start()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b044404440444фф0444:Z

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->c()V

    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method

.method public stopHapticPlayback()V
    .locals 2

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427042704270427ЧЧ:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧЧЧЧ0427Ч:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bЧ042704270427ЧЧ:I

    const/16 v0, 0x18

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0427Ч0427Ч0427Ч:I

    :cond_0
    return-void
.end method

.method public syncUpdate(IJ)V
    .locals 5

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    int-to-long v3, p1

    sub-long p2, v1, p2

    add-long/2addr v3, p2

    long-to-int p1, v3

    iget p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    iget-wide v3, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->w:J

    sub-long/2addr v1, v3

    long-to-int p3, v1

    add-int/2addr p3, p2

    sub-int p2, p1, p3

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p3

    const/16 v1, 0x32

    if-ge v1, p3, :cond_0

    iget p3, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    add-int/2addr p2, p3

    iput p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->u:I

    iput p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->t:I

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->g:Landroid/os/Handler;

    const/4 p3, 0x1

    const/high16 v1, -0x80000000

    invoke-virtual {p2, p3, p1, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
