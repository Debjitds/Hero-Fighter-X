.class public Lcom/adobe/air/customHandler;
.super Landroid/os/Handler;
.source "customHandler.java"


# static fields
.field public static final ACTIVITY_WRAPPER_MSG_ID:I = 0x465

.field public static final CERTIFICATE_MSG_ID:I = 0x464

.field public static final GESTURE_MSG_ID:I = 0x466

.field public static final KEY_MSG_ID:I = 0x461

.field public static final PAN_MSG_ID:I = 0x462

.field public static final TIME_OUT_MSG_ID:I = 0x45f

.field public static final TOUCH_MSG_ID:I = 0x460

.field public static final WINDOW_MSG_ID:I = 0x463

.field public static mRunning:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public native callTimeoutFunction(II)V
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 11

    .line 31
    sget-boolean v2, Lcom/adobe/air/customHandler;->mRunning:Z

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 33
    :cond_0
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x45f

    if-ne v2, v3, :cond_1

    .line 35
    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v2, v1}, Lcom/adobe/air/customHandler;->callTimeoutFunction(II)V

    return-void

    .line 37
    :cond_1
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x460

    if-ne v2, v3, :cond_2

    .line 39
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/adobe/air/TouchEventData;

    .line 40
    iget v2, v1, Lcom/adobe/air/TouchEventData;->mTouchEventType:I

    move v3, v2

    iget v2, v1, Lcom/adobe/air/TouchEventData;->mXCoord:F

    move v4, v3

    iget v3, v1, Lcom/adobe/air/TouchEventData;->mYCoord:F

    move v5, v4

    iget v4, v1, Lcom/adobe/air/TouchEventData;->mPressure:F

    move v6, v5

    iget v5, v1, Lcom/adobe/air/TouchEventData;->mPointerID:I

    move v7, v6

    iget v6, v1, Lcom/adobe/air/TouchEventData;->mContactX:F

    move v8, v7

    iget v7, v1, Lcom/adobe/air/TouchEventData;->mContactY:F

    move v9, v8

    iget-boolean v8, v1, Lcom/adobe/air/TouchEventData;->mIsPrimaryPoint:Z

    move v10, v9

    iget-object v9, v1, Lcom/adobe/air/TouchEventData;->mHistory:[F

    iget v1, v1, Lcom/adobe/air/TouchEventData;->mMetaState:I

    move v0, v10

    move v10, v1

    move v1, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v10}, Lcom/adobe/air/customHandler;->nativeOnTouchCallback(IFFFIFFZ[FI)Z

    return-void

    .line 43
    :cond_2
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x461

    if-ne v0, v2, :cond_3

    .line 45
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/adobe/air/KeyEventData;

    .line 46
    iget v1, v0, Lcom/adobe/air/KeyEventData;->mKeyAction:I

    iget v2, v0, Lcom/adobe/air/KeyEventData;->mKeyCode:I

    iget v3, v0, Lcom/adobe/air/KeyEventData;->mUnicode:I

    iget-boolean v4, v0, Lcom/adobe/air/KeyEventData;->mAlt:Z

    iget-boolean v5, v0, Lcom/adobe/air/KeyEventData;->mShift:Z

    iget-boolean v6, v0, Lcom/adobe/air/KeyEventData;->mSym:Z

    iget-boolean v7, v0, Lcom/adobe/air/KeyEventData;->mCtrl:Z

    iget-boolean v8, v0, Lcom/adobe/air/KeyEventData;->mFn:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/adobe/air/customHandler;->nativeOnKeyCallback(IIIZZZZZ)Z

    return-void

    .line 48
    :cond_3
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x462

    if-ne v2, v3, :cond_4

    .line 50
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/adobe/air/PanEventData;

    .line 51
    iget-object v2, v1, Lcom/adobe/air/PanEventData;->surface:Lcom/adobe/air/AIRWindowSurfaceView;

    iget v3, v1, Lcom/adobe/air/PanEventData;->mCurrentOrientation:I

    iget v1, v1, Lcom/adobe/air/PanEventData;->mKeyboardHeight:I

    invoke-virtual {v2, v3, v1}, Lcom/adobe/air/AIRWindowSurfaceView;->nativePerformWindowPanning(II)Z

    return-void

    .line 53
    :cond_4
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x463

    if-ne v2, v3, :cond_5

    .line 55
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/adobe/air/WindowEventData;

    .line 56
    invoke-virtual {v1}, Lcom/adobe/air/WindowEventData;->run()Z

    return-void

    .line 58
    :cond_5
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x464

    if-ne v2, v3, :cond_6

    .line 60
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/adobe/air/CertificateEventData;

    .line 61
    invoke-virtual {v1}, Lcom/adobe/air/CertificateEventData;->getNativeObject()J

    move-result-wide v2

    invoke-virtual {v1}, Lcom/adobe/air/CertificateEventData;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/adobe/air/customHandler;->nativeCheckCertificateError(JLjava/lang/String;)I

    move-result v2

    .line 62
    invoke-virtual {v1, v2}, Lcom/adobe/air/CertificateEventData;->setResult(I)V

    return-void

    .line 64
    :cond_6
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x466

    if-ne v2, v3, :cond_7

    .line 66
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/adobe/air/gestures/GestureEventDataBase;

    .line 67
    invoke-interface {v1}, Lcom/adobe/air/gestures/GestureEventDataBase;->sendEvent()Z

    :cond_7
    :goto_0
    return-void
.end method

.method public native nativeCheckCertificateError(JLjava/lang/String;)I
.end method

.method public native nativeOnKeyCallback(IIIZZZZZ)Z
.end method

.method public native nativeOnTouchCallback(IFFFIFFZ[FI)Z
.end method
