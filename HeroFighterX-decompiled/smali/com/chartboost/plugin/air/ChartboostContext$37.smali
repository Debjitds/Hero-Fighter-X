.class Lcom/chartboost/plugin/air/ChartboostContext$37;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/plugin/air/ChartboostContext;->onActivate(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chartboost/plugin/air/ChartboostContext;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/chartboost/plugin/air/ChartboostContext;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/plugin/air/ChartboostContext$37;->this$0:Lcom/chartboost/plugin/air/ChartboostContext;

    iput-object p2, p0, Lcom/chartboost/plugin/air/ChartboostContext$37;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/plugin/air/ChartboostContext$37;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->onResume(Landroid/app/Activity;)V

    return-void
.end method
