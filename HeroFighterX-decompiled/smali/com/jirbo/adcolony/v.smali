.class Lcom/jirbo/adcolony/v;
.super Ljava/lang/Object;


# instance fields
.field a:Lcom/jirbo/adcolony/d;

.field b:Z

.field c:Z

.field d:Z

.field e:Z

.field f:D

.field g:D

.field h:D

.field i:I

.field j:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->d:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->e:Z

    const-string v0, "uuid"

    iput-object v0, p0, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    iput-object p1, p0, Lcom/jirbo/adcolony/v;->a:Lcom/jirbo/adcolony/d;

    return-void
.end method


# virtual methods
.method a()V
    .locals 0

    return-void
.end method

.method a(D)V
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Submitting session duration "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/jirbo/adcolony/l;->b(D)Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v1, "session_length"

    double-to-int p1, p1

    invoke-virtual {v0, v1, p1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/v;->a:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string p2, "session_end"

    invoke-virtual {p1, p2, v0}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)V

    return-void
.end method

.method b()V
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/v;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/b;->b:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/v;->d:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iput-boolean v2, p0, Lcom/jirbo/adcolony/v;->d:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/v;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v3, "install"

    invoke-virtual {v0, v3, v1}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)V

    :cond_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/v;->e:Z

    if-eqz v0, :cond_1

    iput-boolean v2, p0, Lcom/jirbo/adcolony/v;->e:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/v;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v2, "session_start"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)V

    :cond_1
    return-void
.end method

.method c()V
    .locals 7

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "AdColony resuming"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    iget-boolean v1, p0, Lcom/jirbo/adcolony/v;->b:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string v2, "AdColony.onResume() called multiple times in succession."

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :cond_0
    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->b:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/v;->g()V

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    iget-boolean v2, p0, Lcom/jirbo/adcolony/v;->c:Z

    if-eqz v2, :cond_2

    iget-wide v2, p0, Lcom/jirbo/adcolony/v;->g:D

    sub-double v2, v0, v2

    iget-object v4, p0, Lcom/jirbo/adcolony/v;->a:Lcom/jirbo/adcolony/d;

    iget-object v4, v4, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget v4, v4, Lcom/jirbo/adcolony/c;->d:I

    int-to-double v4, v4

    cmpl-double v6, v2, v4

    if-lez v6, :cond_1

    iget-wide v2, p0, Lcom/jirbo/adcolony/v;->h:D

    invoke-virtual {p0, v2, v3}, Lcom/jirbo/adcolony/v;->a(D)V

    iput-wide v0, p0, Lcom/jirbo/adcolony/v;->f:D

    invoke-virtual {p0}, Lcom/jirbo/adcolony/v;->h()V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->c:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/v;->f()V

    goto :goto_0

    :cond_2
    iput-wide v0, p0, Lcom/jirbo/adcolony/v;->f:D

    invoke-virtual {p0}, Lcom/jirbo/adcolony/v;->h()V

    :goto_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    return-void
.end method

.method d()V
    .locals 3

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "AdColony suspending"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    iget-boolean v1, p0, Lcom/jirbo/adcolony/v;->b:Z

    if-nez v1, :cond_0

    sget-object v1, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string v2, "AdColony.onPause() called without initial call to onResume()."

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jirbo/adcolony/v;->b:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->c:Z

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jirbo/adcolony/v;->g:D

    invoke-virtual {p0}, Lcom/jirbo/adcolony/v;->f()V

    return-void
.end method

.method e()V
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "AdColony terminating"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    iget-wide v0, p0, Lcom/jirbo/adcolony/v;->h:D

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/v;->a(D)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->c:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/v;->f()V

    return-void
.end method

.method f()V
    .locals 4

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v1, "allow_resume"

    iget-boolean v2, p0, Lcom/jirbo/adcolony/v;->c:Z

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    const-string v1, "start_time"

    iget-wide v2, p0, Lcom/jirbo/adcolony/v;->f:D

    invoke-virtual {v0, v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    const-string v1, "finish_time"

    iget-wide v2, p0, Lcom/jirbo/adcolony/v;->g:D

    invoke-virtual {v0, v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    const-string v1, "session_time"

    iget-wide v2, p0, Lcom/jirbo/adcolony/v;->h:D

    invoke-virtual {v0, v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    new-instance v1, Lcom/jirbo/adcolony/f;

    const-string v2, "session_info.txt"

    invoke-direct {v1, v2}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$g;)V

    return-void
.end method

.method g()V
    .locals 3

    new-instance v0, Lcom/jirbo/adcolony/f;

    const-string v1, "session_info.txt"

    invoke-direct {v0, v1}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "allow_resume"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/v;->c:Z

    const-string v1, "start_time"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->f(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lcom/jirbo/adcolony/v;->f:D

    const-string v1, "finish_time"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->f(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lcom/jirbo/adcolony/v;->g:D

    const-string v1, "session_time"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->f(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/jirbo/adcolony/v;->h:D

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->d:Z

    return-void
.end method

.method h()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/v;->e:Z

    invoke-static {}, Lcom/jirbo/adcolony/ab;->b()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jirbo/adcolony/v;->h:D

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/v;->i:I

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v1, v1, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v1, v1, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v2, v2, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/n$ae;->a()I

    move-result v2

    if-ge v1, v2, :cond_2

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v2, v2, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/n$ae;->a(I)Lcom/jirbo/adcolony/n$ab;

    move-result-object v2

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v2, v2, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/n$ae;->a(I)Lcom/jirbo/adcolony/n$ab;

    move-result-object v2

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iput v0, v2, Lcom/jirbo/adcolony/ag;->d:I

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method
