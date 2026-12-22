.class Lcom/jirbo/adcolony/ag;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field a:Ljava/lang/String;

.field b:I

.field c:I

.field d:I


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/jirbo/adcolony/ag;->a:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/ag;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a()Lcom/jirbo/adcolony/ADCData$g;
    .locals 3

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v1, "uuid"

    iget-object v2, p0, Lcom/jirbo/adcolony/ag;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "skipped_plays"

    iget v2, p0, Lcom/jirbo/adcolony/ag;->b:I

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    const-string v1, "play_order_index"

    iget v2, p0, Lcom/jirbo/adcolony/ag;->c:I

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    return-object v0
.end method

.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const-string v0, "uuid"

    const-string v1, "error"

    invoke-virtual {p1, v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/ag;->a:Ljava/lang/String;

    const-string v0, "skipped_plays"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/jirbo/adcolony/ag;->b:I

    const-string v0, "play_order_index"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/jirbo/adcolony/ag;->c:I

    const/4 p1, 0x1

    return p1
.end method
