.class public Lcom/jirbo/airadc/ADCListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/jirbo/adcolony/AdColonyAdListener;
.implements Lcom/jirbo/adcolony/AdColonyV4VCListener;
.implements Lcom/jirbo/adcolony/AdColonyAdAvailabilityListener;


# instance fields
.field ctx:Lcom/jirbo/airadc/AirADCContext;


# direct methods
.method public constructor <init>(Lcom/jirbo/airadc/AirADCContext;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    return-void
.end method


# virtual methods
.method public onAdColonyAdAttemptFinished(Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 3

    iget-object v0, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AdFinished|"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyAd;->shown()Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "AdColony"

    invoke-virtual {v0, p1, v1}, Lcom/jirbo/airadc/AirADCContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "AdColonyANE"

    const-string v0, "AdFinished"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onAdColonyAdAvailabilityChange(ZLjava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AdAvailabilityChange|"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "|"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AdColony"

    invoke-virtual {v0, p1, p2}, Lcom/jirbo/airadc/AirADCContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "AdColonyANE"

    const-string p2, "AdAvailabilityChange"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onAdColonyAdStarted(Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 2

    iget-object p1, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    const-string v0, "AdColony"

    const-string v1, "AdStarted"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/airadc/AirADCContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "AdColonyANE"

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onAdColonyV4VCReward(Lcom/jirbo/adcolony/AdColonyV4VCReward;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "V4VCReward|"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCReward;->success()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCReward;->amount()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyV4VCReward;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    const-string v1, "AdColony"

    invoke-virtual {v0, p1, v1}, Lcom/jirbo/airadc/AirADCContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/airadc/ADCListener;->ctx:Lcom/jirbo/airadc/AirADCContext;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "AdColonyANE"

    const-string v0, "V4VCReward"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
