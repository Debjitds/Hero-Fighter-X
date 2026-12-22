.class Lcom/chartboost/plugin/air/ChartboostContext$1;
.super Lcom/chartboost/plugin/air/ChartboostFunction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/plugin/air/ChartboostContext;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chartboost/plugin/air/ChartboostFunction<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chartboost/plugin/air/ChartboostContext;


# direct methods
.method varargs constructor <init>(Lcom/chartboost/plugin/air/ChartboostContext;Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$1;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    invoke-direct {p0, p2, p3}, Lcom/chartboost/plugin/air/ChartboostFunction;-><init>(Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic onCall(Lcom/chartboost/plugin/air/ChartboostContext;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lcom/adobe/fre/FRETypeMismatchException;,
            Lcom/adobe/fre/FREInvalidObjectException;,
            Lcom/adobe/fre/FREWrongThreadException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/plugin/air/ChartboostContext$1;->onCall(Lcom/chartboost/plugin/air/ChartboostContext;[Ljava/lang/Object;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method public onCall(Lcom/chartboost/plugin/air/ChartboostContext;[Ljava/lang/Object;)Ljava/lang/Void;
    .locals 3

    iget-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$1;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const/4 v0, 0x0

    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v1, p2, v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x2

    aget-object p2, p2, v2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, v0, v1, p2}, Lcom/chartboost/plugin/air/ChartboostContext;->initializeChartboost(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method
