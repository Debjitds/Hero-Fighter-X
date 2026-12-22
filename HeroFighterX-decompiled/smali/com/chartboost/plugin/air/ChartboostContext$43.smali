.class Lcom/chartboost/plugin/air/ChartboostContext$43;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/plugin/air/ChartboostContext;->cacheRewardedVideo(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chartboost/plugin/air/ChartboostContext;

.field final synthetic val$location:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$43;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    iput-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$43;->val$location:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$43;->val$location:Ljava/lang/String;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->cacheRewardedVideo(Ljava/lang/String;)V

    return-void
.end method
