.class Lcom/adobe/air/wand/WandManager$ConnectionListener;
.super Ljava/lang/Object;
.source "WandManager.java"

# interfaces
.implements Lcom/adobe/air/wand/connection/Connection$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adobe/air/wand/WandManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConnectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/wand/WandManager;


# direct methods
.method private constructor <init>(Lcom/adobe/air/wand/WandManager;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/adobe/air/wand/WandManager;Lcom/adobe/air/wand/WandManager$1;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/adobe/air/wand/WandManager$ConnectionListener;-><init>(Lcom/adobe/air/wand/WandManager;)V

    return-void
.end method


# virtual methods
.method public onConnectError()V
    .locals 0

    return-void
.end method

.method public onConnectSuccess()V
    .locals 0

    return-void
.end method

.method public onConnectionClose()V
    .locals 2

    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/adobe/air/wand/WandManager;->access$002(Lcom/adobe/air/wand/WandManager;Ljava/lang/String;)Ljava/lang/String;

    .line 93
    iget-object v0, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    invoke-static {v0}, Lcom/adobe/air/wand/WandManager;->access$200(Lcom/adobe/air/wand/WandManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public onConnectionOpen(Ljava/lang/String;)V
    .locals 1

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    invoke-static {v0, p1}, Lcom/adobe/air/wand/WandManager;->access$002(Lcom/adobe/air/wand/WandManager;Ljava/lang/String;)Ljava/lang/String;

    .line 70
    iget-object p1, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    invoke-static {p1}, Lcom/adobe/air/wand/WandManager;->access$100(Lcom/adobe/air/wand/WandManager;)Lcom/adobe/air/wand/view/WandView;

    move-result-object p1

    sget-object v0, Lcom/adobe/air/wand/view/WandView$ScreenOrientation;->LANDSCAPE:Lcom/adobe/air/wand/view/WandView$ScreenOrientation;

    invoke-interface {p1, v0}, Lcom/adobe/air/wand/view/WandView;->setScreenOrientation(Lcom/adobe/air/wand/view/WandView$ScreenOrientation;)V

    .line 71
    iget-object p1, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    invoke-static {p1}, Lcom/adobe/air/wand/WandManager;->access$100(Lcom/adobe/air/wand/WandManager;)Lcom/adobe/air/wand/view/WandView;

    move-result-object p1

    invoke-interface {p1}, Lcom/adobe/air/wand/view/WandView;->loadCompanionView()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public onDisconnectError()V
    .locals 0

    return-void
.end method

.method public onDisconnectSuccess()V
    .locals 0

    return-void
.end method

.method public onReceive(Ljava/lang/String;)V
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    invoke-static {v0}, Lcom/adobe/air/wand/WandManager;->access$300(Lcom/adobe/air/wand/WandManager;)Lcom/adobe/air/wand/TaskManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/adobe/air/wand/TaskManager;->handleRemoteMessage(Ljava/lang/String;)V

    return-void
.end method

.method public updateConnectionToken(Ljava/lang/String;)V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/adobe/air/wand/WandManager$ConnectionListener;->this$0:Lcom/adobe/air/wand/WandManager;

    invoke-static {v0}, Lcom/adobe/air/wand/WandManager;->access$100(Lcom/adobe/air/wand/WandManager;)Lcom/adobe/air/wand/view/WandView;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/adobe/air/wand/view/WandView;->updateConnectionToken(Ljava/lang/String;)V

    return-void
.end method
