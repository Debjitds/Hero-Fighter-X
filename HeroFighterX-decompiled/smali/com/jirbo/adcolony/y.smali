.class Lcom/jirbo/adcolony/y;
.super Lcom/jirbo/adcolony/af;


# static fields
.field static final a:I = 0x400


# instance fields
.field b:Ljava/lang/String;

.field c:Ljava/io/OutputStream;

.field d:[B

.field e:I

.field f:I

.field g:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/af;-><init>()V

    const/16 v0, 0x400

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/jirbo/adcolony/y;->d:[B

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/y;->e:I

    iput-object p1, p0, Lcom/jirbo/adcolony/y;->b:Ljava/lang/String;

    sget v0, Lcom/jirbo/adcolony/a;->n:I

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    iput v0, p0, Lcom/jirbo/adcolony/y;->g:I

    iput v0, p0, Lcom/jirbo/adcolony/y;->f:I

    :cond_0
    :try_start_0
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCStorage;->b()V

    :cond_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/y;->c:Ljava/io/OutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/y;->a(Ljava/io/IOException;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/io/OutputStream;)V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/af;-><init>()V

    const/16 v0, 0x400

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/jirbo/adcolony/y;->d:[B

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/y;->e:I

    iput-object p1, p0, Lcom/jirbo/adcolony/y;->b:Ljava/lang/String;

    iput-object p2, p0, Lcom/jirbo/adcolony/y;->c:Ljava/io/OutputStream;

    return-void
.end method

.method public static a([Ljava/lang/String;)V
    .locals 2

    new-instance p0, Lcom/jirbo/adcolony/y;

    const-string v0, "test.txt"

    invoke-direct {p0, v0}, Lcom/jirbo/adcolony/y;-><init>(Ljava/lang/String;)V

    const-string v0, "A king who was mad at the time"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    const-string v0, "Declared limerick writing a crime"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-string v0, "So late in the night"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    const-string v0, "All the poets would write"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-string v0, "Verses without any rhyme or meter"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->d()V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-string v0, "David\nGerrold"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/y;->b(D)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/y;->b(D)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-wide v0, -0x3f07949000000000L    # -100023.0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/y;->b(D)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-wide/16 v0, -0x6

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/y;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/y;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-wide/16 v0, 0xea

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/y;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const-wide/high16 v0, -0x8000000000000000L

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/y;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Z)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->b(Z)V

    iget v0, p0, Lcom/jirbo/adcolony/y;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/y;->i:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->b()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 4

    iget v0, p0, Lcom/jirbo/adcolony/y;->e:I

    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/y;->c:Ljava/io/OutputStream;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/jirbo/adcolony/y;->d:[B

    invoke-virtual {v1, v3, v2, v0}, Ljava/io/OutputStream;->write([BII)V

    iput v2, p0, Lcom/jirbo/adcolony/y;->e:I

    iget-object v0, p0, Lcom/jirbo/adcolony/y;->c:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    iput v2, p0, Lcom/jirbo/adcolony/y;->e:I

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/y;->a(Ljava/io/IOException;)V

    :cond_0
    return-void
.end method

.method a(C)V
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/y;->d:[B

    iget v1, p0, Lcom/jirbo/adcolony/y;->e:I

    iget v2, p0, Lcom/jirbo/adcolony/y;->f:I

    xor-int/2addr p1, v2

    int-to-byte p1, p1

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    iget p1, p0, Lcom/jirbo/adcolony/y;->g:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/jirbo/adcolony/y;->f:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/jirbo/adcolony/y;->e:I

    const/16 p1, 0x400

    if-ne v1, p1, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->a()V

    :cond_0
    return-void
.end method

.method a(Ljava/io/IOException;)V
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string v1, "Error writing \""

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/y;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    const-string v1, "\":"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->b()V

    return-void
.end method

.method b()V
    .locals 2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->a()V

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/jirbo/adcolony/y;->c:Ljava/io/OutputStream;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    iput-object v0, p0, Lcom/jirbo/adcolony/y;->c:Ljava/io/OutputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    iput-object v0, p0, Lcom/jirbo/adcolony/y;->c:Ljava/io/OutputStream;

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/y;->a(Ljava/io/IOException;)V

    :cond_0
    return-void
.end method
