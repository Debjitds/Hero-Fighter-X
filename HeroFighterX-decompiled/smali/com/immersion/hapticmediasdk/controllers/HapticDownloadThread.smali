.class public Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;
.super Ljava/lang/Thread;


# static fields
.field private static final a:Ljava/lang/String; = "HapticDownloadThread"

.field private static final b:I = 0x1000

.field public static b04150415Е041504150415:I = 0x1

.field public static b0415ЕЕ041504150415:I = 0x27

.field public static bЕ0415Е041504150415:I = 0x0

.field public static bЕЕ0415041504150415:I = 0x2


# instance fields
.field private c:Ljava/lang/String;

.field private d:Landroid/os/Handler;

.field private e:Z

.field private f:Ljava/lang/Thread;

.field private g:Lcom/immersion/hapticmediasdk/utils/FileManager;

.field private volatile h:Z

.field private volatile i:Z

.field private volatile j:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/os/Handler;ZLcom/immersion/hapticmediasdk/utils/FileManager;)V
    .locals 1

    const-string v0, "HapticDownloadThread"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->i:Z

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->c:Ljava/lang/String;

    iput-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    iput-boolean p3, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->e:Z

    iput-object p4, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    sget p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    sget p3, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b04150415Е041504150415:I

    add-int/2addr p3, p2

    mul-int p3, p3, p2

    sget p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕЕ0415041504150415:I

    rem-int/2addr p3, p2

    sget p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    if-eq p3, p2, :cond_0

    const/16 p2, 0x46

    sput p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415Е0415041504150415()I

    move-result p2

    sput p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    :cond_0
    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    return-void
.end method

.method public static b0415Е0415041504150415()I
    .locals 1

    const/16 v0, 0x13

    return v0
.end method

