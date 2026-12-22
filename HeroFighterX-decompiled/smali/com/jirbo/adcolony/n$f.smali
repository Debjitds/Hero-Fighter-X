.class Lcom/jirbo/adcolony/n$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "f"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;

.field h:Lcom/jirbo/adcolony/ADCData$g;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 9

    const/4 v0, 0x1

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v1, "update"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/jirbo/adcolony/n$f;->a:Ljava/lang/String;

    const-string v3, "install"

    invoke-virtual {p1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/jirbo/adcolony/n$f;->b:Ljava/lang/String;

    const-string v4, "dynamic_interests"

    invoke-virtual {p1, v4, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/jirbo/adcolony/n$f;->c:Ljava/lang/String;

    const-string v5, "user_meta_data"

    invoke-virtual {p1, v5, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/jirbo/adcolony/n$f;->d:Ljava/lang/String;

    const-string v6, "in_app_purchase"

    invoke-virtual {p1, v6, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/jirbo/adcolony/n$f;->e:Ljava/lang/String;

    const-string v7, "session_end"

    invoke-virtual {p1, v7, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/jirbo/adcolony/n$f;->g:Ljava/lang/String;

    const-string v8, "session_start"

    invoke-virtual {p1, v8, v2}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/n$f;->f:Ljava/lang/String;

    new-instance p1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/n$f;->a:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$f;->b:Ljava/lang/String;

    invoke-virtual {p1, v3, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$f;->c:Ljava/lang/String;

    invoke-virtual {p1, v4, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$f;->d:Ljava/lang/String;

    invoke-virtual {p1, v5, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$f;->e:Ljava/lang/String;

    invoke-virtual {p1, v6, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$f;->g:Ljava/lang/String;

    invoke-virtual {p1, v7, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/n$f;->f:Ljava/lang/String;

    invoke-virtual {p1, v8, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/jirbo/adcolony/f;

    const-string v1, "iap_cache.txt"

    invoke-direct {p1, v1}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/jirbo/adcolony/k;->c(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCData$c;->i()I

    move-result v3

    if-ge v2, v3, :cond_1

    new-instance v3, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v3}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$c;->a(ILcom/jirbo/adcolony/ADCData$g;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v3

    sget-object v4, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v4, v4, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    invoke-virtual {v4, v6, v3}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/jirbo/adcolony/f;->c()V

    sget-object p1, Lcom/jirbo/adcolony/a;->Z:Lcom/jirbo/adcolony/ADCData$c;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCData$c;->j()V

    :cond_2
    sput-boolean v0, Lcom/jirbo/adcolony/a;->F:Z

    :goto_1
    return v0
.end method
