.class Lcom/jirbo/adcolony/s;
.super Ljava/lang/Object;


# instance fields
.field a:[C

.field b:I

.field c:I


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_0
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5

    const/16 v2, 0x20

    if-lt v1, v2, :cond_0

    const/16 v3, 0x7e

    if-le v1, v3, :cond_1

    :cond_0
    const/16 v3, 0xa

    if-ne v1, v3, :cond_2

    :cond_1
    :goto_1
    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_4

    and-int/lit16 v2, v1, 0xe0

    const/16 v3, 0xc0

    if-ne v2, v3, :cond_3

    and-int/lit8 v1, v1, 0x1f

    shl-int/lit8 v1, v1, 0x6

    goto :goto_2

    :cond_3
    and-int/lit8 v1, v1, 0xf

    shl-int/lit8 v1, v1, 0xc

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v2

    and-int/lit8 v2, v2, 0x3f

    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v1, v2

    :goto_2
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v2

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v1, v2

    goto :goto_1

    :cond_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    iput p1, p0, Lcom/jirbo/adcolony/s;->c:I

    new-array v1, p1, [C

    iput-object v1, p0, Lcom/jirbo/adcolony/s;->a:[C

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v1, v2}, Ljava/lang/StringBuilder;->getChars(II[CI)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iput v0, p0, Lcom/jirbo/adcolony/s;->c:I

    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jirbo/adcolony/s;->c:I

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Lcom/jirbo/adcolony/s;->c:I

    if-ge v2, v3, :cond_6

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    if-lt v3, v4, :cond_0

    const/16 v5, 0x7e

    if-le v3, v5, :cond_1

    :cond_0
    const/16 v5, 0xa

    if-ne v3, v5, :cond_2

    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_2
    and-int/lit16 v5, v3, 0x80

    if-eqz v5, :cond_5

    and-int/lit16 v4, v3, 0xe0

    const/16 v5, 0xc0

    const/16 v6, 0x3f

    if-ne v4, v5, :cond_3

    add-int/lit8 v4, v2, 0x1

    iget v5, p0, Lcom/jirbo/adcolony/s;->c:I

    if-ge v4, v5, :cond_3

    and-int/lit8 v2, v3, 0x1f

    shl-int/lit8 v2, v2, 0x6

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v2, 0x2

    iget v5, p0, Lcom/jirbo/adcolony/s;->c:I

    if-ge v4, v5, :cond_4

    and-int/lit8 v3, v3, 0xf

    shl-int/lit8 v3, v3, 0xc

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    and-int/2addr v2, v6

    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v2, v3

    :goto_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/2addr v3, v6

    or-int/2addr v2, v3

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, v4

    goto :goto_2

    :cond_4
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    iput p1, p0, Lcom/jirbo/adcolony/s;->c:I

    new-array v2, p1, [C

    iput-object v2, p0, Lcom/jirbo/adcolony/s;->a:[C

    invoke-virtual {v0, v1, p1, v2, v1}, Ljava/lang/StringBuilder;->getChars(II[CI)V

    return-void
.end method

.method public static a([Ljava/lang/String;)V
    .locals 0

    return-void
.end method


# virtual methods
.method a()Z
    .locals 2

    iget v0, p0, Lcom/jirbo/adcolony/s;->b:I

    iget v1, p0, Lcom/jirbo/adcolony/s;->c:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method a(C)Z
    .locals 2

    iget v0, p0, Lcom/jirbo/adcolony/s;->b:I

    iget v1, p0, Lcom/jirbo/adcolony/s;->c:I

    if-eq v0, v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/s;->a:[C

    aget-char v1, v1, v0

    if-eq v1, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/jirbo/adcolony/s;->b:I

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method a(Ljava/lang/String;)Z
    .locals 6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/jirbo/adcolony/s;->b:I

    add-int/2addr v1, v0

    iget v2, p0, Lcom/jirbo/adcolony/s;->c:I

    const/4 v3, 0x0

    if-le v1, v2, :cond_0

    return v3

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    iget-object v4, p0, Lcom/jirbo/adcolony/s;->a:[C

    iget v5, p0, Lcom/jirbo/adcolony/s;->b:I

    add-int/2addr v5, v1

    aget-char v4, v4, v5

    if-eq v2, v4, :cond_1

    return v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/jirbo/adcolony/s;->b:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/jirbo/adcolony/s;->b:I

    const/4 p1, 0x1

    return p1
.end method

.method b()C
    .locals 2

    iget v0, p0, Lcom/jirbo/adcolony/s;->b:I

    iget v1, p0, Lcom/jirbo/adcolony/s;->c:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v1, p0, Lcom/jirbo/adcolony/s;->a:[C

    aget-char v0, v1, v0

    return v0
.end method

.method b(C)V
    .locals 3

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/jirbo/adcolony/AdColonyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\' expected."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/jirbo/adcolony/AdColonyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method b(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/s;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/jirbo/adcolony/AdColonyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" expected."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/jirbo/adcolony/AdColonyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method c()C
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/s;->a:[C

    iget v1, p0, Lcom/jirbo/adcolony/s;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/jirbo/adcolony/s;->b:I

    aget-char v0, v0, v1

    return v0
.end method

.method d()V
    .locals 3

    :goto_0
    iget v0, p0, Lcom/jirbo/adcolony/s;->b:I

    iget v1, p0, Lcom/jirbo/adcolony/s;->c:I

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/jirbo/adcolony/s;->a:[C

    aget-char v1, v1, v0

    const/16 v2, 0x20

    if-eq v1, v2, :cond_2

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    return-void

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jirbo/adcolony/s;->b:I

    goto :goto_0
.end method
