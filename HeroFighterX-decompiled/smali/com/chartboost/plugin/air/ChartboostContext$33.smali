.class Lcom/chartboost/plugin/air/ChartboostContext$33;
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

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$33;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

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

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/plugin/air/ChartboostContext$33;->onCall(Lcom/chartboost/plugin/air/ChartboostContext;[Ljava/lang/Object;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method public onCall(Lcom/chartboost/plugin/air/ChartboostContext;[Ljava/lang/Object;)Ljava/lang/Void;
    .locals 8

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$33;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    const/4 p1, 0x0

    aget-object p1, p2, p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    const/4 p1, 0x1

    aget-object p1, p2, p1

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    const/4 p1, 0x2

    aget-object p1, p2, p1

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    const/4 p1, 0x3

    aget-object p1, p2, p1

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    const/4 p1, 0x4

    aget-object p1, p2, p1

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    const/4 p1, 0x5

    aget-object p1, p2, p1

    move-object v6, p1

    check-cast v6, Ljava/lang/String;

    const/4 p1, 0x6

    aget-object p1, p2, p1

    move-object v7, p1

    check-cast v7, Ljava/lang/String;

    invoke-virtual/range {v0 .. v7}, Lcom/chartboost/plugin/air/ChartboostContext;->trackInAppAmazonStorePurchaseEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method