.method public static b0427ЧЧЧЧЧ()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bЕ04150415041504150415()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public isFirstPacketReady()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->i:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 5

    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->getHttpClient()Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;

    move-result-object v0

    :try_start_0
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->c:Ljava/lang/String;

    const v3, 0xea60

    invoke-virtual {v0, v2, v1, v3}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->executeGet(Ljava/lang/String;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_0

    const-string v1, "Content-Length"

    invoke-interface {v0, v1}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->writeToFile(Ljava/io/InputStream;I)Z

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "HTTP STATUS CODE: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x190

    if-eq v1, v2, :cond_6

    const/16 v2, 0x1f4

    if-eq v1, v2, :cond_5

    const/16 v2, 0x193

    if-eq v1, v2, :cond_4

    const/16 v2, 0x194

    if-eq v1, v2, :cond_3

    const/16 v2, 0x1f6

    if-eq v1, v2, :cond_2

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v2, " Service Unavailable"

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const-string v2, " Bad Gateway"

    goto :goto_0

    :cond_3
    const-string v2, " Not Found"

    goto :goto_0

    :cond_4
    const-string v2, " Forbidden"

    goto :goto_0

    :cond_5
    const-string v2, " Internal Server Error"

    goto :goto_0

    :cond_6
    const-string v2, " Bad Request"

    goto :goto_0

    :goto_1
    new-instance v2, Lcom/immersion/hapticmediasdk/models/HttpUnsuccessfulException;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v1, v0}, Lcom/immersion/hapticmediasdk/models/HttpUnsuccessfulException;-><init>(ILjava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "haptic_download_exception"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_8

    iget-boolean v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    sget v3, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    sget v4, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b04150415Е041504150415:I

    add-int/2addr v4, v3

    mul-int v4, v4, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕЕ0415041504150415:I

    rem-int/2addr v4, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    if-eq v4, v3, :cond_7

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415Е0415041504150415()I

    move-result v3

    sput v3, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415Е0415041504150415()I

    move-result v3

    sput v3, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    :cond_7
    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_8
    const-string v1, "HapticDownloadThread"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_3

    :cond_9
    :try_start_1
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->c:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2

    move-object v1, v0

    goto :goto_2

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_2
    if-eqz v1, :cond_a

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->writeToFile(Ljava/io/InputStream;I)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_a
    :goto_3
    return-void
.end method

.method public terminate()V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b04150415Е041504150415:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕЕ0415041504150415:I

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ04150415041504150415()I

    move-result v0

    if-eq v1, v0, :cond_0

    const/16 v0, 0x35

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415Е0415041504150415()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    return-void
.end method

.method public writeToFile(Ljava/io/InputStream;I)Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    new-array v1, v0, [B

    const-string v2, "haptic_download_exception"

    const/16 v3, 0x8

    const-string v4, "HapticDownloadThread"

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v7, "downloaded an empty file"

    const/4 v8, 0x0

    if-eqz p1, :cond_11

    if-lez p2, :cond_11

    :try_start_0
    new-instance v9, Ljava/io/BufferedInputStream;

    invoke-direct {v9, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-boolean p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->e:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iget-object v10, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->c:Ljava/lang/String;

    invoke-virtual {p1, v10}, Lcom/immersion/hapticmediasdk/utils/FileManager;->makeOutputStreamForStreaming(Ljava/lang/String;)Ljava/io/BufferedOutputStream;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iget-object v10, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->c:Ljava/lang/String;

    invoke-virtual {p1, v10}, Lcom/immersion/hapticmediasdk/utils/FileManager;->makeOutputStream(Ljava/lang/String;)Ljava/io/BufferedOutputStream;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    move-object v8, p1

    if-nez v8, :cond_3

    iget-boolean p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, v7}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    invoke-virtual {p2}, Ljava/lang/Thread;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-boolean p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    invoke-static {v4, v7}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v9}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v8}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iput-boolean v6, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->i:Z

    return v5

    :cond_3
    :try_start_2
    iget-boolean p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->e:Z

    const/4 v10, 0x3

    if-nez p1, :cond_7

    iput-boolean v6, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    iget-boolean p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, v7}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    invoke-virtual {p2}, Ljava/lang/Thread;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_4

    iget-boolean p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    if-nez p2, :cond_4

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_4
    invoke-static {v4, v7}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v9}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v8}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iput-boolean v6, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->i:Z

    return v6

    :cond_6
    :try_start_3
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p1, v10, p2, v5}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_2

    :cond_7
    const/4 p1, 0x0

    :cond_8
    :goto_1
    invoke-virtual {p0}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->isInterrupted()Z

    move-result p2

    if-nez p2, :cond_a

    iget-boolean p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    if-nez p2, :cond_a

    invoke-virtual {v9, v1, v5, v0}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result p2

    if-ltz p2, :cond_a

    invoke-virtual {v8, v1, v5, p2}, Ljava/io/BufferedOutputStream;->write([BII)V

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    invoke-virtual {p2}, Ljava/lang/Thread;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_8

    iget-boolean p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    if-nez p2, :cond_9

    iput-boolean v6, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    :cond_9
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->flush()V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p2, v10, p1, v5}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p2

    iget-object v11, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {v11, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    :cond_a
    :goto_2
    const-string p1, "file download completed"

    invoke-static {v4, p1}, Lcom/immersion/hapticmediasdk/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    iget-boolean p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b04150415Е041504150415:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕЕ0415041504150415:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    if-eq v1, v0, :cond_b

    const/4 v0, 0x2

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    const/16 v0, 0x36

    sput v0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    :cond_b
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, v7}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    invoke-virtual {p2}, Ljava/lang/Thread;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_c

    iget-boolean p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    if-nez p2, :cond_c

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_c
    invoke-static {v4, v7}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v9}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    sget p1, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0427ЧЧЧЧЧ()I

    move-result p2

    add-int/2addr p1, p2

    sget p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    mul-int p1, p1, p2

    sget p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕЕ0415041504150415:I

    rem-int/2addr p1, p2

    sget p2, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    if-eq p1, p2, :cond_e

    const/16 p1, 0x2f

    sput p1, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->b0415ЕЕ041504150415:I

    const/16 p1, 0x56

    sput p1, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->bЕ0415Е041504150415:I

    :cond_e
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v8}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iput-boolean v6, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->i:Z

    return v6

    :catchall_0
    move-exception p1

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v9, v8

    :goto_3
    iget-boolean p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    if-nez p2, :cond_10

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p2, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Ljava/io/FileNotFoundException;

    invoke-direct {v1, v7}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p2, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {v0, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_f
    invoke-static {v4, v7}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p2, v9}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p2, v8}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iput-boolean v6, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->i:Z

    throw p1

    :cond_11
    iget-boolean p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->h:Z

    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, v7}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->f:Ljava/lang/Thread;

    invoke-virtual {p2}, Ljava/lang/Thread;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_12

    iget-boolean p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->j:Z

    if-nez p2, :cond_12

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->d:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_12
    invoke-static {v4, v7}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v8}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->g:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {p1, v8}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iput-boolean v6, p0, Lcom/immersion/hapticmediasdk/controllers/HapticDownloadThread;->i:Z

    return v5
.end method
