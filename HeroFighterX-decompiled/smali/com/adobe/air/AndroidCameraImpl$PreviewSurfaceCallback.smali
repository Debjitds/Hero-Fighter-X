.class Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;
.super Ljava/lang/Object;
.source "AndroidCameraImpl.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adobe/air/AndroidCameraImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PreviewSurfaceCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/AndroidCameraImpl;


# direct methods
.method constructor <init>(Lcom/adobe/air/AndroidCameraImpl;)V
    .locals 0

    .line 444
    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 4

    .line 454
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/adobe/air/AndroidCameraImpl;->access$602(Lcom/adobe/air/AndroidCameraImpl;Z)Z

    .line 455
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$100(Lcom/adobe/air/AndroidCameraImpl;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 456
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidCamera;->nativeOnCanOpenCamera(J)V

    :cond_0
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 4

    .line 462
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/adobe/air/AndroidCameraImpl;->access$602(Lcom/adobe/air/AndroidCameraImpl;Z)Z

    .line 464
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$100(Lcom/adobe/air/AndroidCameraImpl;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 465
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;->this$0:Lcom/adobe/air/AndroidCameraImpl;

    invoke-static {p1}, Lcom/adobe/air/AndroidCameraImpl;->access$000(Lcom/adobe/air/AndroidCameraImpl;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidCamera;->nativeOnShouldCloseCamera(J)V

    :cond_0
    return-void
.end method
