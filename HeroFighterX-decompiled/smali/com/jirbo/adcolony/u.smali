.class Lcom/jirbo/adcolony/u;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/jirbo/adcolony/ADCDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/u$a;
    }
.end annotation


# instance fields
.field a:Lcom/jirbo/adcolony/d;

.field b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/u$a;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/u$a;",
            ">;"
        }
    .end annotation
.end field

.field d:I

.field e:Z


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/u;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/u;->d:I

    iput-boolean v0, p0, Lcom/jirbo/adcolony/u;->e:Z

    iput-object p1, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/u;->b()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/u;->d:I

    return-void
.end method

.method a(DLcom/jirbo/adcolony/AdColonyAd;)V
    .locals 6

    iget-wide v0, p3, Lcom/jirbo/adcolony/AdColonyAd;->n:D

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    return-void

    :cond_0
    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    const-string v4, "native"

    cmpg-double v5, v0, v2

    if-gez v5, :cond_2

    cmpl-double v5, p1, v2

    if-ltz v5, :cond_2

    iget-object v2, p3, Lcom/jirbo/adcolony/AdColonyAd;->g:Ljava/lang/String;

    invoke-static {v2}, Lcom/jirbo/adcolony/AdColony;->isZoneV4VC(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p3, Lcom/jirbo/adcolony/AdColonyAd;->k:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "native_first_quartile"

    goto :goto_0

    :cond_1
    const-string v2, "first_quartile"

    :goto_0
    invoke-virtual {p0, v2, p3}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_2
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v5, v0, v2

    if-gez v5, :cond_4

    cmpl-double v5, p1, v2

    if-ltz v5, :cond_4

    iget-object v2, p3, Lcom/jirbo/adcolony/AdColonyAd;->g:Ljava/lang/String;

    invoke-static {v2}, Lcom/jirbo/adcolony/AdColony;->isZoneV4VC(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p3, Lcom/jirbo/adcolony/AdColonyAd;->k:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "native_midpoint"

    goto :goto_1

    :cond_3
    const-string v2, "midpoint"

    :goto_1
    invoke-virtual {p0, v2, p3}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_4
    const-wide/high16 v2, 0x3fe8000000000000L    # 0.75

    cmpg-double v5, v0, v2

    if-gez v5, :cond_6

    cmpl-double v5, p1, v2

    if-ltz v5, :cond_6

    iget-object v2, p3, Lcom/jirbo/adcolony/AdColonyAd;->g:Ljava/lang/String;

    invoke-static {v2}, Lcom/jirbo/adcolony/AdColony;->isZoneV4VC(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, p3, Lcom/jirbo/adcolony/AdColonyAd;->k:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "native_third_quartile"

    goto :goto_2

    :cond_5
    const-string v2, "third_quartile"

    :goto_2
    invoke-virtual {p0, v2, p3}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_6
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-double v5, v0, v2

    if-gez v5, :cond_7

    cmpl-double v0, p1, v2

    if-ltz v0, :cond_7

    iget-object v0, p3, Lcom/jirbo/adcolony/AdColonyAd;->k:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Tracking ad event - complete"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    iget-boolean v1, p3, Lcom/jirbo/adcolony/AdColonyAd;->r:Z

    const-string v2, "ad_slot"

    iget-object v1, p3, Lcom/jirbo/adcolony/AdColonyAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v1, v1, Lcom/jirbo/adcolony/ag;->d:I

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    const-string v1, "replay"

    iget-boolean v2, p3, Lcom/jirbo/adcolony/AdColonyAd;->s:Z

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    const-string v1, "complete"

    invoke-virtual {p0, v1, v0, p3}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_7
    iput-wide p1, p3, Lcom/jirbo/adcolony/AdColonyAd;->n:D

    return-void
.end method

.method a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->k:Lcom/jirbo/adcolony/n$f;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/jirbo/adcolony/n$f;->h:Lcom/jirbo/adcolony/ADCData$g;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)V

    :cond_0
    iget-object p2, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object p2, p2, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object p2, p2, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$e;->l:Lcom/jirbo/adcolony/n$w;

    if-eqz p2, :cond_1

    iget-object p2, p2, Lcom/jirbo/adcolony/n$w;->d:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_1
    return-void
.end method

.method a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 2

    if-nez p1, :cond_0

    sget-object p2, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string p3, "No such event type:"

    invoke-virtual {p2, p3}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void

    :cond_0
    const-string v0, "start"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "native_start"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget v1, v0, Lcom/jirbo/adcolony/v;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/jirbo/adcolony/v;->i:I

    :cond_2
    if-nez p2, :cond_3

    new-instance p2, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p2}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v0, "replay"

    iget-boolean v1, p3, Lcom/jirbo/adcolony/AdColonyAd;->s:Z

    invoke-virtual {p2, v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    :cond_3
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget v0, v0, Lcom/jirbo/adcolony/v;->i:I

    const-string v1, "s_imp_count"

    invoke-virtual {p2, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v0, p3, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->t:Lcom/jirbo/adcolony/n$b;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    iget-object p2, p3, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$a;->q:Lcom/jirbo/adcolony/n$x;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$x;->C:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method a(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/n$ae;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Ad request for zone "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/n$ae;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v0, p1, Lcom/jirbo/adcolony/n$ab;->h:Lcom/jirbo/adcolony/n$ac;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/jirbo/adcolony/n$ab;->h:Lcom/jirbo/adcolony/n$ac;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ac;->a:Ljava/lang/String;

    if-eqz v0, :cond_2

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    sget v1, Lcom/jirbo/adcolony/a;->ac:I

    const-string v2, "request_denied"

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    const-string v1, "request_denied_reason"

    sget v2, Lcom/jirbo/adcolony/a;->ac:I

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v1, p1, Lcom/jirbo/adcolony/n$ab;->h:Lcom/jirbo/adcolony/n$ac;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$ac;->a:Ljava/lang/String;

    const-string v2, "request"

    invoke-virtual {p0, v2, v1, v0, p2}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    sget-object p2, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v0, "Tracking ad request - URL : "

    invoke-virtual {p2, v0}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p2

    iget-object p1, p1, Lcom/jirbo/adcolony/n$ab;->h:Lcom/jirbo/adcolony/n$ac;

    iget-object p1, p1, Lcom/jirbo/adcolony/n$ac;->a:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :cond_2
    :goto_1
    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 2

    if-eqz p2, :cond_4

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    if-nez p3, :cond_1

    new-instance p3, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p3}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    :cond_1
    invoke-static {}, Lcom/jirbo/adcolony/ab;->b()Ljava/lang/String;

    move-result-object v0

    if-eqz p4, :cond_2

    const-string v1, "asi"

    iget-object p4, p4, Lcom/jirbo/adcolony/AdColonyAd;->l:Ljava/lang/String;

    invoke-virtual {p3, v1, p4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object p4, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object p4, p4, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-object p4, p4, Lcom/jirbo/adcolony/v;->j:Ljava/lang/String;

    const-string v1, "sid"

    invoke-virtual {p3, v1, p4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p4, "guid"

    invoke-virtual {p3, p4, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "DUBu6wJ27y6xs7VWmNDw67DD"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/jirbo/adcolony/ab;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "guid_key"

    invoke-virtual {p3, v0, p4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p4, Lcom/jirbo/adcolony/u$a;

    invoke-direct {p4}, Lcom/jirbo/adcolony/u$a;-><init>()V

    iput-object p1, p4, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    iput-object p2, p4, Lcom/jirbo/adcolony/u$a;->b:Ljava/lang/String;

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "EVENT ---------------------------"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "EVENT - TYPE = "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "EVENT - URL  = "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p3}, Lcom/jirbo/adcolony/ADCData$g;->q()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p4, Lcom/jirbo/adcolony/u$a;->c:Ljava/lang/String;

    const-string p2, "reward_v4vc"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "v4vc_name"

    invoke-virtual {p3, p1}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p4, Lcom/jirbo/adcolony/u$a;->d:Ljava/lang/String;

    const-string p1, "v4vc_amount"

    invoke-virtual {p3, p1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result p1

    iput p1, p4, Lcom/jirbo/adcolony/u$a;->h:I

    :cond_3
    iget-object p1, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jirbo/adcolony/u;->e:Z

    sput-boolean p1, Lcom/jirbo/adcolony/a;->r:Z

    :cond_4
    :goto_0
    return-void
.end method

.method a(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v3, Lcom/jirbo/adcolony/u$a;

    invoke-direct {v3}, Lcom/jirbo/adcolony/u$a;-><init>()V

    iput-object p1, v3, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    iput-object v1, v3, Lcom/jirbo/adcolony/u$a;->b:Ljava/lang/String;

    iput-boolean v2, v3, Lcom/jirbo/adcolony/u$a;->k:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iput-boolean v2, p0, Lcom/jirbo/adcolony/u;->e:Z

    sput-boolean v2, Lcom/jirbo/adcolony/a;->r:Z

    :cond_2
    :goto_1
    return-void
.end method

.method b()V
    .locals 6

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    new-instance v0, Lcom/jirbo/adcolony/f;

    const-string v1, "tracking_info.txt"

    invoke-direct {v0, v1}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->c(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCData$c;->i()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$c;->b(I)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v2

    new-instance v3, Lcom/jirbo/adcolony/u$a;

    invoke-direct {v3}, Lcom/jirbo/adcolony/u$a;-><init>()V

    const-string v4, "type"

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    const-string v4, "url"

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/jirbo/adcolony/u$a;->b:Ljava/lang/String;

    const-string v4, "payload"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/jirbo/adcolony/u$a;->c:Ljava/lang/String;

    const-string v4, "attempts"

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/jirbo/adcolony/u$a;->f:I

    const-string v4, "third_party"

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v3, Lcom/jirbo/adcolony/u$a;->k:Z

    iget-object v4, v3, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    const-string v5, "v4vc_callback"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, v3, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    const-string v5, "reward_v4vc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    const-string v4, "v4vc_name"

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/jirbo/adcolony/u$a;->d:Ljava/lang/String;

    const-string v4, "v4vc_amount"

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/jirbo/adcolony/u$a;->h:I

    :cond_1
    iget-object v2, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Loaded "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(I)Lcom/jirbo/adcolony/l;

    move-result-object v0

    const-string v1, " events"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void
.end method

.method b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    return-void
.end method

.method c()V
    .locals 6

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->c:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    new-instance v0, Lcom/jirbo/adcolony/ADCData$c;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$c;-><init>()V

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/jirbo/adcolony/u;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    iget-object v2, p0, Lcom/jirbo/adcolony/u;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jirbo/adcolony/u$a;

    iget-boolean v3, v2, Lcom/jirbo/adcolony/u$a;->i:Z

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v3}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v4, "type"

    iget-object v5, v2, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "url"

    iget-object v5, v2, Lcom/jirbo/adcolony/u$a;->b:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, v2, Lcom/jirbo/adcolony/u$a;->c:Ljava/lang/String;

    if-eqz v4, :cond_0

    const-string v4, "payload"

    iget-object v5, v2, Lcom/jirbo/adcolony/u$a;->c:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v4, "attempts"

    iget v5, v2, Lcom/jirbo/adcolony/u$a;->f:I

    invoke-virtual {v3, v4, v5}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v4, v2, Lcom/jirbo/adcolony/u$a;->d:Ljava/lang/String;

    if-eqz v4, :cond_1

    const-string v4, "v4vc_name"

    iget-object v5, v2, Lcom/jirbo/adcolony/u$a;->d:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "v4vc_amount"

    iget v5, v2, Lcom/jirbo/adcolony/u$a;->h:I

    invoke-virtual {v3, v4, v5}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    :cond_1
    iget-boolean v2, v2, Lcom/jirbo/adcolony/u$a;->k:Z

    if-eqz v2, :cond_2

    const-string v2, "third_party"

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    :cond_2
    invoke-virtual {v0, v3}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lcom/jirbo/adcolony/u;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    sget-object v1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v2, "Saving tracking_info ("

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v1

    iget-object v2, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->a(I)Lcom/jirbo/adcolony/l;

    move-result-object v1

    const-string v2, " events)"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v1, Lcom/jirbo/adcolony/f;

    const-string v2, "tracking_info.txt"

    invoke-direct {v1, v2}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$c;)V

    return-void
.end method

.method d()V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/u;->e:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/u;->e:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/u;->c()V

    :cond_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/u;->e()V

    return-void
.end method

.method e()V
    .locals 8

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/jirbo/adcolony/q;->c()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    const/4 v3, 0x0

    :goto_1
    iget-object v4, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    iget-object v4, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jirbo/adcolony/u$a;

    iget-wide v5, v4, Lcom/jirbo/adcolony/u$a;->e:D

    cmpg-double v7, v5, v0

    if-gez v7, :cond_5

    iget-boolean v5, v4, Lcom/jirbo/adcolony/u$a;->j:Z

    if-nez v5, :cond_5

    iget v5, p0, Lcom/jirbo/adcolony/u;->d:I

    const/4 v6, 0x5

    if-eq v5, v6, :cond_6

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/jirbo/adcolony/u;->d:I

    iput-boolean v2, v4, Lcom/jirbo/adcolony/u$a;->j:Z

    iget-object v5, v4, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    const-string v6, "v4vc_callback"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    sget-object v5, Lcom/jirbo/adcolony/a;->Y:Ljava/util/ArrayList;

    iget-object v6, v4, Lcom/jirbo/adcolony/u$a;->b:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    new-instance v5, Lcom/jirbo/adcolony/ADCDownload;

    iget-object v6, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object v7, v4, Lcom/jirbo/adcolony/u$a;->b:Ljava/lang/String;

    invoke-direct {v5, v6, v7, p0}, Lcom/jirbo/adcolony/ADCDownload;-><init>(Lcom/jirbo/adcolony/d;Ljava/lang/String;Lcom/jirbo/adcolony/ADCDownload$Listener;)V

    invoke-virtual {v5, v4}, Lcom/jirbo/adcolony/ADCDownload;->a(Ljava/lang/Object;)Lcom/jirbo/adcolony/ADCDownload;

    move-result-object v5

    iget-boolean v6, v4, Lcom/jirbo/adcolony/u$a;->k:Z

    if-eqz v6, :cond_3

    iput-boolean v2, v5, Lcom/jirbo/adcolony/ADCDownload;->h:Z

    :cond_3
    iget-object v6, v4, Lcom/jirbo/adcolony/u$a;->c:Ljava/lang/String;

    if-eqz v6, :cond_4

    const-string v6, "application/json"

    iget-object v7, v4, Lcom/jirbo/adcolony/u$a;->c:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lcom/jirbo/adcolony/ADCDownload;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/jirbo/adcolony/ADCDownload;

    :cond_4
    sget-object v6, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v7, "Submitting \'"

    invoke-virtual {v6, v7}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v6

    iget-object v4, v4, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    invoke-virtual {v6, v4}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    const-string v6, "\' event."

    invoke-virtual {v4, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {v5}, Lcom/jirbo/adcolony/ADCDownload;->b()V

    sput-boolean v2, Lcom/jirbo/adcolony/a;->r:Z

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    return-void
.end method

.method public on_download_finished(Lcom/jirbo/adcolony/ADCDownload;)V
    .locals 10

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->r:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/u;->e:Z

    iget v1, p0, Lcom/jirbo/adcolony/u;->d:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/jirbo/adcolony/u;->d:I

    iget-object v1, p1, Lcom/jirbo/adcolony/ADCDownload;->e:Ljava/lang/Object;

    check-cast v1, Lcom/jirbo/adcolony/u$a;

    sget-object v2, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v3, "on_download_finished - event.type = "

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v2

    iget-object v3, v1, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/jirbo/adcolony/u$a;->j:Z

    iget-boolean v3, p1, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    const-string v4, "v4vc_callback"

    if-eqz v3, :cond_5

    iget-object v5, v1, Lcom/jirbo/adcolony/u$a;->c:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v3, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    invoke-static {v3}, Lcom/jirbo/adcolony/k;->b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v3

    if-eqz v3, :cond_4

    const-string v5, "status"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "success"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v6, v1, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    const-string v7, "reward_v4vc"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "v4vc_status"

    invoke-virtual {v3, v6}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v3, v4}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    new-instance v6, Lcom/jirbo/adcolony/u$a;

    invoke-direct {v6}, Lcom/jirbo/adcolony/u$a;-><init>()V

    iput-object v4, v6, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    iput-object v3, v6, Lcom/jirbo/adcolony/u$a;->b:Ljava/lang/String;

    iget-object v3, v1, Lcom/jirbo/adcolony/u$a;->d:Ljava/lang/String;

    iput-object v3, v6, Lcom/jirbo/adcolony/u$a;->d:Ljava/lang/String;

    iget v3, v1, Lcom/jirbo/adcolony/u$a;->h:I

    iput v3, v6, Lcom/jirbo/adcolony/u$a;->h:I

    iget-object v3, p0, Lcom/jirbo/adcolony/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    sget-object v3, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    if-eqz v3, :cond_1

    sget-object v3, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    iput-boolean v0, v3, Lcom/jirbo/adcolony/ADCVideo;->o:Z

    :cond_1
    sget-object v3, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "Client-side V4VC success"

    goto :goto_0

    :cond_2
    sget-object v3, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "Client-side V4VC failure"

    :goto_0
    invoke-virtual {v3, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :cond_3
    :goto_1
    move v3, v5

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    :cond_5
    :goto_2
    const-string v5, ""

    if-eqz v3, :cond_a

    iget-object v6, v1, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    sget-object v6, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v7, "v4vc_callback response:"

    invoke-virtual {v6, v7}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    move-result-object v6

    iget-object v7, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v6, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    const-string v7, "vc_success"

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_7

    sget-object p1, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    if-eqz p1, :cond_6

    sget-object p1, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    iput-boolean v0, p1, Lcom/jirbo/adcolony/ADCVideo;->o:Z

    :cond_6
    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "v4vc_callback success"

    invoke-virtual {p1, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object p1, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object v6, v1, Lcom/jirbo/adcolony/u$a;->d:Ljava/lang/String;

    iget v7, v1, Lcom/jirbo/adcolony/u$a;->h:I

    invoke-virtual {p1, v0, v6, v7}, Lcom/jirbo/adcolony/d;->a(ZLjava/lang/String;I)V

    goto :goto_4

    :cond_7
    iget-object v6, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    const-string v8, "vc_decline"

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    const-string v8, "Server-side V4VC failure: "

    if-ne v6, v7, :cond_9

    iget-object v6, p1, Lcom/jirbo/adcolony/ADCDownload;->n:Ljava/lang/String;

    const-string v9, "vc_noreward"

    invoke-virtual {v6, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-eq v6, v7, :cond_8

    goto :goto_3

    :cond_8
    sget-object v3, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    invoke-virtual {v3, v8}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v3

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v3, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 v3, 0x0

    goto :goto_4

    :cond_9
    :goto_3
    sget-object v6, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    invoke-virtual {v6, v8}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v6

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCDownload;->c:Ljava/lang/String;

    invoke-virtual {v6, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v6, "v4vc_callback declined"

    invoke-virtual {p1, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object p1, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    invoke-virtual {p1, v2, v5, v2}, Lcom/jirbo/adcolony/d;->a(ZLjava/lang/String;I)V

    :cond_a
    :goto_4
    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    if-eqz v3, :cond_b

    const-string v2, "Event submission SUCCESS for type: "

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    iget-object v2, v1, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iput-boolean v0, v1, Lcom/jirbo/adcolony/u$a;->i:Z

    goto :goto_6

    :cond_b
    const-string v3, "Event submission FAILED for type: "

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    iget-object v3, v1, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    const-string v3, " on try "

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    iget v3, v1, Lcom/jirbo/adcolony/u$a;->f:I

    add-int/2addr v3, v0

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/l;->b(I)Lcom/jirbo/adcolony/l;

    iget p1, v1, Lcom/jirbo/adcolony/u$a;->f:I

    add-int/2addr p1, v0

    iput p1, v1, Lcom/jirbo/adcolony/u$a;->f:I

    iget p1, v1, Lcom/jirbo/adcolony/u$a;->f:I

    const/16 v3, 0x18

    if-lt p1, v3, :cond_c

    sget-object p1, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string v3, "Discarding event after 24 attempts to report."

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iput-boolean v0, v1, Lcom/jirbo/adcolony/u$a;->i:Z

    iget-object p1, v1, Lcom/jirbo/adcolony/u$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    invoke-virtual {p1, v2, v5, v2}, Lcom/jirbo/adcolony/d;->a(ZLjava/lang/String;I)V

    goto :goto_6

    :cond_c
    iget p1, v1, Lcom/jirbo/adcolony/u$a;->g:I

    if-lez p1, :cond_d

    iget p1, v1, Lcom/jirbo/adcolony/u$a;->g:I

    mul-int/lit8 p1, p1, 0x3

    goto :goto_5

    :cond_d
    const/16 p1, 0x14

    :goto_5
    const/16 v0, 0x2710

    if-le p1, v0, :cond_e

    const/16 p1, 0x2710

    :cond_e
    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v2, "Retrying in "

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/l;->a(I)Lcom/jirbo/adcolony/l;

    move-result-object v0

    const-string v2, " seconds (attempt "

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget v2, v1, Lcom/jirbo/adcolony/u$a;->f:I

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/l;->a(I)Lcom/jirbo/adcolony/l;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iput p1, v1, Lcom/jirbo/adcolony/u$a;->g:I

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v2

    int-to-double v4, p1

    add-double/2addr v2, v4

    iput-wide v2, v1, Lcom/jirbo/adcolony/u$a;->e:D

    :cond_f
    :goto_6
    iget-object p1, p0, Lcom/jirbo/adcolony/u;->a:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    iget-boolean p1, p1, Lcom/jirbo/adcolony/v;->b:Z

    if-nez p1, :cond_10

    invoke-virtual {p0}, Lcom/jirbo/adcolony/u;->c()V

    :cond_10
    return-void
.end method
