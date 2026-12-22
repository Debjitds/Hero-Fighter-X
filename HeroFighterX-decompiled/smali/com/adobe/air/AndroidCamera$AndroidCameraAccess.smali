.class public interface abstract Lcom/adobe/air/AndroidCamera$AndroidCameraAccess;
.super Ljava/lang/Object;
.source "AndroidCamera.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adobe/air/AndroidCamera;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AndroidCameraAccess"
.end annotation


# virtual methods
.method public abstract autoFocus()Z
.end method

.method public abstract close()V
.end method

.method public abstract getCameraPosition()I
.end method

.method public abstract getCaptureFormat()I
.end method

.method public abstract getCaptureHeight()I
.end method

.method public abstract getCaptureWidth()I
.end method

.method public abstract getSupportedFormats()[I
.end method

.method public abstract getSupportedFps()[I
.end method

.method public abstract getSupportedVideoSizes()[I
.end method

.method public abstract open(I)Z
.end method

.method public abstract registerCallbacks(Z)V
.end method

.method public abstract setContinuousFocusMode()Z
.end method

.method public abstract startCapture(IIII)Z
.end method

.method public abstract stopCapture()V
.end method
