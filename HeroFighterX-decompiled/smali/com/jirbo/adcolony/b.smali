.class Lcom/jirbo/adcolony/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/jirbo/adcolony/ADCDownload$Listener;


# instance fields
.field a:Lcom/jirbo/adcolony/d;

.field b:Z

.field c:Z

.field d:Z

.field e:Z

.field f:Z

.field g:D

.field h:Landroid/os/Handler;

.field i:Ljava/lang/Runnable;

.field j:Lcom/jirbo/adcolony/n$e;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->e:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->f:Z

    new-instance v0, Lcom/jirbo/adcolony/n$e;

    invoke-direct {v0}, Lcom/jirbo/adcolony/n$e;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iput-object p1, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/Looper;->prepare()V

    :cond_0
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/b;->h:Landroid/os/Handler;

    new-instance p1, Lcom/jirbo/adcolony/b$1;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/b$1;-><init>(Lcom/jirbo/adcolony/b;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/b;->i:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method a()V
    .locals 0

    return-void
.end method

.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "status"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "success"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    iget-object v1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    const-string v2, "app"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/n$e;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result p1

    if-nez p1, :cond_2

    return v0

    :cond_2
    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v0, "Finished parsing manifest"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p1, p1, Lcom/jirbo/adcolony/n$e;->h:Ljava/lang/String;

    const-string v0, "none"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_3

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v1, "Enabling debug logging."

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-static {v0}, Lcom/jirbo/adcolony/a;->a(I)V

    goto :goto_0

    :cond_3
    const/4 p1, 0x2

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->a(I)V

    :goto_0
    return v0
.end method

.method a(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/b;->a(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method a(Ljava/lang/String;Z)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ae;->a()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/n$ae;->a(I)Lcom/jirbo/adcolony/n$ab;

    move-result-object v2

    invoke-virtual {v2, p2}, Lcom/jirbo/adcolony/n$ab;->c(Z)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method b()V
    .locals 3

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "Attempting to load backup manifest from file."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/f;

    const-string v1, "manifest.txt"

    invoke-direct {v0, v1}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/b;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$e;->a()V

    return-void

    :cond_0
    sget-object v1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v2, "Invalid manifest loaded."

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/f;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    :cond_1
    return-void
.end method

.method b(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/b;->b(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method b(Ljava/lang/String;Z)Z
    .locals 2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/b;->c(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    if-nez v0, :cond_1

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string p2, "Ads are not ready to be played, as they are still downloading."

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_1
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {p2, p1, v0, v1}, Lcom/jirbo/adcolony/n$e;->a(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1

    :cond_2
    iget-object p2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {p2, p1, v1, v0}, Lcom/jirbo/adcolony/n$e;->a(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1
.end method

.method c()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ae;->a()I

    move-result v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/n$ae;->a(I)Lcom/jirbo/adcolony/n$ab;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ab;->e()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v1, v2, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ab;->a()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v0, v2, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    return-object v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method c(Ljava/lang/String;Z)Z
    .locals 2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {p2, p1, v0, v1}, Lcom/jirbo/adcolony/n$e;->a(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1

    :cond_1
    iget-object p2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {p2, p1, v1, v0}, Lcom/jirbo/adcolony/n$e;->a(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1
.end method

.method d()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ae;->a()I

    move-result v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/n$ae;->a(I)Lcom/jirbo/adcolony/n$ab;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ab;->g()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v1, v2, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ab;->a()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v0, v2, Lcom/jirbo/adcolony/n$ab;->a:Ljava/lang/String;

    return-object v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method e()V
    .locals 4

    iget-boolean v0, p0, Lcom/jirbo/adcolony/b;->e:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/jirbo/adcolony/a;->z:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean v1, p0, Lcom/jirbo/adcolony/b;->f:Z

    return-void

    :cond_1
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->e:Z

    iput-boolean v1, p0, Lcom/jirbo/adcolony/b;->c:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->f:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/b;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jirbo/adcolony/b;->i:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method f()V
    .locals 7

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/jirbo/adcolony/b;->g:D

    const/4 v4, 0x1

    cmpl-double v5, v0, v2

    if-ltz v5, :cond_0

    iput-boolean v4, p0, Lcom/jirbo/adcolony/b;->c:Z

    :cond_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/b;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/b;->c:Z

    invoke-static {}, Lcom/jirbo/adcolony/g;->c()I

    move-result v0

    const/16 v2, 0x20

    if-lt v0, v2, :cond_1

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v2

    const-wide v5, 0x4082c00000000000L    # 600.0

    add-double/2addr v2, v5

    iput-wide v2, p0, Lcom/jirbo/adcolony/b;->g:D

    invoke-virtual {p0}, Lcom/jirbo/adcolony/b;->g()V

    :cond_1
    invoke-static {}, Lcom/jirbo/adcolony/q;->c()Z

    move-result v0

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/jirbo/adcolony/a;->C:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    :cond_2
    sput-boolean v1, Lcom/jirbo/adcolony/a;->C:Z

    return-void

    :cond_3
    sget-boolean v0, Lcom/jirbo/adcolony/a;->C:Z

    if-nez v0, :cond_4

    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    :cond_4
    sput-boolean v4, Lcom/jirbo/adcolony/a;->C:Z

    return-void
.end method

.method g()V
    .locals 8

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    sget-object v1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v2, "Refreshing manifest"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-static {}, Lcom/jirbo/adcolony/q;->c()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v2, "Not connected to network."

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v2, "attempted_load:"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v1

    iget-boolean v2, p0, Lcom/jirbo/adcolony/b;->d:Z

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->a(Z)Lcom/jirbo/adcolony/l;

    move-result-object v1

    const-string v2, " is_configured:"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v1

    iget-boolean v2, p0, Lcom/jirbo/adcolony/b;->b:Z

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Z)Lcom/jirbo/adcolony/l;

    iget-boolean v1, p0, Lcom/jirbo/adcolony/b;->d:Z

    if-nez v1, :cond_0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->d:Z

    iget-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/b;->b()V

    :cond_0
    return-void

    :cond_1
    new-instance v1, Lcom/jirbo/adcolony/z;

    invoke-direct {v1}, Lcom/jirbo/adcolony/z;-><init>()V

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    sget-object v2, Lcom/jirbo/adcolony/c;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v2, "?app_id="

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v2, v2, Lcom/jirbo/adcolony/c;->j:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v2, "&zones="

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v2, v2, Lcom/jirbo/adcolony/c;->k:[Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v2, v2, Lcom/jirbo/adcolony/c;->k:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v2, v5

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    const-string v7, ","

    invoke-virtual {v1, v7}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {v1, v6}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-object v0, v0, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    const-string v2, ""

    if-nez v0, :cond_4

    move-object v0, v2

    goto :goto_2

    :cond_4
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-object v0, v0, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget v2, v2, Lcom/jirbo/adcolony/v;->i:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    iget-object v3, v3, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v3, v3, Lcom/jirbo/adcolony/c;->h:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v3, "&carrier="

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    iget-object v3, v3, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v3, v3, Lcom/jirbo/adcolony/c;->w:Ljava/lang/String;

    invoke-static {v3}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v3, "&network_type="

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/jirbo/adcolony/q;->a()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "wifi"

    :goto_3
    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    goto :goto_4

    :cond_5
    invoke-static {}, Lcom/jirbo/adcolony/q;->b()Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "cell"

    goto :goto_3

    :cond_6
    const-string v3, "none"

    goto :goto_3

    :goto_4
    const-string v3, "&custom_id="

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    iget-object v3, v3, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v3, v3, Lcom/jirbo/adcolony/c;->x:Ljava/lang/String;

    invoke-static {v3}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v3, "&sid="

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v0, "&s_imp_count="

    invoke-virtual {v1, v0}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v2, "Downloading ad manifest from"

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/ADCDownload;

    iget-object v2, p0, Lcom/jirbo/adcolony/b;->a:Lcom/jirbo/adcolony/d;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/z;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1, p0}, Lcom/jirbo/adcolony/ADCDownload;-><init>(Lcom/jirbo/adcolony/d;Ljava/lang/String;Lcom/jirbo/adcolony/ADCDownload$Listener;)V

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCDownload;->b()V

    return-void
.end method

.method public on_download_finished(Lcom/jirbo/adcolony/ADCDownload;)V
    .locals 3

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    iget-boolean v1, p1, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    if-eqz v1, :cond_6

    sget-object v1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v2, "Finished downloading:"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    iget-object v2, p1, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v1, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/k;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Invalid JSON in manifest.  Raw data:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void

    :cond_0
    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/b;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v2, "Ad manifest updated."

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v1, Lcom/jirbo/adcolony/f;

    const-string v2, "manifest.txt"

    invoke-direct {v1, v2}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/f;->a(Ljava/lang/String;)V

    iput-boolean v0, p0, Lcom/jirbo/adcolony/b;->b:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$e;->a()V

    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p1, p1, Lcom/jirbo/adcolony/n$e;->i:Ljava/lang/String;

    const-string v0, ""

    const-string v1, "all"

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p1, p1, Lcom/jirbo/adcolony/n$e;->i:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iput-object v1, p1, Lcom/jirbo/adcolony/n$e;->i:Ljava/lang/String;

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p1, p1, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p1, p1, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    iget-object p1, p0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iput-object v1, p1, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    :cond_4
    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    return-void

    :cond_5
    sget-object p1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v0, "Invalid manifest."

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void

    :cond_6
    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v1, "Error downloading:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void
.end method
