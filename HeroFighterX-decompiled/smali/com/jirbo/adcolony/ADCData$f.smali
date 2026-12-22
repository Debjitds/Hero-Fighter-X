.class Lcom/jirbo/adcolony/ADCData$f;
.super Lcom/jirbo/adcolony/ADCData$i;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/ADCData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "f"
.end annotation


# instance fields
.field a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/jirbo/adcolony/ADCData$i;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCData$f;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a(Lcom/jirbo/adcolony/af;)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$f;->a:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/ADCData$f;->a(Lcom/jirbo/adcolony/af;Ljava/lang/String;)V

    return-void
.end method

.method b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$f;->a:Ljava/lang/String;

    return-object v0
.end method

.method d()D
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$f;->a:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method e()I
    .locals 2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$f;->d()D

    move-result-wide v0

    double-to-int v0, v0

    return v0
.end method

.method k()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method l()Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCData$f;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "yes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
