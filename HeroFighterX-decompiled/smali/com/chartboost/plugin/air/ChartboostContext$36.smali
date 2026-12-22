.class Lcom/chartboost/plugin/air/ChartboostContext$36;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/plugin/air/ChartboostContext;->initializeChartboost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chartboost/plugin/air/ChartboostContext;

.field final synthetic val$airVersion:Ljava/lang/String;

.field final synthetic val$appId:Ljava/lang/String;

.field final synthetic val$appSignature:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    iput-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$appId:Ljava/lang/String;

    iput-object p3, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$appSignature:Ljava/lang/String;

    iput-object p4, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$airVersion:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$appId:Ljava/lang/String;

    const-string v1, "ChartboostAIR"

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$appSignature:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-static {v0}, Lcom/chartboost/plugin/air/ChartboostContext;->access$000(Lcom/chartboost/plugin/air/ChartboostContext;)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    const-string v0, "Chartboost plugin is already initialized."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const-string v0, "Chartboost.startWith()"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-virtual {v0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$appId:Ljava/lang/String;

    iget-object v3, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$appSignature:Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lcom/chartboost/sdk/Chartboost;->startWithAppId(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/Chartboost$CBFramework;->CBFrameworkAir:Lcom/chartboost/sdk/Chartboost$CBFramework;

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->val$airVersion:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Chartboost;->setFramework(Lcom/chartboost/sdk/Chartboost$CBFramework;Ljava/lang/String;)V

    const-string v0, "5.5.0"

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->setFrameworkVersion(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/chartboost/sdk/Chartboost;->setImpressionsUseActivities(Z)V

    sget-object v0, Lcom/chartboost/sdk/Libraries/CBLogging$Level;->ALL:Lcom/chartboost/sdk/Libraries/CBLogging$Level;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->setLoggingLevel(Lcom/chartboost/sdk/Libraries/CBLogging$Level;)V

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-static {v0}, Lcom/chartboost/plugin/air/ChartboostContext;->access$100(Lcom/chartboost/plugin/air/ChartboostContext;)Lcom/chartboost/sdk/ChartboostDelegate;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->setDelegate(Lcom/chartboost/sdk/ChartboostDelegate;)V

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-virtual {v0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->onCreate(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-virtual {v0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->onStart(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-virtual {v0}, Lcom/chartboost/plugin/air/ChartboostContext;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->onResume(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$36;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-static {v0, v2}, Lcom/chartboost/plugin/air/ChartboostContext;->access$002(Lcom/chartboost/plugin/air/ChartboostContext;Z)Z

    return-void

    :cond_2
    :goto_0
    const-string v0, "Your Chartboost app ID and app signature must be set in the Android manifest (using the AIR application descriptor file\'s <manifestAdditions> tag) or you must call Charboost.as startWith() method with valid credentials. See the AIR plugin documentation for more details."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
