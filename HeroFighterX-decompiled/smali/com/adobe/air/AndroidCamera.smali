.class public Lcom/adobe/air/AndroidCamera;
.super Ljava/lang/Object;
.source "AndroidCamera.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;
    }
.end annotation


# static fields
.field private static final CAMERA_POSITION_UNKNOWN:I = -0x1

.field private static _initialized:Z

.field private static _supportsCameras:Z

.field private static sCameraClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sCameraImplClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sMIDGetNumberOfCameras:Ljava/lang/reflect/Method;


# instance fields
.field private _impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(J)V
    .locals 4

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 170
    iput-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    .line 178
    invoke-static {}, Lcom/adobe/air/AndroidCamera;->initialize()V

    .line 179
    sget-boolean v0, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/adobe/air/AndroidCamera;->sCameraImplClass:Ljava/lang/Class;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 182
    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 183
    sget-object v2, Lcom/adobe/air/AndroidCamera;->sCameraImplClass:Ljava/lang/Class;

    invoke-virtual {v2, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 184
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v3

    invoke-virtual {v1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    iput-object p1, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 187
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed to create camera implementation: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AdobeAIR"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static areAnyCamerasSupportedOnDevice()Z
    .locals 1

    .line 132
    invoke-static {}, Lcom/adobe/air/AndroidCamera;->initialize()V

    .line 133
    sget-boolean v0, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    return v0
.end method

.method public static areMultipleCamerasSupportedOnDevice()Z
    .locals 1

    .line 125
    invoke-static {}, Lcom/adobe/air/AndroidCamera;->initialize()V

    .line 126
    sget-object v0, Lcom/adobe/air/AndroidCamera;->sMIDGetNumberOfCameras:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static getNumberOfCameras()I
    .locals 3

    .line 139
    invoke-static {}, Lcom/adobe/air/AndroidCamera;->initialize()V

    .line 140
    sget-object v0, Lcom/adobe/air/AndroidCamera;->sMIDGetNumberOfCameras:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 141
    :try_start_0
    move-object v2, v1

    check-cast v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 144
    :catch_0
    const-string v0, "AdobeAIR"

    const-string v1, "Failed to invoke Camera.getNumberOfCameras - limited to one"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    :cond_0
    sget-boolean v0, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    return v0
.end method

.method private static initialize()V
    .locals 9

    .line 75
    const-string v0, "AdobeAIR"

    const-string v1, "No support for camera on this "

    sget-boolean v2, Lcom/adobe/air/AndroidCamera;->_initialized:Z

    if-nez v2, :cond_9

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 77
    :try_start_0
    sput-boolean v2, Lcom/adobe/air/AndroidCamera;->_initialized:Z

    .line 78
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    move-object v6, v5

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {v4}, Lcom/adobe/air/AndroidActivityWrapper;->getApplication()Landroid/app/Application;

    move-result-object v6

    :goto_0
    if-nez v6, :cond_1

    const/4 v7, 0x0

    goto :goto_1

    .line 80
    :cond_1
    invoke-virtual {v6}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const-string v8, "android.hardware.camera.any"

    invoke-virtual {v7, v8}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v7

    :goto_1
    if-eqz v6, :cond_2

    if-nez v7, :cond_2

    .line 82
    invoke-virtual {v6}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const-string v8, "android.hardware.type.pc"

    invoke-virtual {v6, v8}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 84
    const-string v6, "Device does not have FEATURE_CAMERA_ANY, but does have FEATURE_PC, so allowing camera usage on the device"

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_2
    move v2, v7

    :goto_2
    if-eqz v2, :cond_4

    if-nez v4, :cond_3

    const/4 v4, 0x0

    goto :goto_3

    .line 90
    :cond_3
    const-string v6, "android.permission.CAMERA"

    invoke-virtual {v4, v6}, Lcom/adobe/air/AndroidActivityWrapper;->manifestDeclaresPermission(Ljava/lang/String;)Z

    move-result v4

    .line 91
    :goto_3
    sput-boolean v4, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    .line 93
    :cond_4
    sget-boolean v4, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    if-eqz v4, :cond_6

    .line 95
    const-string v4, "com.adobe.air.AndroidCameraImpl"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    sput-object v4, Lcom/adobe/air/AndroidCamera;->sCameraImplClass:Ljava/lang/Class;

    if-nez v4, :cond_5

    .line 98
    sput-boolean v3, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    .line 100
    :cond_5
    const-string v4, "android.hardware.Camera"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    sput-object v4, Lcom/adobe/air/AndroidCamera;->sCameraClass:Ljava/lang/Class;

    if-nez v4, :cond_6

    .line 103
    sput-boolean v3, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    .line 106
    :cond_6
    sget-boolean v4, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    if-eqz v4, :cond_7

    .line 108
    sget-object v1, Lcom/adobe/air/AndroidCamera;->sCameraClass:Ljava/lang/Class;

    const-string v2, "getNumberOfCameras"

    move-object v4, v5

    check-cast v4, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/adobe/air/AndroidCamera;->sMIDGetNumberOfCameras:Ljava/lang/reflect/Method;

    return-void

    :cond_7
    if-eqz v2, :cond_8

    .line 112
    const-string v2, "app"

    goto :goto_4

    :cond_8
    const-string v2, "device"

    :goto_4
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 116
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Failure to create camera utility classes: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    sput-boolean v3, Lcom/adobe/air/AndroidCamera;->_supportsCameras:Z

    :cond_9
    return-void
.end method

.method public static native nativeOnCanOpenCamera(J)V
.end method

.method public static native nativeOnFrameCaptured(J[B)V
.end method

.method public static native nativeOnShouldCloseCamera(J)V
.end method


# virtual methods
.method public autoFocus()Z
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->autoFocus()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public close()V
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->close()V

    :cond_0
    return-void
.end method

.method public getCameraPosition()I
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->getCameraPosition()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getCaptureFormat()I
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->getCaptureFormat()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getCaptureHeight()I
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->getCaptureHeight()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getCaptureWidth()I
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->getCaptureWidth()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getSupportedFormats()[I
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->getSupportedFormats()[I

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 216
    new-array v0, v0, [I

    return-object v0
.end method

.method public getSupportedFps()[I
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->getSupportedFps()[I

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 202
    new-array v0, v0, [I

    return-object v0
.end method

.method public getSupportedVideoSizes()[I
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->getSupportedVideoSizes()[I

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 223
    new-array v0, v0, [I

    return-object v0
.end method

.method public open(I)Z
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->open(I)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerCallbacks(Z)V
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->registerCallbacks(Z)V

    :cond_0
    return-void
.end method

.method public setContinuousFocusMode()Z
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->setContinuousFocusMode()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public startCapture(IIII)Z
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->startCapture(IIII)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public stopCapture()V
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/adobe/air/AndroidCamera;->_impl:Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;->stopCapture()V

    :cond_0
    return-void
.end method
