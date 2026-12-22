.class Lcom/jirbo/adcolony/z;
.super Lcom/jirbo/adcolony/af;


# instance fields
.field a:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/af;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/z;->a:Ljava/lang/StringBuilder;

    return-void
.end method

.method public static a([Ljava/lang/String;)V
    .locals 2

    new-instance p0, Lcom/jirbo/adcolony/z;

    invoke-direct {p0}, Lcom/jirbo/adcolony/z;-><init>()V

    const-string v0, "A king who was mad at the time"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Ljava/lang/String;)V

    const-string v0, "Declared limerick writing a crime"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Ljava/lang/String;)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-string v0, "So late in the night"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Ljava/lang/String;)V

    const-string v0, "All the poets would write"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Ljava/lang/String;)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-string v0, "Verses without any rhyme or meter"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/z;->d()V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-string v0, "David\nGerrold"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Ljava/lang/String;)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/z;->b(D)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/z;->b(D)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-wide v0, -0x3f07949000000000L    # -100023.0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/z;->b(D)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-wide/16 v0, -0x6

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/z;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/z;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-wide/16 v0, 0xea

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/z;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const-wide/high16 v0, -0x8000000000000000L

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/z;->c(J)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Z)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/z;->b(Z)V

    iget v0, p0, Lcom/jirbo/adcolony/z;->i:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/z;->i:I

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/z;->a:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    iput v1, p0, Lcom/jirbo/adcolony/z;->i:I

    return-void
.end method

.method a(C)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/z;->a:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/z;->a:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
