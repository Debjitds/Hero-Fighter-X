.class Lcom/chartboost/plugin/air/ChartboostContext$47;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/plugin/air/ChartboostContext;->inPlayClick(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chartboost/plugin/air/ChartboostContext;

.field final synthetic val$ID:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$47;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    iput-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$47;->val$ID:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$47;->val$ID:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/chartboost/plugin/air/ChartboostContext$47;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-static {v1}, Lcom/chartboost/plugin/air/ChartboostContext;->access$200(Lcom/chartboost/plugin/air/ChartboostContext;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/InPlay/CBInPlay;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/InPlay/CBInPlay;->click()V

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method
