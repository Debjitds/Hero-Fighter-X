.class public Lcom/adobe/air/ShakeListener;
.super Ljava/lang/Object;
.source "ShakeListener.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adobe/air/ShakeListener$Listener;
    }
.end annotation


# static fields
.field private static final FORCE_THRESHOLD:I = 0x4b0

.field private static final SHAKE_COUNT:I = 0x2

.field private static final SHAKE_DURATION:I = 0x3e8

.field private static final SHAKE_TIMEOUT:I = 0x1f4

.field private static final TIME_THRESHOLD:I = 0x64


# instance fields
.field private mAccelerometer:Landroid/hardware/Sensor;

.field private mContext:Landroid/content/Context;

.field private mLastForce:J

.field private mLastShake:J

.field private mLastTime:J

.field private mLastX:F

.field private mLastY:F

.field private mLastZ:F

.field private mListener:Lcom/adobe/air/ShakeListener$Listener;

.field private mSensorMgr:Landroid/hardware/SensorManager;

.field private mShakeCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mAccelerometer:Landroid/hardware/Sensor;

    .line 37
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    const/high16 v1, -0x40800000    # -1.0f

    .line 38
    iput v1, p0, Lcom/adobe/air/ShakeListener;->mLastX:F

    iput v1, p0, Lcom/adobe/air/ShakeListener;->mLastY:F

    iput v1, p0, Lcom/adobe/air/ShakeListener;->mLastZ:F

    const-wide/16 v1, 0x0

    .line 39
    iput-wide v1, p0, Lcom/adobe/air/ShakeListener;->mLastTime:J

    .line 40
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mListener:Lcom/adobe/air/ShakeListener$Listener;

    .line 41
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/adobe/air/ShakeListener;->mShakeCount:I

    .line 43
    iput-wide v1, p0, Lcom/adobe/air/ShakeListener;->mLastShake:J

    .line 44
    iput-wide v1, p0, Lcom/adobe/air/ShakeListener;->mLastForce:J

    if-eqz p1, :cond_0

    .line 54
    iput-object p1, p0, Lcom/adobe/air/ShakeListener;->mContext:Landroid/content/Context;

    .line 55
    invoke-virtual {p0}, Lcom/adobe/air/ShakeListener;->resume()V

    return-void

    .line 52
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Invalid context"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 11

    .line 114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 118
    iget-wide v2, p0, Lcom/adobe/air/ShakeListener;->mLastForce:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    const/4 v6, 0x0

    cmp-long v7, v2, v4

    if-lez v7, :cond_0

    .line 119
    iput v6, p0, Lcom/adobe/air/ShakeListener;->mShakeCount:I

    .line 124
    :cond_0
    iget-wide v2, p0, Lcom/adobe/air/ShakeListener;->mLastTime:J

    sub-long v4, v0, v2

    const-wide/16 v7, 0x64

    cmp-long v9, v4, v7

    if-lez v9, :cond_3

    sub-long v2, v0, v2

    .line 133
    iget-object v4, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v4, v4, v6

    iget v5, p0, Lcom/adobe/air/ShakeListener;->mLastX:F

    sub-float/2addr v4, v5

    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v5, v5, v6

    iget v7, p0, Lcom/adobe/air/ShakeListener;->mLastX:F

    sub-float/2addr v5, v7

    mul-float v4, v4, v5

    .line 134
    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v7, 0x1

    aget v5, v5, v7

    iget v8, p0, Lcom/adobe/air/ShakeListener;->mLastY:F

    sub-float/2addr v5, v8

    iget-object v8, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v8, v8, v7

    iget v9, p0, Lcom/adobe/air/ShakeListener;->mLastY:F

    sub-float/2addr v8, v9

    mul-float v5, v5, v8

    add-float/2addr v4, v5

    .line 135
    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v8, 0x2

    aget v5, v5, v8

    iget v9, p0, Lcom/adobe/air/ShakeListener;->mLastZ:F

    sub-float/2addr v5, v9

    iget-object v9, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v9, v9, v8

    iget v10, p0, Lcom/adobe/air/ShakeListener;->mLastZ:F

    sub-float/2addr v9, v10

    mul-float v5, v5, v9

    add-float/2addr v4, v5

    float-to-double v4, v4

    .line 137
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    long-to-double v2, v2

    div-double/2addr v4, v2

    const-wide v2, 0x40c3880000000000L    # 10000.0

    mul-double v4, v4, v2

    double-to-float v2, v4

    const/high16 v3, 0x44960000    # 1200.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    .line 144
    iget v2, p0, Lcom/adobe/air/ShakeListener;->mShakeCount:I

    add-int/2addr v2, v7

    iput v2, p0, Lcom/adobe/air/ShakeListener;->mShakeCount:I

    if-lt v2, v8, :cond_1

    iget-wide v2, p0, Lcom/adobe/air/ShakeListener;->mLastShake:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v9, v2, v4

    if-lez v9, :cond_1

    .line 146
    iput-wide v0, p0, Lcom/adobe/air/ShakeListener;->mLastShake:J

    .line 147
    iput v6, p0, Lcom/adobe/air/ShakeListener;->mShakeCount:I

    .line 149
    iget-object v2, p0, Lcom/adobe/air/ShakeListener;->mListener:Lcom/adobe/air/ShakeListener$Listener;

    if-eqz v2, :cond_1

    .line 150
    invoke-interface {v2}, Lcom/adobe/air/ShakeListener$Listener;->onShake()V

    .line 153
    :cond_1
    iput-wide v0, p0, Lcom/adobe/air/ShakeListener;->mLastForce:J

    .line 157
    :cond_2
    iput-wide v0, p0, Lcom/adobe/air/ShakeListener;->mLastTime:J

    .line 158
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v6

    iput v0, p0, Lcom/adobe/air/ShakeListener;->mLastX:F

    .line 159
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v7

    iput v0, p0, Lcom/adobe/air/ShakeListener;->mLastY:F

    .line 160
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v8

    iput p1, p0, Lcom/adobe/air/ShakeListener;->mLastZ:F

    :cond_3
    return-void
