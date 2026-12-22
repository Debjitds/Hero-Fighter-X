.class public Lrrrrrr/rccrrr;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "rccrrr"
.end annotation


# static fields
.field public static b04270427Ч042704270427:I = 0x10

.field public static b0427Ч0427042704270427:I = 0x1

.field public static bЧЧ0427042704270427:I


# instance fields
.field public final synthetic b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;


# direct methods
.method private constructor <init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V
    .locals 2

    :try_start_0
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "divide by zero"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    iput-object p1, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;Lrrrrrr/rrcrrr;)V
    .locals 0

    invoke-direct {p0, p1}, Lrrrrrr/rccrrr;-><init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    return-void
.end method

.method public static b0446ццццц()I
    .locals 1

    const/16 v0, 0x55

    return v0
.end method

.method public static bЧ04270427042704270427()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    const/16 p1, 0x9

    if-eq v0, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0411ББ0411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    return-void

    :cond_1
    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБББ0411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;Landroid/os/Message;)V

    return-void

    :cond_2
    iget-object p1, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b041104110411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    return-void

    :cond_3
    iget-object p1, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБ04110411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    :try_start_0
    new-instance p1, Ljava/lang/ArithmeticException;

    const-string v0, "divide by zero"

    invoke-direct {p1, v0}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_4
    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБ0411БББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v2}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b04110411БББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/utils/FileManager;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->getHapticFileReaderInstance(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0411ББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    :cond_5
    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bББ0411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)I

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    move-result-object v1

    invoke-interface {v1}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->getBlockSizeMS()I

    move-result v1

    invoke-static {v0, v1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0411Б0411ББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I

    :cond_6
    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБББББ0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;

    move-result-object v0

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;->setBytesAvailable(I)V

    :catch_1
    :cond_7
    :goto_0
    return-void

    :cond_8
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    const-string v1, "playback_timecode"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "playback_uptime"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b04110411041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;IJ)V

    return-void

    :cond_9
    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБ0411Б04110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {v1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0411ББ04110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b04110411Б04110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I

    iget-object v0, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bББ041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I

    iget-object p1, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->b0411Б041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;I)I

    iget-object p1, p0, Lrrrrrr/rccrrr;->b04440444фф04440444:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБ0411041104110411Б(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    return-void
.end method
