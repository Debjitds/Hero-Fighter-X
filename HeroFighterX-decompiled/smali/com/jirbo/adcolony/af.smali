.class abstract Lcom/jirbo/adcolony/af;
.super Ljava/lang/Object;


# instance fields
.field h:Z

.field i:I


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/af;->h:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/af;->i:I

    return-void
.end method

.method public static b([Ljava/lang/String;)V
    .locals 1

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Test..."

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method abstract a(C)V
.end method

.method a(D)V
    .locals 8

    iget-boolean v0, p0, Lcom/jirbo/adcolony/af;->h:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/af;->c()V

    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {p1, p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_2

    neg-double p1, p1

    const/16 v0, 0x2d

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/af;->a(C)V

    :cond_2
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    const/4 v2, 0x4

    int-to-double v3, v2

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-long v0, v0

    long-to-double v3, v0

    mul-double p1, p1, v3

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    div-long v3, p1, v0

    invoke-virtual {p0, v3, v4}, Lcom/jirbo/adcolony/af;->a(J)V

    const/16 v3, 0x2e

    invoke-virtual {p0, v3}, Lcom/jirbo/adcolony/af;->a(C)V

    rem-long/2addr p1, v0

    const-wide/16 v3, 0x0

    const/16 v5, 0x30

    cmp-long v6, p1, v3

    if-nez v6, :cond_4

    const/4 p1, 0x0

    :goto_0
    if-ge p1, v2, :cond_3

    invoke-virtual {p0, v5}, Lcom/jirbo/adcolony/af;->a(C)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    const-wide/16 v2, 0xa

    mul-long v6, p1, v2

    :goto_1
    cmp-long v4, v6, v0

    if-gez v4, :cond_5

    invoke-virtual {p0, v5}, Lcom/jirbo/adcolony/af;->a(C)V

    mul-long v6, v6, v2

    goto :goto_1

    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/af;->a(J)V

    return-void

    :cond_6
    :goto_2
    const-string p1, "0.0"

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void
.end method

.method a(J)V
    .locals 4

    iget-boolean v0, p0, Lcom/jirbo/adcolony/af;->h:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/af;->c()V

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_1

    const/16 p1, 0x30

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(C)V

    return-void

    :cond_1
    neg-long v0, p1

    cmp-long v3, p1, v0

    if-nez v3, :cond_2

    const-string p1, "-9223372036854775808"

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void

    :cond_2
    if-gez v2, :cond_3

    const/16 p1, 0x2d

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(C)V

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/af;->a(J)V

    return-void

    :cond_3
    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/af;->b(J)V

    return-void
.end method

.method a(Ljava/lang/Object;)V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/af;->h:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/af;->c()V

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "null"

    :goto_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0
.end method

.method a(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/af;->b(C)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method a(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const-string p1, "true"

    :goto_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p1, "false"

    goto :goto_0
.end method

.method b(C)V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/af;->h:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/af;->c()V

    :cond_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(C)V

    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jirbo/adcolony/af;->h:Z

    :cond_1
    return-void
.end method

.method b(D)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/af;->a(D)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void
.end method

.method b(J)V
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, 0xa

    div-long v2, p1, v0

    invoke-virtual {p0, v2, v3}, Lcom/jirbo/adcolony/af;->b(J)V

    const-wide/16 v2, 0x30

    rem-long/2addr p1, v0

    add-long/2addr p1, v2

    long-to-int p2, p1

    int-to-char p1, p2

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(C)V

    return-void
.end method

.method b(Ljava/lang/Object;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/Object;)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void
.end method

.method b(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void
.end method

.method b(Z)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->a(Z)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void
.end method

.method c()V
    .locals 2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/af;->h:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/af;->h:Z

    iget v0, p0, Lcom/jirbo/adcolony/af;->i:I

    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    const/16 v1, 0x20

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/af;->a(C)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method c(C)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->b(C)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void
.end method

.method c(J)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/af;->a(J)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void
.end method

.method d()V
    .locals 1

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void
.end method