.end method

.method public pause()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/adobe/air/ShakeListener;->mAccelerometer:Landroid/hardware/Sensor;

    if-eqz v1, :cond_0

    .line 101
    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    .line 103
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mAccelerometer:Landroid/hardware/Sensor;

    :cond_0
    return-void
.end method

.method public registerListener(Lcom/adobe/air/ShakeListener$Listener;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/adobe/air/ShakeListener;->mListener:Lcom/adobe/air/ShakeListener$Listener;

    return-void
.end method

.method public resume()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mAccelerometer:Landroid/hardware/Sensor;

    .line 75
    iget-object v1, p0, Lcom/adobe/air/ShakeListener;->mContext:Landroid/content/Context;

    const-string v2, "sensor"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/SensorManager;

    iput-object v1, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    .line 79
    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    iput-object v1, p0, Lcom/adobe/air/ShakeListener;->mAccelerometer:Landroid/hardware/Sensor;

    .line 80
    const-string v2, "Accelerometer is not supported"

    if-eqz v1, :cond_2

    .line 86
    iget-object v3, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    const/4 v4, 0x2

    invoke-virtual {v3, p0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v1

    if-eqz v1, :cond_1

    :goto_0
    return-void

    .line 90
    :cond_1
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    .line 91
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mAccelerometer:Landroid/hardware/Sensor;

    .line 93
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 82
    :cond_2
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mSensorMgr:Landroid/hardware/SensorManager;

    .line 83
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_3
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Sensors not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public unregisterListener()V
    .locals 1

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lcom/adobe/air/ShakeListener;->mListener:Lcom/adobe/air/ShakeListener$Listener;

    return-void
.end method
