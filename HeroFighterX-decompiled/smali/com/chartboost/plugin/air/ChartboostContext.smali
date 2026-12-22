.class public Lcom/chartboost/plugin/air/ChartboostContext;
.super Lcom/adobe/fre/FREContext;


# static fields
.field private static final CB_AIR_SDK_VERSION_STRING:Ljava/lang/String; = "5.5.0"

.field private static final KEY_ERROR_CLICK:Ljava/lang/String; = "errorCode"

.field private static final KEY_ERROR_LOAD:Ljava/lang/String; = "errorCode"

.field private static final KEY_LOCATION:Ljava/lang/String; = "location"

.field private static final KEY_REWARD:Ljava/lang/String; = "reward"

.field private static final TAG:Ljava/lang/String; = "ChartboostAIR"


# instance fields
.field private delegate:Lcom/chartboost/sdk/ChartboostDelegate;

.field private inPlayObjects:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/chartboost/sdk/InPlay/CBInPlay;",
            ">;"
        }
    .end annotation
.end field

.field private isChartboostInitialized:Z

.field private methods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chartboost/plugin/air/ChartboostFunction<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 12

    invoke-direct {p0}, Lcom/adobe/fre/FREContext;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->inPlayObjects:Landroid/util/SparseArray;

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$48;

    invoke-direct {v1, p0}, Lcom/chartboost/plugin/air/ChartboostContext$48;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;)V

    iput-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->delegate:Lcom/chartboost/sdk/ChartboostDelegate;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    const-string v1, "ChartboostAIR"

    const-string v2, "ChartboostContext.<init>()"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$1;

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const/4 v7, 0x2

    aput-object v5, v4, v7

    const-string v5, "initializeChartboost"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$1;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$2;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "onActivate"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$2;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$3;

    const-string v4, "onDeactivate"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-direct {v2, p0, v4, v5}, Lcom/chartboost/plugin/air/ChartboostContext$3;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$4;

    const-string v4, "onBackPressed"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-direct {v2, p0, v4, v5}, Lcom/chartboost/plugin/air/ChartboostContext$4;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$5;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "cacheInterstitial"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$5;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$6;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "showInterstitial"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$6;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$7;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "hasInterstitial"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$7;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$8;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "cacheMoreApps"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$8;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$9;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "showMoreApps"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$9;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$10;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "hasMoreApps"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$10;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$11;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "cacheRewardedVideo"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$11;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$12;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "showRewardedVideo"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$12;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$13;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "hasRewardedVideo"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$13;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$14;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "cacheInPlay"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$14;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$15;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "getInPlay"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$15;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$16;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "hasInPlay"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$16;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$17;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "inPlayShow"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$17;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$18;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "inPlayClick"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$18;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$19;

    new-array v4, v7, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v6

    const-string v5, "shouldDisplayInterstitialCallbackResult"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$19;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$20;

    new-array v4, v7, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v6

    const-string v5, "shouldDisplayMoreAppsCallbackResult"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$20;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$21;

    new-array v4, v7, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v6

    const-string v5, "shouldDisplayRewardedVideoCallbackResult"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$21;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$22;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v0

    const-string v5, "didPassAgeGate"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$22;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$23;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v0

    const-string v5, "setShouldPauseClickForConfirmation"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$23;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$24;

    const-string v4, "getCustomId"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-direct {v2, p0, v4, v5}, Lcom/chartboost/plugin/air/ChartboostContext$24;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$25;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-string v5, "setCustomId"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$25;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$26;

    const-string v4, "getAutoCacheAds"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-direct {v2, p0, v4, v5}, Lcom/chartboost/plugin/air/ChartboostContext$26;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$27;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v0

    const-string v5, "setAutoCacheAds"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$27;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$28;

    const-string v4, "isAnyViewVisible"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-direct {v2, p0, v4, v5}, Lcom/chartboost/plugin/air/ChartboostContext$28;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$29;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v0

    const-string v5, "setShouldRequestInterstitialsInFirstSession"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$29;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$30;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v0

    const-string v5, "setShouldDisplayLoadingViewForMoreApps"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$30;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$31;

    new-array v4, v6, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v4, v0

    const-string v5, "setShouldPrefetchVideoContent"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$31;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$32;

    const/4 v4, 0x7

    new-array v5, v4, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v5, v0

    aput-object v8, v5, v6

    aput-object v8, v5, v7

    aput-object v8, v5, v3

    const/4 v9, 0x4

    aput-object v8, v5, v9

    const/4 v10, 0x5

    aput-object v8, v5, v10

    const/4 v11, 0x6

    aput-object v8, v5, v11

    const-string v8, "trackInAppGooglePlayPurchaseEvent"

    invoke-direct {v2, p0, v8, v5}, Lcom/chartboost/plugin/air/ChartboostContext$32;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$33;

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    aput-object v5, v4, v6

    aput-object v5, v4, v7

    aput-object v5, v4, v3

    aput-object v5, v4, v9

    aput-object v5, v4, v10

    aput-object v5, v4, v11

    const-string v5, "trackInAppAmazonStorePurchaseEvent"

    invoke-direct {v2, p0, v5, v4}, Lcom/chartboost/plugin/air/ChartboostContext$33;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$34;

    new-array v4, v10, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-class v8, Ljava/lang/Integer;

    aput-object v8, v4, v6

    aput-object v8, v4, v7

    aput-object v8, v4, v3

    aput-object v5, v4, v9

    const-string v3, "trackLevelInfoEvent"

    invoke-direct {v2, p0, v3, v4}, Lcom/chartboost/plugin/air/ChartboostContext$34;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    new-instance v2, Lcom/chartboost/plugin/air/ChartboostContext$35;

    new-array v3, v6, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v0

    const-string v0, "nativeLog"

    invoke-direct {v2, p0, v0, v3}, Lcom/chartboost/plugin/air/ChartboostContext$35;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic access$000(Lcom/chartboost/plugin/air/ChartboostContext;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    return p0
.end method

.method static synthetic access$002(Lcom/chartboost/plugin/air/ChartboostContext;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    return p1
.end method

.method static synthetic access$100(Lcom/chartboost/plugin/air/ChartboostContext;)Lcom/chartboost/sdk/ChartboostDelegate;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->delegate:Lcom/chartboost/sdk/ChartboostDelegate;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chartboost/plugin/air/ChartboostContext;)Landroid/util/SparseArray;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->inPlayObjects:Landroid/util/SparseArray;

    return-object p0
.end method

.method private getBitmapAsString(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public cacheInPlay(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$45;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$45;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public cacheInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$39;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$39;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public cacheMoreApps(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$41;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$41;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public cacheRewardedVideo(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$43;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$43;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public didPassAgeGate(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/plugin/air/ChartboostContext;->forwardTouchEvents(Z)V

    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->didPassAgeGate(Z)V

    return-void
.end method

.method public dispose()V
    .locals 2

    const-string v0, "ChartboostAIR"

    const-string v1, "ChartboostContext.dispose()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->onPause(Landroid/app/Activity;)V

    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->onStop(Landroid/app/Activity;)V

    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->onDestroy(Landroid/app/Activity;)V

    return-void
.end method

.method protected forwardTouchEvents(Z)V
    .locals 6

    :try_start_0
    const-class v0, Lcom/chartboost/sdk/Chartboost;

    const-string v1, "forwardTouchEventsAIR"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/chartboost/sdk/Libraries/CBUtility;->throwProguardError(Ljava/lang/Exception;)V

    return-void
.end method

.method public getAutoCacheAds()Ljava/lang/Boolean;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->getAutoCacheAds()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public getCustomId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->getCustomId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFunctions()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/adobe/fre/FREFunction;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->methods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chartboost/plugin/air/ChartboostFunction;

    invoke-virtual {v2}, Lcom/chartboost/plugin/air/ChartboostFunction;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getInPlay(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getInPlay(Ljava/lang/String;)Lcom/chartboost/sdk/InPlay/CBInPlay;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    :cond_1
    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->inPlayObjects:Landroid/util/SparseArray;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->inPlayObjects:Landroid/util/SparseArray;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_2
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ID"

    invoke-static {v2, v1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "name"

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getAppName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "location"

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getLocation()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->getBitmapAsString(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "icon"

    invoke-static {v1, p1}, Lcom/chartboost/plugin/air/JSONTools;->KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    move-result-object p1

    const/4 v1, 0x3

    aput-object p1, v0, v1

    invoke-static {v0}, Lcom/chartboost/plugin/air/JSONTools;->JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    return-object v1
.end method

.method public hasInPlay(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->hasInPlay(Ljava/lang/String;)Z

    move-result p1

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_1
    const/4 p1, 0x0

    goto :goto_0
.end method

.method public hasInterstitial(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->hasInterstitial(Ljava/lang/String;)Z

    move-result p1

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_1
    const/4 p1, 0x0

    goto :goto_0
.end method

.method public hasMoreApps(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->hasMoreApps(Ljava/lang/String;)Z

    move-result p1

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_1
    const/4 p1, 0x0

    goto :goto_0
.end method

.method public hasRewardedVideo(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->hasRewardedVideo(Ljava/lang/String;)Z

    move-result p1

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_1
    const/4 p1, 0x0

    goto :goto_0
.end method

.method public inPlayClick(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$47;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$47;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public inPlayShow(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$46;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$46;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initializeChartboost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$36;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/chartboost/plugin/air/ChartboostContext$36;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public isAnyViewVisible()Ljava/lang/Boolean;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->isAnyViewVisible()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public onActivate(Ljava/lang/String;)V
    .locals 4

    const-string v0, "ChartboostAIR"

    const-string v1, "ChartboostContext.onActivate()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v2, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v3, "__ChartboostAir__AppID"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v3, "__ChartboostAir__AppSignature"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :catch_1
    nop

    move-object v2, v0

    :goto_0
    iget-boolean v1, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-nez v1, :cond_0

    invoke-virtual {p0, v2, v0, p1}, Lcom/chartboost/plugin/air/ChartboostContext;->initializeChartboost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lcom/chartboost/plugin/air/ChartboostContext$37;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$37;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method

.method public onBackPressed()Ljava/lang/Boolean;
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->onBackPressed()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public onDeactivate()V
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$38;

    invoke-direct {v1, p0, v0}, Lcom/chartboost/plugin/air/ChartboostContext$38;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAutoCacheAds(Z)V
    .locals 0

    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->setAutoCacheAds(Z)V

    return-void
.end method

.method public setCustomId(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->setCustomId(Ljava/lang/String;)V

    return-void
.end method

.method public setShouldDisplayLoadingViewForMoreApps(Z)V
    .locals 0

    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->setShouldDisplayLoadingViewForMoreApps(Z)V

    return-void
.end method

.method public setShouldPauseClickForConfirmation(Z)V
    .locals 0

    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->setShouldPauseClickForConfirmation(Z)V

    return-void
.end method

.method public setShouldPrefetchVideoContent(Z)V
    .locals 0

    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->setShouldPrefetchVideoContent(Z)V

    return-void
.end method

.method public setShouldRequestInterstitialsInFirstSession(Z)V
    .locals 0

    invoke-static {p1}, Lcom/chartboost/sdk/Chartboost;->setShouldRequestInterstitialsInFirstSession(Z)V

    return-void
.end method

.method public shouldDisplayInterstitialCallbackResult(Ljava/lang/String;Z)V
    .locals 7

    :try_start_0
    const-class v0, Lcom/chartboost/sdk/Chartboost;

    const-string v1, "showInterstitialAIR"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    aput-object p2, v1, v6

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/chartboost/sdk/Libraries/CBUtility;->throwProguardError(Ljava/lang/Exception;)V

    return-void
.end method

.method public shouldDisplayMoreAppsCallbackResult(Ljava/lang/String;Z)V
    .locals 7

    :try_start_0
    const-class v0, Lcom/chartboost/sdk/Chartboost;

    const-string v1, "showMoreAppsAIR"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    aput-object p2, v1, v6

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/chartboost/sdk/Libraries/CBUtility;->throwProguardError(Ljava/lang/Exception;)V

    return-void
.end method

.method public shouldDisplayRewardedVideoCallbackResult(Ljava/lang/String;Z)V
    .locals 7

    :try_start_0
    const-class v0, Lcom/chartboost/sdk/Chartboost;

    const-string v1, "showRewardedVideoAIR"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    aput-object p2, v1, v6

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/chartboost/sdk/Libraries/CBUtility;->throwProguardError(Ljava/lang/Exception;)V

    return-void
.end method

.method public showInterstitial(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$40;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$40;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showMoreApps(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$42;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$42;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showRewardedVideo(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/chartboost/plugin/air/ChartboostContext;->isChartboostInitialized:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/chartboost/plugin/air/ChartboostContext$44;

    invoke-direct {v1, p0, p1}, Lcom/chartboost/plugin/air/ChartboostContext$44;-><init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public trackInAppAmazonStorePurchaseEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p1 .. p7}, Lcom/chartboost/sdk/Tracking/CBAnalytics;->trackInAppAmazonStorePurchaseEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public trackInAppGooglePlayPurchaseEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p1 .. p7}, Lcom/chartboost/sdk/Tracking/CBAnalytics;->trackInAppGooglePlayPurchaseEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public trackLevelInfoEvent(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Tracking/CBAnalytics$CBLevelType;->values()[Lcom/chartboost/sdk/Tracking/CBAnalytics$CBLevelType;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aget-object p2, v0, p2

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-static {p1, p2, p3, p4, p5}, Lcom/chartboost/sdk/Tracking/CBAnalytics;->trackLevelInfo(Ljava/lang/String;Lcom/chartboost/sdk/Tracking/CBAnalytics$CBLevelType;IILjava/lang/String;)V

    return-void
.end method
