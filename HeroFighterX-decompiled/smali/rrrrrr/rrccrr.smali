.class public Lrrrrrr/rrccrr;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "rrccrr"
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "ValidateURL"

.field public static b044A044Aъ044A044A044A:I = 0x2

.field public static b044Aъъ044A044A044A:I = 0x18

.field public static bъ044Aъ044A044A044A:I = 0x1


# instance fields
.field private b:Ljava/net/URL;

.field public final synthetic b0425Х0425ХХ0425:Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;


# direct methods
.method public constructor <init>(Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    iput-object p1, p0, Lrrrrrr/rrccrr;->b0425Х0425ХХ0425:Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;

    :try_start_0
    new-instance p1, Ljava/lang/NegativeArraySizeException;

    invoke-direct {p1}, Ljava/lang/NegativeArraySizeException;-><init>()V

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

    :catch_1
    :try_start_2
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lrrrrrr/rrccrr;->b:Ljava/net/URL;

    return-void
.end method

.method private a(I)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lrrrrrr/rrccrr;->b0425Х0425ХХ0425:Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;->bллл043B043Bл(Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;I)I

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public static bъъ044A044A044A044A()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method


# virtual methods
.method public run()V
    .locals 5

    const/16 v0, 0x1f4

    :try_start_0
    iget-object v1, p0, Lrrrrrr/rrccrr;->b:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x2710

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v3, Lrrrrrr/rrccrr;->b044Aъъ044A044A044A:I

    sget v4, Lrrrrrr/rrccrr;->bъ044Aъ044A044A044A:I

    add-int/2addr v4, v3

    mul-int v3, v3, v4

    sget v4, Lrrrrrr/rrccrr;->b044A044Aъ044A044A044A:I

    rem-int/2addr v3, v4

    if-eqz v3, :cond_0

    sput v2, Lrrrrrr/rrccrr;->b044Aъъ044A044A044A:I

    invoke-static {}, Lrrrrrr/rrccrr;->bъъ044A044A044A044A()I

    move-result v2

    sput v2, Lrrrrrr/rrccrr;->bъ044Aъ044A044A044A:I

    :cond_0
    :try_start_1
    const-string v2, "HEAD"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-direct {p0, v0}, Lrrrrrr/rrccrr;->a(I)V

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "ValidateURL"

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-direct {p0, v0}, Lrrrrrr/rrccrr;->a(I)V

    return-void

    :goto_0
    invoke-direct {p0, v0}, Lrrrrrr/rrccrr;->a(I)V

    throw v1
.end method
