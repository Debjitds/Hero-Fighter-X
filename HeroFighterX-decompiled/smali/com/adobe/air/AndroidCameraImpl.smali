.class public Lcom/adobe/air/AndroidCameraImpl;
.super Ljava/lang/Object;
.source "AndroidCameraImpl.java"

# interfaces
.implements Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;
    }
.end annotation


# static fields
.field private static final CAMERA_POSITION_UNKNOWN:I = -0x1

.field private static final LOG_TAG:Ljava/lang/String; = "AndroidCamera"


# instance fields
.field private mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

.field private mBuffer1:[B

.field private mBuffer2:[B

.field private mCallbackBuffer:[B

.field private mCallbacksRegistered:Z

.field private mCamera:Landroid/hardware/Camera;

.field private mCameraId:I

.field private mCapturing:Z

.field private mClientId:J

.field private mPreviewSurfaceValid:Z


# direct methods
.method public constructor <init>(J)V
    .locals 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    const/4 v1, 0x0

    .line 44
    iput v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCameraId:I

    .line 45
    iput-boolean v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbacksRegistered:Z

    const/4 v2, 0x1

    .line 46
    iput-boolean v2, p0, Lcom/adobe/air/AndroidCameraImpl;->mPreviewSurfaceValid:Z

    .line 47
    iput-boolean v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCapturing:Z

    .line 48
    iput-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

    .line 49
    iput-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbackBuffer:[B

    .line 50
    iput-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer1:[B

    .line 51
    iput-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer2:[B

    .line 55
    iput-wide p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mClientId:J

    return-void
.end method

.method static synthetic access$000(Lcom/adobe/air/AndroidCameraImpl;)J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mClientId:J

    return-wide v0
.end method

.method static synthetic access$100(Lcom/adobe/air/AndroidCameraImpl;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbacksRegistered:Z

    return p0
.end method

.method static synthetic access$200(Lcom/adobe/air/AndroidCameraImpl;)[B
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbackBuffer:[B

    return-object p0
.end method

.method static synthetic access$202(Lcom/adobe/air/AndroidCameraImpl;[B)[B
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbackBuffer:[B

    return-object p1
.end method

.method static synthetic access$300(Lcom/adobe/air/AndroidCameraImpl;)[B
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer1:[B

    return-object p0
.end method

.method static synthetic access$400(Lcom/adobe/air/AndroidCameraImpl;)[B
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer2:[B

    return-object p0
.end method

.method static synthetic access$500(Lcom/adobe/air/AndroidCameraImpl;)Landroid/hardware/Camera;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    return-object p0
.end method

.method static synthetic access$600(Lcom/adobe/air/AndroidCameraImpl;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/adobe/air/AndroidCameraImpl;->mPreviewSurfaceValid:Z

    return p0
.end method

.method static synthetic access$602(Lcom/adobe/air/AndroidCameraImpl;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mPreviewSurfaceValid:Z

    return p1
.end method


# virtual methods
.method public autoFocus()Z
    .locals 3

    .line 284
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lcom/adobe/air/AndroidCameraImpl;->mCapturing:Z

    if-nez v2, :cond_0

    goto :goto_0

    .line 291
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 292
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getFocusMode()Ljava/lang/String;

    move-result-object v0

    .line 295
    const-string v2, "fixed"

    if-eq v0, v2, :cond_1

    const-string v2, "infinity"

    if-eq v0, v2, :cond_1

    const-string v2, "continuous-video"

    if-eq v0, v2, :cond_1

    .line 297
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/hardware/Camera;->autoFocus(Landroid/hardware/Camera$AutoFocusCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_1
    :goto_0
    return v1
.end method

.method public close()V
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    .line 401
    invoke-virtual {p0}, Lcom/adobe/air/AndroidCameraImpl;->stopCapture()V

    .line 402
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V

    const/4 v0, 0x0

    .line 403
    iput-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    :cond_0
    return-void
.end method

.method public getCameraPosition()I
    .locals 2

    .line 132
    :try_start_0
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 133
    iget v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCameraId:I

    invoke-static {v1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 134
    iget v0, v0, Landroid/hardware/Camera$CameraInfo;->facing:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, -0x1

    return v0
.end method

.method public getCaptureFormat()I
    .locals 1

    .line 229
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 230
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewFormat()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public getCaptureHeight()I
    .locals 1

    .line 213
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v0

    .line 215
    iget v0, v0, Landroid/hardware/Camera$Size;->height:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public getCaptureWidth()I
    .locals 1

    .line 197
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v0

    .line 199
    iget v0, v0, Landroid/hardware/Camera$Size;->width:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public getSupportedFormats()[I
    .locals 5

    const/4 v0, 0x0

    .line 144
    new-array v1, v0, [I

    .line 147
    :try_start_0
    iget-object v2, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v2

    .line 148
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFormats()Ljava/util/List;

    move-result-object v2

    .line 149
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v1, v3, [I

    .line 151
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    add-int/lit8 v4, v0, 0x1

    .line 154
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v4

    goto :goto_0

    :catch_0
    :cond_0
    return-object v1
.end method

.method public getSupportedFps()[I
    .locals 5

    const/4 v0, 0x0

    .line 106
    new-array v1, v0, [I

    .line 109
    :try_start_0
    iget-object v2, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v2

    .line 110
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFrameRates()Ljava/util/List;

    move-result-object v2

    .line 111
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v1, v3, [I

    .line 113
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    add-int/lit8 v4, v0, 0x1

    .line 115
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v4

    goto :goto_0

    :catch_0
    :cond_0
    return-object v1
.end method

.method public getSupportedVideoSizes()[I
    .locals 6

    const/4 v0, 0x0

    .line 169
    new-array v1, v0, [I

    .line 173
    :try_start_0
    iget-object v2, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v2}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v2

    .line 174
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v2

    .line 175
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    new-array v1, v3, [I

    .line 177
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/Camera$Size;

    add-int/lit8 v4, v0, 0x1

    .line 179
    iget v5, v3, Landroid/hardware/Camera$Size;->width:I

    aput v5, v1, v0

    add-int/lit8 v0, v0, 0x2

    .line 180
    iget v3, v3, Landroid/hardware/Camera$Size;->height:I

    aput v3, v1, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    return-object v1
.end method

.method public open(I)Z
    .locals 4

    .line 63
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 72
    :try_start_0
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v2

    invoke-virtual {v2}, Lcom/adobe/air/AndroidActivityWrapper;->getCameraView()Lcom/adobe/air/AndroidCameraView;

    move-result-object v2

    .line 73
    invoke-virtual {v2}, Lcom/adobe/air/AndroidCameraView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v2, :cond_1

    .line 76
    :try_start_1
    invoke-interface {v2}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 78
    invoke-static {p1}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v3

    iput-object v3, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    .line 79
    iput p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCameraId:I

    .line 80
    invoke-virtual {v3, v2}, Landroid/hardware/Camera;->setPreviewDisplay(Landroid/view/SurfaceHolder;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    nop

    goto :goto_0

    :catch_1
    nop

    move-object v2, v0

    .line 86
    :goto_0
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    if-eqz p1, :cond_1

    .line 88
    invoke-virtual {p1}, Landroid/hardware/Camera;->release()V

    .line 89
    iput-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    .line 93
    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    if-eqz p1, :cond_2

    .line 95
    new-instance p1, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;

    invoke-direct {p1, p0}, Lcom/adobe/air/AndroidCameraImpl$PreviewSurfaceCallback;-><init>(Lcom/adobe/air/AndroidCameraImpl;)V

    invoke-interface {v2, p1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    return v1
.end method

.method public registerCallbacks(Z)V
    .locals 1

    .line 409
    iput-boolean p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbacksRegistered:Z

    if-eqz p1, :cond_1

    .line 412
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

    if-nez p1, :cond_0

    .line 414
    new-instance p1, Lcom/adobe/air/AndroidCameraImpl$2;

    invoke-direct {p1, p0}, Lcom/adobe/air/AndroidCameraImpl$2;-><init>(Lcom/adobe/air/AndroidCameraImpl;)V

    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

    .line 434
    :cond_0
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object p1

    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

    invoke-virtual {p1, v0}, Lcom/adobe/air/AndroidActivityWrapper;->addActivityStateChangeListner(Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;)V

    return-void

    .line 438
    :cond_1
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

    if-eqz p1, :cond_2

    .line 439
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object p1

    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

    invoke-virtual {p1, v0}, Lcom/adobe/air/AndroidActivityWrapper;->removeActivityStateChangeListner(Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;)V

    :cond_2
    const/4 p1, 0x0

    .line 440
    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mActivityStateCB:Lcom/adobe/air/AndroidActivityWrapper$StateChangeCallback;

    return-void
.end method

.method public setContinuousFocusMode()Z
    .locals 7

    .line 243
    const-string v0, "edof"

    const-string v1, "continuous-video"

    iget-object v2, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 250
    :cond_0
    :try_start_0
    invoke-virtual {v2}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v2

    .line 251
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v4

    .line 257
    invoke-interface {v4, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    .line 258
    invoke-virtual {v2, v1}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 259
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0, v2}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    return v6

    .line 262
    :cond_1
    invoke-interface {v4, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 263
    invoke-virtual {v2, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 264
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0, v2}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v6

    :catch_0
    :cond_2
    return v3
.end method

.method public startCapture(IIII)Z
    .locals 2

    .line 315
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 322
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 323
    invoke-virtual {v0, p1, p2}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 324
    invoke-virtual {v0, p3}, Landroid/hardware/Camera$Parameters;->setPreviewFrameRate(I)V

    .line 327
    invoke-virtual {v0, p4}, Landroid/hardware/Camera$Parameters;->setPreviewFormat(I)V

    .line 329
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {p1, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 331
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    new-instance p2, Lcom/adobe/air/AndroidCameraImpl$1;

    invoke-direct {p2, p0}, Lcom/adobe/air/AndroidCameraImpl$1;-><init>(Lcom/adobe/air/AndroidCameraImpl;)V

    invoke-virtual {p1, p2}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    .line 361
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {p1}, Landroid/hardware/Camera;->startPreview()V

    .line 364
    iget-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {p1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object p1

    .line 365
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object p2

    iget p2, p2, Landroid/hardware/Camera$Size;->width:I

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object p3

    iget p3, p3, Landroid/hardware/Camera$Size;->height:I

    mul-int p2, p2, p3

    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->getPreviewFormat()I

    move-result p1

    invoke-static {p1}, Landroid/graphics/ImageFormat;->getBitsPerPixel(I)I

    move-result p1

    mul-int p2, p2, p1

    .line 368
    new-array p1, p2, [B

    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer1:[B

    .line 369
    new-array p2, p2, [B

    iput-object p2, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer2:[B

    .line 370
    iput-object p1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbackBuffer:[B

    .line 371
    iget-object p2, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {p2, p1}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    const/4 v1, 0x1

    .line 374
    iput-boolean v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCapturing:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v1
.end method

.method public stopCapture()V
    .locals 2

    .line 386
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 388
    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setPreviewCallback(Landroid/hardware/Camera$PreviewCallback;)V

    .line 389
    iget-object v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V

    .line 390
    iput-object v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mCallbackBuffer:[B

    .line 391
    iput-object v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer1:[B

    .line 392
    iput-object v1, p0, Lcom/adobe/air/AndroidCameraImpl;->mBuffer2:[B

    :cond_0
    const/4 v0, 0x0

    .line 394
    iput-boolean v0, p0, Lcom/adobe/air/AndroidCameraImpl;->mCapturing:Z

    return-void
.end method
