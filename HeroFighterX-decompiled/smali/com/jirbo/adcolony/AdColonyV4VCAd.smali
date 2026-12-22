.class public final Lcom/jirbo/adcolony/AdColonyV4VCAd;
.super Lcom/jirbo/adcolony/AdColonyAd;


# instance fields
.field v:Lcom/jirbo/adcolony/AdColonyAdListener;

.field w:Z

.field x:Z

.field y:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/jirbo/adcolony/AdColonyAd;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->w:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->x:Z

    sput-boolean v0, Lcom/jirbo/adcolony/a;->u:Z

    invoke-static {}, Lcom/jirbo/adcolony/a;->e()V

    const-string v1, "v4vc"

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->j:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->y:Z

    const-string v0, "fullscreen"

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->k:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/ab;->b()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->l:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/AdColonyAd;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->w:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->x:Z

    invoke-static {}, Lcom/jirbo/adcolony/a;->e()V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->g:Ljava/lang/String;

    const-string p1, "v4vc"

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->j:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->y:Z

    const-string p1, "fullscreen"

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->k:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/ab;->b()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    iget v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->f:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->x:Z

    if-eqz v0, :cond_0

    const-string v0, "Result"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->a(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdAttemptFinished(Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_1
    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->u:Z

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->B:Z

    if-nez v0, :cond_3

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    sget-object v1, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_3
    const/4 v0, 0x0

    sput-object v0, Lcom/jirbo/adcolony/a;->K:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->x:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->v:Z

    :cond_4
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRewardName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRewardAmount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Confirmation"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lcom/jirbo/adcolony/ac;

    invoke-direct {p1, v0, p0}, Lcom/jirbo/adcolony/ac;-><init>(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyV4VCAd;)V

    :goto_0
    sput-object p1, Lcom/jirbo/adcolony/a;->I:Lcom/jirbo/adcolony/h;

    return-void

    :cond_0
    new-instance p1, Lcom/jirbo/adcolony/ad;

    invoke-direct {p1, v0, p0}, Lcom/jirbo/adcolony/ad;-><init>(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyV4VCAd;)V

    goto :goto_0
.end method

.method a(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method b()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method c(Z)V
    .locals 1

    const/4 v0, 0x4

    if-eqz p1, :cond_2

    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {p1, p0}, Lcom/jirbo/adcolony/d;->b(Lcom/jirbo/adcolony/AdColonyV4VCAd;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    if-eqz p1, :cond_0

    invoke-interface {p1, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdStarted(Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_0
    iput v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->f:I

    goto :goto_1

    :cond_1
    const/4 p1, 0x3

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    :goto_0
    iput p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->f:I

    :goto_1
    iget p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->f:I

    if-eq p1, v0, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    if-eqz p1, :cond_3

    invoke-interface {p1, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdAttemptFinished(Lcom/jirbo/adcolony/AdColonyAd;)V

    :cond_3
    return-void
.end method

.method public getRemainingViewsUntilReward()I
    .locals 3

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget v0, v0, Lcom/jirbo/adcolony/n$ad;->f:I

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ad;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/d;->e(Ljava/lang/String;)I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public getRewardAmount()I
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget v0, v0, Lcom/jirbo/adcolony/n$ad;->c:I

    return v0
.end method

.method public getRewardName()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ad;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getViewsPerReward()I
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$ab;->j:Lcom/jirbo/adcolony/n$ad;

    iget v0, v0, Lcom/jirbo/adcolony/n$ad;->f:I

    return v0
.end method

.method public isReady()Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->g:Ljava/lang/String;

    if-nez v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/d;->f()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->g:Ljava/lang/String;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->g:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/d;->g(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public show()V
    .locals 4

    const/4 v0, 0x0

    sput v0, Lcom/jirbo/adcolony/a;->ac:I

    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->y:Z

    if-eqz v1, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string v1, "Show attempt on out of date ad object. Please instantiate a new ad object for each ad attempt."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->y:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->isReady()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v0, Lcom/jirbo/adcolony/AdColonyV4VCAd$1;

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-direct {v0, p0, v1}, Lcom/jirbo/adcolony/AdColonyV4VCAd$1;-><init>(Lcom/jirbo/adcolony/AdColonyV4VCAd;Lcom/jirbo/adcolony/d;)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->f:I

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    if-eqz v0, :cond_3

    invoke-interface {v0, p0}, Lcom/jirbo/adcolony/AdColonyAdListener;->onAdColonyAdAttemptFinished(Lcom/jirbo/adcolony/AdColonyAd;)V

    return-void

    :cond_1
    sget-boolean v2, Lcom/jirbo/adcolony/a;->v:Z

    if-eqz v2, :cond_3

    new-instance v2, Lcom/jirbo/adcolony/AdColonyV4VCAd$2;

    sget-object v3, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-direct {v2, p0, v3}, Lcom/jirbo/adcolony/AdColonyV4VCAd$2;-><init>(Lcom/jirbo/adcolony/AdColonyV4VCAd;Lcom/jirbo/adcolony/d;)V

    sput-boolean v0, Lcom/jirbo/adcolony/a;->v:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c()Z

    sput-object p0, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/AdColonyV4VCAd;)V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->w:Z

    if-eqz v0, :cond_2

    const-string v0, "Confirmation"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->a(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c(Z)V

    :cond_3
    return-void
.end method

.method public withConfirmationDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withConfirmationDialog(Z)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object v0

    return-object v0
.end method

.method public withConfirmationDialog(Z)Lcom/jirbo/adcolony/AdColonyV4VCAd;
    .locals 0

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->w:Z

    return-object p0
.end method

.method public withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyV4VCAd;
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    return-object p0
.end method

.method public withResultsDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withResultsDialog(Z)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object v0

    return-object v0
.end method

.method public withResultsDialog(Z)Lcom/jirbo/adcolony/AdColonyV4VCAd;
    .locals 0

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyV4VCAd;->x:Z

    sput-boolean p1, Lcom/jirbo/adcolony/a;->u:Z

    return-object p0
.end method
