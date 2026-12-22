.class Lcom/jirbo/adcolony/l;
.super Ljava/lang/Object;


# static fields
.field static a:Lcom/jirbo/adcolony/l;

.field static b:Lcom/jirbo/adcolony/l;

.field static c:Lcom/jirbo/adcolony/l;

.field static d:Lcom/jirbo/adcolony/l;


# instance fields
.field e:I

.field f:Z

.field g:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/jirbo/adcolony/l;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/jirbo/adcolony/l;-><init>(IZ)V

    sput-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/l;

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/jirbo/adcolony/l;-><init>(IZ)V

    sput-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/l;

    const/4 v1, 0x2

    invoke-direct {v0, v1, v2}, Lcom/jirbo/adcolony/l;-><init>(IZ)V

    sput-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/l;

    const/4 v1, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jirbo/adcolony/l;-><init>(IZ)V

    sput-object v0, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    return-void
.end method

.method constructor <init>(IZ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    iput p1, p0, Lcom/jirbo/adcolony/l;->e:I

    iput-boolean p2, p0, Lcom/jirbo/adcolony/l;->f:Z

    return-void
.end method


# virtual methods
.method a()Lcom/jirbo/adcolony/l;
    .locals 1

    monitor-enter p0

    const/16 v0, 0xa

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/l;->a(C)Lcom/jirbo/adcolony/l;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method a(C)Lcom/jirbo/adcolony/l;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/l;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    iget p1, p0, Lcom/jirbo/adcolony/l;->e:I

    iget-object v0, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/jirbo/adcolony/a;->a(ILjava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(D)Lcom/jirbo/adcolony/l;
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/l;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-static {p1, p2, v1, v0}, Lcom/jirbo/adcolony/ab;->a(DILjava/lang/StringBuilder;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(I)Lcom/jirbo/adcolony/l;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/l;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/l;->f:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    const-string p1, "null"

    :goto_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    :goto_1
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/l;->f:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    const-string v0, "null"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/l;->a(C)Lcom/jirbo/adcolony/l;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method a(Z)Lcom/jirbo/adcolony/l;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/l;->f:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/l;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method b(D)Lcom/jirbo/adcolony/l;
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/l;->a(D)Lcom/jirbo/adcolony/l;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(C)Lcom/jirbo/adcolony/l;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method b(I)Lcom/jirbo/adcolony/l;
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(I)Lcom/jirbo/adcolony/l;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(C)Lcom/jirbo/adcolony/l;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(C)Lcom/jirbo/adcolony/l;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method b(Z)Lcom/jirbo/adcolony/l;
    .locals 0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(Z)Lcom/jirbo/adcolony/l;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(C)Lcom/jirbo/adcolony/l;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method b(Ljava/lang/String;)Z
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    const/4 p1, 0x0

    return p1
.end method

.method c(Ljava/lang/String;)I
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    const/4 p1, 0x0

    return p1
.end method
