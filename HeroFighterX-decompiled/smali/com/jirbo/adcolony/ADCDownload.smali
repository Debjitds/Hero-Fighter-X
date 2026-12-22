.class Lcom/jirbo/adcolony/ADCDownload;
.super Lcom/jirbo/adcolony/j;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/ADCDownload$Listener;
    }
.end annotation


# instance fields
.field a:Lcom/jirbo/adcolony/d;

.field b:Lcom/jirbo/adcolony/ADCDownload$Listener;

.field c:Ljava/lang/String;

.field d:Ljava/io/File;

.field e:Ljava/lang/Object;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;

.field h:Z

.field i:Z

.field j:Z

.field k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field l:Ljavax/net/ssl/SSLContext;

.field m:I

.field n:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/d;Ljava/lang/String;Lcom/jirbo/adcolony/ADCDownload$Listener;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/jirbo/adcolony/ADCDownload;-><init>(Lcom/jirbo/adcolony/d;Ljava/lang/String;Lcom/jirbo/adcolony/ADCDownload$Listener;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/jirbo/adcolony/d;Ljava/lang/String;Lcom/jirbo/adcolony/ADCDownload$Listener;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/jirbo/adcolony/j;-><init>(Lcom/jirbo/adcolony/d;Z)V

    iput-object p2, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    iput-object p3, p0, Lcom/jirbo/adcolony/ADCDownload;->b:Lcom/jirbo/adcolony/ADCDownload$Listener;

    if-eqz p4, :cond_0

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCDownload;->d:Ljava/io/File;

    :cond_0
    return-void
.end method


# virtual methods
.method a(Ljava/lang/Object;)Lcom/jirbo/adcolony/ADCDownload;
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCDownload;->e:Ljava/lang/Object;

    return-object p0
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)Lcom/jirbo/adcolony/ADCDownload;
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCDownload;->f:Ljava/lang/String;

    iput-object p2, p0, Lcom/jirbo/adcolony/ADCDownload;->g:Ljava/lang/String;

    return-object p0
.end method

.method a()V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCDownload;->b:Lcom/jirbo/adcolony/ADCDownload$Listener;

    invoke-interface {v0, p0}, Lcom/jirbo/adcolony/ADCDownload$Listener;->on_download_finished(Lcom/jirbo/adcolony/ADCDownload;)V

    return-void
.end method

