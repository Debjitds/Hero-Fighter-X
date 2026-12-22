.class public abstract Lcom/chartboost/sdk/ChartboostActivity;
.super Landroid/app/Activity;

# interfaces
.implements Lcom/chartboost/sdk/a;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public didCacheInPlay(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didCacheInterstitial(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didCacheMoreApps(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didCacheRewardedVideo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didClickInterstitial(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didClickMoreApps(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didClickRewardedVideo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didCloseInterstitial(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didCloseMoreApps(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didCloseRewardedVideo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didCompleteRewardedVideo(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public didDismissInterstitial(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didDismissMoreApps(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didDismissRewardedVideo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didDisplayInterstitial(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didDisplayMoreApps(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didDisplayRewardedVideo(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public didFailToLoadInPlay(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    return-void
.end method

.method public didFailToLoadInterstitial(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    return-void
.end method

.method public didFailToLoadMoreApps(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    return-void
.end method

.method public didFailToLoadRewardedVideo(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    return-void
.end method

.method public didFailToRecordClick(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;)V
    .locals 0

    return-void
.end method

.method public didPauseClickForConfirmation()V
    .locals 0

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/a;)V

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->onCreate(Landroid/app/Activity;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    invoke-virtual {p0}, Lcom/chartboost/sdk/ChartboostActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->onDestroy(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->onPause(Landroid/app/Activity;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->onResume(Landroid/app/Activity;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->onStart(Landroid/app/Activity;)V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->onStop(Landroid/app/Activity;)V

    return-void
.end method

.method public shouldDisplayInterstitial(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public shouldDisplayMoreApps(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public shouldDisplayRewardedVideo(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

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
    .locals 0

    return-void
.end method
