.class Lcom/jirbo/adcolony/n$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation


# instance fields
.field a:Z

.field b:Lcom/jirbo/adcolony/n$u;

.field c:Lcom/jirbo/adcolony/n$s;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a()Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$u;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/n$c;->c:Lcom/jirbo/adcolony/n$s;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$s;->a()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "enabled"

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/n$c;->a:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    return v2

    :cond_1
    new-instance v1, Lcom/jirbo/adcolony/n$u;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$u;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    const-string v3, "pre_popup"

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/n$u;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    new-instance v1, Lcom/jirbo/adcolony/n$s;

    invoke-direct {v1}, Lcom/jirbo/adcolony/n$s;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/n$c;->c:Lcom/jirbo/adcolony/n$s;

    const-string v3, "post_popup"

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/n$s;->a(Lcom/jirbo/adcolony/ADCData$g;)Z

    move-result p1

    if-nez p1, :cond_3

    return v0

    :cond_3
    return v2
.end method

.method b()V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/n$c;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$u;->b()V

    iget-object v0, p0, Lcom/jirbo/adcolony/n$c;->c:Lcom/jirbo/adcolony/n$s;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$s;->b()V

    return-void
.end method
