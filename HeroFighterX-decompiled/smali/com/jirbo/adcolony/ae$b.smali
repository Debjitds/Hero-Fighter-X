.class Lcom/jirbo/adcolony/ae$b;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/ae;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/jirbo/adcolony/ae;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/ae;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae$b;->a()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 3

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae$b;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Lcom/jirbo/adcolony/ae$b;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae$b;->a()V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCVideo;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz p1, :cond_3

    monitor-enter p0

    :try_start_0
    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->ad:Lcom/jirbo/adcolony/ab$b;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->ad:Lcom/jirbo/adcolony/ab$b;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ab$b;->a()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/jirbo/adcolony/ae;->ad:Lcom/jirbo/adcolony/ab$b;

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    const/4 v0, 0x0

    iput v0, p1, Lcom/jirbo/adcolony/ae;->t:I

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->a()V

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    iget-object p1, p1, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/jirbo/adcolony/ADCVideo;->n:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ae$b;->a:Lcom/jirbo/adcolony/ae;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ae;->f()V

    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_3
    :goto_0
    return-void
.end method
