.class Lcom/jirbo/adcolony/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/p$a;
    }
.end annotation


# static fields
.field public static final a:I = 0x5

.field public static final b:I = 0xa

.field static c:Ljava/lang/String; = "MONITOR_MUTEX"

.field static volatile d:Lcom/jirbo/adcolony/p;

.field static volatile e:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a()V
    .locals 3

    sget-object v0, Lcom/jirbo/adcolony/p;->c:Ljava/lang/String;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/jirbo/adcolony/p;->e:J

    sget-object v1, Lcom/jirbo/adcolony/p;->d:Lcom/jirbo/adcolony/p;

    if-nez v1, :cond_0

    const-string v1, "Creating ADC Monitor singleton."

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->b(Ljava/lang/String;)V

    new-instance v1, Lcom/jirbo/adcolony/p;

    invoke-direct {v1}, Lcom/jirbo/adcolony/p;-><init>()V

    sput-object v1, Lcom/jirbo/adcolony/p;->d:Lcom/jirbo/adcolony/p;

    new-instance v1, Ljava/lang/Thread;

    sget-object v2, Lcom/jirbo/adcolony/p;->d:Lcom/jirbo/adcolony/p;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method a(J)V
    .locals 0

    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public run()V
    .locals 12

    sget v0, Lcom/jirbo/adcolony/a;->n:I

    invoke-static {v0}, Lcom/jirbo/adcolony/a;->a(I)V

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "ADC Monitor Started."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/d;->b()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/d;->g()V

    sget-boolean v2, Lcom/jirbo/adcolony/a;->r:Z

    if-eqz v2, :cond_1

    const-wide/16 v6, 0x32

    goto :goto_2

    :cond_1
    if-eqz v1, :cond_2

    const/16 v2, 0x7d0

    goto :goto_1

    :cond_2
    const/16 v2, 0xfa

    :goto_1
    int-to-long v6, v2

    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lcom/jirbo/adcolony/p;->e:J

    sub-long/2addr v8, v10

    const-wide/16 v10, 0x3e8

    div-long/2addr v8, v10

    long-to-int v2, v8

    sget-object v8, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v8}, Lcom/jirbo/adcolony/d;->g()V

    const/4 v8, 0x5

    if-eqz v1, :cond_4

    const/16 v9, 0xa

    if-lt v2, v9, :cond_3

    goto :goto_4

    :cond_3
    if-ge v2, v8, :cond_5

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/d;->b()V

    const-string v1, "AdColony is active."

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->b(Ljava/lang/String;)V

    const/4 v1, 0x0

    goto :goto_3

    :cond_4
    if-lt v2, v8, :cond_5

    const-string v1, "AdColony is idle."

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->b(Ljava/lang/String;)V

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/d;->c()V

    const/4 v1, 0x1

    :cond_5
    :goto_3
    invoke-virtual {p0, v6, v7}, Lcom/jirbo/adcolony/p;->a(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long v6, v2, v4

    if-gtz v6, :cond_0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    sget-object v4, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v4, v4, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-wide v5, v4, Lcom/jirbo/adcolony/v;->h:D

    long-to-double v2, v2

    const-wide v7, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v7

    add-double/2addr v2, v5

    iput-wide v2, v4, Lcom/jirbo/adcolony/v;->h:D

    goto :goto_0

    :cond_6
    :goto_4
    sget-object v0, Lcom/jirbo/adcolony/p;->c:Ljava/lang/String;

    monitor-enter v0

    const/4 v2, 0x0

    :try_start_0
    sput-object v2, Lcom/jirbo/adcolony/p;->d:Lcom/jirbo/adcolony/p;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_7

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/d;->c()V

    :cond_7
    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_8

    sput-boolean v3, Lcom/jirbo/adcolony/a;->s:Z

    const-wide/16 v0, 0x1388

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/p;->a(J)V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->s:Z

    if-eqz v0, :cond_8

    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v1, "ADC.finishing, controller on_stop"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/d;->d()V

    invoke-static {}, Lcom/jirbo/adcolony/aa;->a()V

    :cond_8
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Exiting monitor"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
