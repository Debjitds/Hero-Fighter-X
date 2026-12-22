.class Lcom/adobe/air/AndroidCameraImpl$2;
.super Ljava/lang/Object;
.source "AndroidCameraImpl.java"

# interfaces
.implements Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/AndroidCameraImpl;->registerCallbacks(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/AndroidCameraImpl;


# direct methods
.method constructor <init>(Lcom/adobe/air/AndroidCameraImpl;)V
    .locals 0

    .line 415
    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$2;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityStateChanged(Lcom/adobe/air/AndroidActivityWrapper$ActivityState;)V
    .locals 5

    .line 418
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl$2;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {v0}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl$2;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {v0}, Lcom/adobe/air/AndroidCameraImpl;->access$100(Lcom/adobe/air/AndroidCameraImpl;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 421
    sget-object v0, Lcom/adobe/air/AndroidActivityWrapper$ActivityState;->RESUMED:Lcom/adobe/air/AndroidActivityWrapper$ActivityState;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl$2;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {v0}, Lcom/adobe/air/AndroidCameraImpl;->access$600(Lcom/adobe/air/AndroidCameraImpl;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 422
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$2;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidCamera;->nativeOnCanOpenCamera(J)V

    return-void

    .line 423
    :cond_0
    sget-object v0, Lcom/adobe/air/AndroidActivityWrapper$ActivityState;->PAUSED:Lcom/adobe/air/AndroidActivityWrapper$ActivityState;

    if-ne p1, v0, :cond_1

    .line 424
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$2;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidCamera;->nativeOnShouldCloseCamera(J)V

    :cond_1
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method
