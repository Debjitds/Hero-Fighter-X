.class Lcom/chartboost/plugin/air/ChartboostContext$35;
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

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$35;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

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

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/plugin/air/ChartboostContext$35;->onCall(Lcom/chartboost/plugin/air/ChartboostContext;[Ljava/lang/Object;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method public onCall(Lcom/chartboost/plugin/air/ChartboostContext;[Ljava/lang/Object;)Ljava/lang/Void;
    .locals 0

    const/4 p1, 0x0

    aget-object p1, p2, p1

    check-cast p1, Ljava/lang/String;

    const-string p2, "ChartboostAIR"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method
