.class Lcom/jirbo/adcolony/x;
.super Ljava/io/InputStream;


# instance fields
.field a:Ljava/io/InputStream;

.field b:[B

.field c:I

.field d:I

.field e:I

.field f:I

.field g:I

.field h:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/16 v0, 0x400

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/jirbo/adcolony/x;->b:[B

    sget v0, Lcom/jirbo/adcolony/a;->n:I

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    iput v0, p0, Lcom/jirbo/adcolony/x;->h:I

    iput v0, p0, Lcom/jirbo/adcolony/x;->g:I

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v1, v0

    iput v1, p0, Lcom/jirbo/adcolony/x;->c:I

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/x;->a:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method a()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/x;->e:I

    :goto_0
    iget v1, p0, Lcom/jirbo/adcolony/x;->e:I

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/x;->a:Ljava/io/InputStream;

    iget-object v2, p0, Lcom/jirbo/adcolony/x;->b:[B

    const/16 v3, 0x400

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/x;->e:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    iget v2, p0, Lcom/jirbo/adcolony/x;->e:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/jirbo/adcolony/x;->b:[B

    aget-byte v3, v2, v1

    iget v4, p0, Lcom/jirbo/adcolony/x;->g:I

    xor-int/2addr v3, v4

    int-to-byte v3, v3

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    iget v2, p0, Lcom/jirbo/adcolony/x;->h:I

    add-int/2addr v4, v2

    iput v4, p0, Lcom/jirbo/adcolony/x;->g:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    iput v0, p0, Lcom/jirbo/adcolony/x;->f:I

    return-void
.end method

.method public available()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/jirbo/adcolony/x;->e:I

    iget v1, p0, Lcom/jirbo/adcolony/x;->f:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/jirbo/adcolony/x;->a:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/jirbo/adcolony/x;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public mark(I)V
    .locals 0

    return-void
.end method

.method public markSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/jirbo/adcolony/x;->d:I

    iget v1, p0, Lcom/jirbo/adcolony/x;->c:I

    if-ne v0, v1, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    iget v0, p0, Lcom/jirbo/adcolony/x;->f:I

    iget v1, p0, Lcom/jirbo/adcolony/x;->e:I

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/x;->a()V

    :cond_1
    iget v0, p0, Lcom/jirbo/adcolony/x;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jirbo/adcolony/x;->d:I

    iget-object v0, p0, Lcom/jirbo/adcolony/x;->b:[B

    iget v1, p0, Lcom/jirbo/adcolony/x;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/jirbo/adcolony/x;->f:I

    aget-byte v0, v0, v1

    return v0
.end method

.method public read([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/jirbo/adcolony/x;->read([BII)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/jirbo/adcolony/x;->d:I

    iget v1, p0, Lcom/jirbo/adcolony/x;->c:I

    if-ne v0, v1, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    sub-int/2addr v1, v0

    if-le p3, v1, :cond_1

    move p3, v1

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-lez p3, :cond_5

    iget v2, p0, Lcom/jirbo/adcolony/x;->f:I

    iget v3, p0, Lcom/jirbo/adcolony/x;->e:I

    if-ne v2, v3, :cond_2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/x;->a()V

    :cond_2
    iget v2, p0, Lcom/jirbo/adcolony/x;->e:I

    if-ge p3, v2, :cond_3

    move v2, p3

    :cond_3
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_4

    iget-object v4, p0, Lcom/jirbo/adcolony/x;->b:[B

    iget v5, p0, Lcom/jirbo/adcolony/x;->f:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/jirbo/adcolony/x;->f:I

    aget-byte v4, v4, v5

    int-to-byte v4, v4

    aput-byte v4, p1, p2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_4
    sub-int/2addr p3, v2

    add-int/2addr v1, v2

    iget v3, p0, Lcom/jirbo/adcolony/x;->d:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/jirbo/adcolony/x;->d:I

    goto :goto_0

    :cond_5
    return v1
.end method

.method public reset()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/IOException;

    const-string v1, "ADCStreamReader does not support reset()."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public skip(J)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/io/IOException;

    const-string p2, "ADCStreamReader does not support skip()."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
