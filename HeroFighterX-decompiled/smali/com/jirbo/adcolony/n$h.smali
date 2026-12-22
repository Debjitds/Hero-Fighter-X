.class Lcom/jirbo/adcolony/n$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "h"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:I

.field c:I

.field d:Z

.field e:Z

.field f:Z

.field g:D

.field h:Lcom/jirbo/adcolony/n$v;

.field i:Lcom/jirbo/adcolony/n$j;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a()Z
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$j;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$j;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$h;->d:Z

    const/4 v2, 0x1

    if-nez v0, :cond_1

    return v2

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/n$h;->h:Lcom/jirbo/adcolony/n$v;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$v;->a()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$j;->a()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "enabled"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$h;->d:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    return v2

    :cond_1
    const-string v1, "uuid"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/n$h;->a:Ljava/lang/String;

    const-string v1, "ad_id"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$h;->b:I

    const-string v1, "ad_campaign_id"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/n$h;->c:I

    const-string v1, "dissolve"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$h;->e:Z

    const-string v1, "enable_in_app_store"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$h;->f:Z

    const-string v1, "dissolve_delay"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->f(Ljava/lang/String;)D

    move-result-wide v3

    iput-wide v3, p0, Lcom/jirbo/adcolony/n$h;->g:D

    new-instance v1, Lcom/jirbo/adcolony/n$v;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$v;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$h;->h:Lcom/jirbo/adcolony/n$v;

    const-string v3, "static"

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/n$v;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    new-instance v1, Lcom/jirbo/adcolony/n$j;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$j;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    const-string v3, "html5"

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/n$j;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result p1

    if-nez p1, :cond_3

    return v0

    :cond_3
    return v2
.end method

.method b()V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$h;->d:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/n$h;->h:Lcom/jirbo/adcolony/n$v;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$v;->b()V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$j;->b()V

    return-void
.end method
