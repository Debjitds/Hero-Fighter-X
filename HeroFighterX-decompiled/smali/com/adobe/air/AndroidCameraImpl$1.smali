.class Lcom/adobe/air/AndroidCameraImpl$1;
.super Ljava/lang/Object;
.source "AndroidCameraImpl.java"

# interfaces
.implements Landroid/hardware/Camera$PreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/AndroidCameraImpl;->startCapture(IIII)Z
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

    .line 332
    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .locals 4

    .line 339
    :try_start_0
    iget-object p2, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p2}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p2}, Lcom/adobe/air/AndroidCameraImpl;->access$100(Lcom/adobe/air/AndroidCameraImpl;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 340
    iget-object p2, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p2}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/adobe/air/AndroidCamera;->nativeOnFrameCaptured(J[B)V

    .line 345
    :cond_0
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$200(Lcom/adobe/air/AndroidCameraImpl;)[B

    move-result-object p1

    iget-object p2, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p2}, Lcom/adobe/air/AndroidCameraImpl;->access$300(Lcom/adobe/air/AndroidCameraImpl;)[B

    move-result-object p2

    if-ne p1, p2, :cond_1

    .line 346
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$400(Lcom/adobe/air/AndroidCameraImpl;)[B

    move-result-object p2

    invoke-static {p1, p2}, Lcom/adobe/air/AndroidCameraImpl;->access$202(Lcom/adobe/air/AndroidCameraImpl;[B)[B

    goto :goto_0

    .line 348
    :cond_1
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$300(Lcom/adobe/air/AndroidCameraImpl;)[B

    move-result-object p2

    invoke-static {p1, p2}, Lcom/adobe/air/AndroidCameraImpl;->access$202(Lcom/adobe/air/AndroidCameraImpl;[B)[B

    .line 351
    :goto_0
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$500(Lcom/adobe/air/AndroidCameraImpl;)Landroid/hardware/Camera;

    move-result-object p1

    iget-object p2, p0, Lcom/adobe/air/AndroidCameraImpl$1;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p2}, Lcom/adobe/air/AndroidCameraImpl;->access$200(Lcom/adobe/air/AndroidCameraImpl;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/hardware/Camera;->addCallbackBuffer([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
