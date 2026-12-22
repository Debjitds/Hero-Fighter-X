.class Lcom/jirbo/adcolony/n$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:I

.field d:I

.field e:I

.field f:I

.field g:I

.field h:I

.field i:Z

.field j:Z

.field k:Z

.field l:Z

.field m:Z

.field n:Z

.field o:Z

.field p:Lcom/jirbo/adcolony/n$n;

.field q:Lcom/jirbo/adcolony/n$x;

.field r:Lcom/jirbo/adcolony/n$m;

.field s:Lcom/jirbo/adcolony/n$c;

.field t:Lcom/jirbo/adcolony/n$b;

.field u:Lcom/jirbo/adcolony/n$h;

.field v:Lcom/jirbo/adcolony/n$aa;

.field w:Lcom/jirbo/adcolony/n$p;

.field x:Lcom/jirbo/adcolony/n$y;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a()Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$m;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$c;->a:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$c;->a()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$p;->a:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$p;->a()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$h;->d:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$h;->a()Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$aa;->a()Z

    move-result v0

    if-nez v0, :cond_4

    return v1

    :cond_4
    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$y;->a()Z

    move-result v0

    if-nez v0, :cond_5

    return v1

    :cond_5
    const/4 v0, 0x1

    return v0
.end method

.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "uuid"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->a:Ljava/lang/String;

    const-string v1, "title"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->b:Ljava/lang/String;

    const-string v1, "ad_campaign_id"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$a;->c:I

    const-string v1, "ad_id"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$a;->d:I

    const-string v1, "ad_group_id"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$a;->e:I

    const-string v1, "cpcv_bid"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$a;->f:I

    const-string v1, "net_earnings"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$a;->g:I

    const-string v1, "expires"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$a;->h:I

    const-string v1, "enable_in_app_store"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$a;->i:Z

    const-string v1, "video_events_on_replays"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$a;->j:Z

    const-string v1, "test_ad"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$a;->k:Z

    const-string v1, "fullscreen"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$a;->l:Z

    const-string v1, "house_ad"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$a;->m:Z

    const-string v1, "contracted"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$a;->n:Z

    new-instance v1, Lcom/jirbo/adcolony/n$n;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$n;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->p:Lcom/jirbo/adcolony/n$n;

    const-string v2, "limits"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$n;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    new-instance v1, Lcom/jirbo/adcolony/n$x;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$x;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->q:Lcom/jirbo/adcolony/n$x;

    const-string v2, "third_party_tracking"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$x;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    new-instance v1, Lcom/jirbo/adcolony/n$m;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$m;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    const-string v2, "in_app_browser"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$m;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    :cond_3
    new-instance v1, Lcom/jirbo/adcolony/n$p;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$p;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    const-string v2, "native"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$p;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_4

    return v0

    :cond_4
    new-instance v1, Lcom/jirbo/adcolony/n$c;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$c;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    const-string v2, "v4vc"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$c;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_5

    return v0

    :cond_5
    new-instance v1, Lcom/jirbo/adcolony/n$b;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$b;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->t:Lcom/jirbo/adcolony/n$b;

    const-string v2, "ad_tracking"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$b;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_6

    return v0

    :cond_6
    new-instance v1, Lcom/jirbo/adcolony/n$h;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$h;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    const-string v2, "companion_ad"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$h;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_7

    return v0

    :cond_7
    new-instance v1, Lcom/jirbo/adcolony/n$aa;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$aa;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    const-string v2, "video"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/n$aa;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_8

    return v0

    :cond_8
    new-instance v1, Lcom/jirbo/adcolony/n$y;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$y;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    const-string v2, "v4iap"

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/n$y;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result p1

    if-nez p1, :cond_9

    return v0

    :cond_9
    const/4 p1, 0x1

    return p1
.end method

.method b()V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$c;->b()V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$m;->b()V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$p;->b()V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$h;->b()V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$aa;->c()V

    return-void
.end method
