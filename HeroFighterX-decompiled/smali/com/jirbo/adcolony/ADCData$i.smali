.class Lcom/jirbo/adcolony/ADCData$i;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/ADCData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "i"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(Lcom/jirbo/adcolony/af;)V
    .locals 0

    return-void
.end method

.method a(Lcom/jirbo/adcolony/af;Ljava/lang/String;)V
    .locals 8

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x22

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/af;->b(C)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_9

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xc

    if-eq v4, v5, :cond_7

    const/16 v5, 0xd

    if-eq v4, v5, :cond_6

    if-eq v4, v0, :cond_5

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_4

    const/16 v5, 0x5c

    if-eq v4, v5, :cond_3

    packed-switch v4, :pswitch_data_0

    const/16 v5, 0x20

    if-lt v4, v5, :cond_1

    const/16 v5, 0x7e

    if-gt v4, v5, :cond_1

    invoke-virtual {p1, v4}, Lcom/jirbo/adcolony/af;->b(C)V

    goto :goto_4

    :cond_1
    const-string v5, "\\u"

    invoke-virtual {p1, v5}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x4

    if-ge v5, v6, :cond_8

    shr-int/lit8 v7, v4, 0xc

    and-int/lit8 v7, v7, 0xf

    shl-int/2addr v4, v6

    const/16 v6, 0x9

    if-gt v7, v6, :cond_2

    int-to-long v6, v7

    invoke-virtual {p1, v6, v7}, Lcom/jirbo/adcolony/af;->a(J)V

    goto :goto_2

    :cond_2
    add-int/lit8 v7, v7, 0x57

    int-to-char v6, v7

    invoke-virtual {p1, v6}, Lcom/jirbo/adcolony/af;->b(C)V

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :pswitch_0
    const-string v4, "\\n"

    goto :goto_3

    :pswitch_1
    const-string v4, "\\t"

    goto :goto_3

    :pswitch_2
    const-string v4, "\\b"

    :goto_3
    invoke-virtual {p1, v4}, Lcom/jirbo/adcolony/af;->a(Ljava/lang/String;)V

    goto :goto_4

    :cond_3
    const-string v4, "\\\\"

    goto :goto_3

    :cond_4
    const-string v4, "\\/"

    goto :goto_3

    :cond_5
    const-string v4, "\\\""

    goto :goto_3

    :cond_6
    const-string v4, "\\r"

    goto :goto_3

    :cond_7
    const-string v4, "\\f"

    goto :goto_3

    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_9
    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/af;->b(C)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method a()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method b()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->q()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method b_()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method c()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method c_()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method d()D
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method e()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method f()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method g()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method h()Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method k()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method l()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method m()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method n()Lcom/jirbo/adcolony/ADCData$g;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method p()Z
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->b_()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->c()Z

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

.method q()Ljava/lang/String;
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/z;

    invoke-direct {v0}, Lcom/jirbo/adcolony/z;-><init>()V

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ADCData$i;->a(Lcom/jirbo/adcolony/af;)V

    invoke-virtual {v0}, Lcom/jirbo/adcolony/z;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->q()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
