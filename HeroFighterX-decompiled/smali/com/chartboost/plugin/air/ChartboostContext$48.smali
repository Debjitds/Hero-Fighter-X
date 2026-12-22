.class Lcom/chartboost/plugin/air/ChartboostContext$48;
.super Lcom/chartboost/sdk/ChartboostDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/plugin/air/ChartboostContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chartboost/plugin/air/ChartboostContext;


# direct methods
.method constructor <init>(Lcom/chartboost/plugin/air/ChartboostContext;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-direct {p0}, Lcom/chartboost/sdk/ChartboostDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method public didCacheInPlay(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didCacheInPlay"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didCacheInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didCacheInterstitial"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didCacheMoreApps(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didCacheMoreApps"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didCacheRewardedVideo(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didCacheRewardedVideo"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didClickInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didClickInterstitial"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didClickMoreApps(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didClickMoreApps"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didClickRewardedVideo(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didClickRewardedVideo"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didCloseInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didCloseInterstitial"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didCloseMoreApps(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didCloseMoreApps"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didCloseRewardedVideo(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didCloseRewardedVideo"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didCompleteRewardedVideo(Ljava/lang/String;I)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    const-string v1, "location"

    invoke-static {v1, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "reward"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-static {v0}, Lcom/chartboost/plugin/air/JSONTools;->JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v0, "didCompleteRewardedVideo"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didDismissInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didDismissInterstitial"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didDismissMoreApps(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didDismissMoreApps"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didDismissRewardedVideo(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didDismissRewardedVideo"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didDisplayInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didDisplayInterstitial"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didDisplayMoreApps(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didDisplayMoreApps"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didDisplayRewardedVideo(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didDisplayRewardedVideo"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didFailToLoadInPlay(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 2

    if-nez p2, :cond_0

    sget-object p2, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_AD_FOUND:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    const-string v1, "location"

    invoke-static {v1, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "errorCode"

    invoke-static {p2, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-static {v0}, Lcom/chartboost/plugin/air/JSONTools;->JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v0, "didFailToLoadInPlay"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didFailToLoadInterstitial(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 2

    if-nez p2, :cond_0

    sget-object p2, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    const-string v1, "location"

    invoke-static {v1, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "errorCode"

    invoke-static {p2, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-static {v0}, Lcom/chartboost/plugin/air/JSONTools;->JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v0, "didFailToLoadInterstitial"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didFailToLoadMoreApps(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 2

    if-nez p2, :cond_0

    sget-object p2, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    const-string v1, "location"

    invoke-static {v1, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "errorCode"

    invoke-static {p2, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-static {v0}, Lcom/chartboost/plugin/air/JSONTools;->JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v0, "didFailToLoadMoreApps"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didFailToLoadRewardedVideo(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 2

    if-nez p2, :cond_0

    sget-object p2, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_AD_FOUND:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    const-string v1, "location"

    invoke-static {v1, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "errorCode"

    invoke-static {p2, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-static {v0}, Lcom/chartboost/plugin/air/JSONTools;->JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v0, "didFailToLoadRewardedVideo"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didFailToRecordClick(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V
    .locals 2

    if-nez p2, :cond_0

    sget-object p2, Lcom/chartboost/sdk/Model/CBError$CBClickError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    const-string v1, "location"

    invoke-static {v1, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError$CBClickError;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "errorCode"

    invoke-static {p2, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-static {v0}, Lcom/chartboost/plugin/air/JSONTools;->JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v0, "didFailToRecordClick"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public didPauseClickForConfirmation()V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/plugin/air/ChartboostContext;->forwardTouchEvents(Z)V

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "didPauseClickForConfirmation"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public shouldDisplayInterstitial(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "shouldDisplayInterstitial"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public shouldDisplayMoreApps(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "shouldDisplayMoreApps"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public shouldDisplayRewardedVideo(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "shouldDisplayRewardedVideo"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public shouldRequestInterstitial(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public shouldRequestMoreApps(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public willDisplayVideo(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$48;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const-string v1, "willDisplayVideo"

    invoke-virtual {v0, v1, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