.method public b()V
    .locals 0

    invoke-static {p0}, Lcom/jirbo/adcolony/aa;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public run()V
    .locals 14

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x3

    const/4 v3, 0x0

    if-gt v1, v2, :cond_1d

    :try_start_0
    new-instance v4, Ljava/net/URL;

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->f:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    const-string v6, "https://"

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/16 v9, 0x400

    if-eqz v5, :cond_b

    :try_start_1
    sget-object v5, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v10, "Performing POST"

    invoke-virtual {v5, v10}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Ljava/net/URL;

    iget-object v6, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljavax/net/ssl/HttpsURLConnection;

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    :cond_0
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    const-string v6, "POST"

    if-eqz v5, :cond_1

    :try_start_2
    invoke-virtual {v7, v6}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    :goto_1
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-eqz v5, :cond_2

    invoke-virtual {v7, v0}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    goto :goto_2

    :cond_2
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    :goto_2
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-eqz v5, :cond_3

    new-instance v5, Ljava/io/PrintStream;

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    goto :goto_3

    :cond_3
    new-instance v5, Ljava/io/PrintStream;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    :goto_3
    iget-object v6, p0, Lcom/jirbo/adcolony/ADCDownload;->g:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v5, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "Post data: "

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v5

    iget-object v6, p0, Lcom/jirbo/adcolony/ADCDownload;->g:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-eqz v5, :cond_4

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->connect()V

    goto :goto_4

    :cond_4
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->connect()V

    :goto_4
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    const/16 v6, 0xc8

    if-eqz v5, :cond_5

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v5

    if-eq v5, v6, :cond_6

    :cond_5
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-nez v5, :cond_1b

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    if-ne v5, v6, :cond_1b

    :cond_6
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-eqz v5, :cond_7

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    goto :goto_5

    :cond_7
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v10, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-eqz v10, :cond_8

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v4

    goto :goto_6

    :cond_8
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v4

    :goto_6
    iput-object v4, p0, Lcom/jirbo/adcolony/ADCDownload;->k:Ljava/util/Map;

    new-array v4, v9, [B

    :cond_9
    invoke-virtual {v5, v4, v3, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    if-eq v7, v8, :cond_a

    const/4 v10, -0x1

    :goto_7
    add-int/2addr v10, v0

    if-ge v10, v7, :cond_9

    aget-byte v11, v4, v10

    int-to-char v11, v11

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_a
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    iput v4, p0, Lcom/jirbo/adcolony/ADCDownload;->m:I

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    :goto_8
    invoke-static {p0}, Lcom/jirbo/adcolony/a;->a(Lcom/jirbo/adcolony/j;)V

    goto/16 :goto_12

    :cond_b
    const/16 v5, 0x7530

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->h:Z

    if-eqz v5, :cond_c

    invoke-virtual {v4, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    :cond_c
    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->d:Ljava/io/File;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    const-string v10, "Downloaded "

    if-eqz v5, :cond_12

    :try_start_3
    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->a:Lcom/jirbo/adcolony/d;

    if-eqz v5, :cond_d

    iget-object v5, v5, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    if-eqz v5, :cond_d

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->a:Lcom/jirbo/adcolony/d;

    iget-object v5, v5, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    invoke-virtual {v5}, Lcom/jirbo/adcolony/ADCStorage;->b()V

    :cond_d
    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->d:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v4

    iput v3, p0, Lcom/jirbo/adcolony/ADCDownload;->m:I

    new-array v11, v9, [B

    invoke-virtual {v7, v11, v3, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v12

    :cond_e
    if-eq v12, v8, :cond_11

    if-lez v4, :cond_10

    if-le v12, v4, :cond_f

    move v12, v4

    :cond_f
    sub-int/2addr v4, v12

    :cond_10
    iget v13, p0, Lcom/jirbo/adcolony/ADCDownload;->m:I

    add-int/2addr v13, v12

    iput v13, p0, Lcom/jirbo/adcolony/ADCDownload;->m:I

    invoke-virtual {v6, v11, v3, v12}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v7, v11, v3, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v12

    if-nez v4, :cond_e

    :cond_11
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    sget-object v4, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    invoke-virtual {v4, v10}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    iget-object v6, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v4, v6}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    const-string v6, " to "

    invoke-virtual {v4, v6}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    :goto_9
    invoke-virtual {v4, v5}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    goto/16 :goto_10

    :cond_12
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->h:Z

    if-eqz v5, :cond_15

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    new-instance v5, Ljava/net/URL;

    iget-object v7, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-direct {v5, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljavax/net/ssl/HttpsURLConnection;

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    :cond_13
    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-eqz v5, :cond_14

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v5

    goto :goto_a

    :cond_14
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    :goto_a
    if-lez v5, :cond_15

    sget-object v4, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "Got HTTP response "

    invoke-virtual {v4, v6}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/jirbo/adcolony/l;->a(I)Lcom/jirbo/adcolony/l;

    move-result-object v4

    const-string v5, " - counting as completed submission for 3rd party tracking."

    invoke-virtual {v4, v5}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v4, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    invoke-virtual {v4, v10}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const-string v4, ""

    iput-object v4, p0, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    iput v3, p0, Lcom/jirbo/adcolony/ADCDownload;->m:I

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    goto/16 :goto_8

    :cond_15
    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_16

    new-instance v5, Ljava/net/URL;

    iget-object v6, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljavax/net/ssl/HttpsURLConnection;

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    sget-object v5, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "ADCDownload - use ssl!"

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    goto :goto_b

    :cond_16
    iput-boolean v3, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    :goto_b
    sget-object v5, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "ADCDownload - before pause"

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    const-wide/16 v5, 0xbb8

    :try_start_4
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    :catch_0
    :try_start_5
    sget-object v5, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "ADCDownload - getInputStream"

    invoke-virtual {v5, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-boolean v5, p0, Lcom/jirbo/adcolony/ADCDownload;->j:Z

    if-eqz v5, :cond_17

    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    goto :goto_c

    :cond_17
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    :goto_c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    new-array v6, v9, [B

    invoke-virtual {v4, v6, v3, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v7
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    :goto_d
    const-string v11, "Out of memory, disabling AdColony"

    if-eq v7, v8, :cond_19

    const/4 v12, -0x1

    :goto_e
    add-int/2addr v12, v0

    if-ge v12, v7, :cond_18

    :try_start_6
    aget-byte v13, v6, v12

    int-to-char v13, v13

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e

    :cond_18
    invoke-virtual {v4, v6, v3, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v7
    :try_end_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_d

    :catch_1
    :try_start_7
    sget-object v4, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    invoke-virtual {v4, v11}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :goto_f
    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->disable()V

    goto/16 :goto_12

    :cond_19
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    :try_start_8
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;
    :try_end_8
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    :try_start_9
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    iput v4, p0, Lcom/jirbo/adcolony/ADCDownload;->m:I

    iget-object v4, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    const-string v5, "androidads21"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/jirbo/adcolony/a;->ab:J

    :cond_1a
    sget-object v4, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    invoke-virtual {v4, v10}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    iget-object v5, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    goto/16 :goto_9

    :goto_10
    iput-boolean v0, p0, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    goto/16 :goto_8

    :catch_2
    sget-object v4, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    invoke-virtual {v4, v11}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3

    goto :goto_f

    :catch_3
    move-exception v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Download of "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " failed:\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/jirbo/adcolony/a;->c(Ljava/lang/String;)V

    :cond_1b
    if-ne v1, v2, :cond_1c

    goto :goto_11

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    mul-int/lit16 v2, v1, 0x2710

    int-to-long v2, v2

    :try_start_a
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    sget-object v2, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v3, "Trying again ("

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/l;->a(I)Lcom/jirbo/adcolony/l;

    move-result-object v2

    const-string v3, "/3)"

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    goto/16 :goto_0

    :cond_1d
    :goto_11
    iput-boolean v3, p0, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    invoke-static {p0}, Lcom/jirbo/adcolony/a;->a(Lcom/jirbo/adcolony/j;)V

    :goto_12
    return-void
.end method
