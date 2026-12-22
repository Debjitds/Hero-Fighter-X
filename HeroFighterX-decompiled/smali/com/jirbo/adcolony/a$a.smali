.class Lcom/jirbo/adcolony/a$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:Lcom/jirbo/adcolony/AdColonyAd;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 0

    if-nez p1, :cond_0

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    :cond_0
    iput-object p1, p0, Lcom/jirbo/adcolony/a$a;->a:Lcom/jirbo/adcolony/AdColonyAd;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/a$a;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/a$a;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public b(Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 0

    if-nez p1, :cond_0

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    :cond_0
    iput-object p1, p0, Lcom/jirbo/adcolony/a$a;->a:Lcom/jirbo/adcolony/AdColonyAd;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/a$a;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/a$a;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eqz p1, :cond_6

    if-eq p1, v0, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance p1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ADCVideo;->k:Z

    const-string v1, "html5_endcard_loading_started"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    :cond_1
    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ADCVideo;->l:Z

    const-string v1, "html5_endcard_loading_finished"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    :cond_2
    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-wide v0, v0, Lcom/jirbo/adcolony/ADCVideo;->p:D

    const-string v2, "html5_endcard_loading_time"

    invoke-virtual {p1, v2, v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    :cond_3
    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ADCVideo;->m:Z

    const-string v1, "html5_endcard_loading_timeout"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    :cond_4
    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-wide v0, v0, Lcom/jirbo/adcolony/ADCVideo;->q:D

    const-wide v2, 0x40ed4c0000000000L    # 60000.0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_5

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-wide v0, v0, Lcom/jirbo/adcolony/ADCVideo;->q:D

    const-string v2, "endcard_time_spent"

    invoke-virtual {p1, v2, v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    :cond_5
    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ADCVideo;->n:Z

    const-string v1, "endcard_dissolved"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    const-string v0, "replay"

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->e:Z

    invoke-virtual {p1, v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    sget-object v0, Lcom/jirbo/adcolony/a;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ADCVideo;->o:Z

    const-string v1, "reward"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v1, "continue"

    iget-object v2, p0, Lcom/jirbo/adcolony/a$a;->a:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {v0, v1, p1, v2}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/b;->e()V

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    if-eqz p1, :cond_7

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    const/4 v0, 0x4

    :goto_0
    iput v0, p1, Lcom/jirbo/adcolony/AdColonyAd;->f:I

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyAd;->a()V

    return-void

    :cond_6
    const-string p1, "skip"

    iget-object v1, p0, Lcom/jirbo/adcolony/a$a;->a:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-static {p1, v1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    if-eqz p1, :cond_7

    sget-object p1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    goto :goto_0

    :cond_7
    :goto_1
    return-void
.end method
