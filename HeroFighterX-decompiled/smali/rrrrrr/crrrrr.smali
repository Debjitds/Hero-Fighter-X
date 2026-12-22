.class public Lrrrrrr/crrrrr;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/controllers/MediaController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "crrrrr"
.end annotation


# static fields
.field public static b04210421СС04210421:I = 0x0

.field public static b0421С0421С04210421:I = 0x2

.field public static bС0421СС04210421:I = 0x1

.field public static bСС0421С04210421:I = 0x1


# instance fields
.field public final synthetic b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;


# direct methods
.method public constructor <init>(Lcom/immersion/hapticmediasdk/controllers/MediaController;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method public static bС04210421С04210421()I
    .locals 1

    const/16 v0, 0x23

    return v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->b043Bл043Bллл(Lcom/immersion/hapticmediasdk/controllers/MediaController;Landroid/os/Message;)V

    return-void

    :cond_1
    iget-object v0, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->bлл043Bллл(Lcom/immersion/hapticmediasdk/controllers/MediaController;I)V

    return-void

    :cond_2
    iget-object v0, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->bБ04110411041104110411(Lcom/immersion/hapticmediasdk/controllers/MediaController;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->b043Bллллл(Lcom/immersion/hapticmediasdk/controllers/MediaController;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget p1, p1, Landroid/os/Message;->arg2:I

    if-ne v0, p1, :cond_5

    iget-object p1, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->bл043Bлллл(Lcom/immersion/hapticmediasdk/controllers/MediaController;)Lcom/immersion/hapticmediasdk/MediaTaskManager;

    move-result-object p1

    sget v0, Lrrrrrr/crrrrr;->bС0421СС04210421:I

    sget v1, Lrrrrrr/crrrrr;->bСС0421С04210421:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lrrrrrr/crrrrr;->b0421С0421С04210421:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_3

    const/16 v0, 0x37

    sput v0, Lrrrrrr/crrrrr;->bС0421СС04210421:I

    invoke-static {}, Lrrrrrr/crrrrr;->bС04210421С04210421()I

    move-result v0

    sput v0, Lrrrrrr/crrrrr;->b04210421СС04210421:I

    :cond_3
    invoke-virtual {p1}, Lcom/immersion/hapticmediasdk/MediaTaskManager;->getSDKStatus()Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    move-result-object p1

    sget-object v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->PAUSED_DUE_TO_BUFFERING:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    if-ne p1, v0, :cond_4

    iget-object p1, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->bл043Bлллл(Lcom/immersion/hapticmediasdk/controllers/MediaController;)Lcom/immersion/hapticmediasdk/MediaTaskManager;

    move-result-object p1

    sget-object v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->PLAYING:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    invoke-virtual {p1, v0}, Lcom/immersion/hapticmediasdk/MediaTaskManager;->transitToState(Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;)I

    return-void

    :cond_4
    iget-object p1, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->bБ04110411041104110411(Lcom/immersion/hapticmediasdk/controllers/MediaController;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->b043B043Bлллл(Lcom/immersion/hapticmediasdk/controllers/MediaController;IJ)V

    iget-object p1, p0, Lrrrrrr/crrrrr;->b0417З0417З0417З:Lcom/immersion/hapticmediasdk/controllers/MediaController;

    invoke-virtual {p1}, Lcom/immersion/hapticmediasdk/controllers/MediaController;->playbackStarted()V

    :cond_5
    :goto_0
    return-void
.end method
