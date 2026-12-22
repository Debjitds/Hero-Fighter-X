.class Lcom/adobe/air/Entrypoints$1;
.super Landroid/os/Handler;
.source "Entrypoints.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/Entrypoints;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/Entrypoints;


# direct methods
.method constructor <init>(Lcom/adobe/air/Entrypoints;Landroid/os/Looper;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/adobe/air/Entrypoints$1;->this$0:Lcom/adobe/air/Entrypoints;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 11

    .line 343
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/16 v1, 0x463

    if-eq v0, v1, :cond_2

    const/16 v1, 0x465

    if-eq v0, v1, :cond_1

    const/16 v1, 0x466

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    return-void

    .line 353
    :pswitch_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/adobe/air/KeyEventData;

    .line 354
    invoke-static {}, Lcom/adobe/air/Entrypoints;->access$000()Lcom/adobe/air/customHandler;

    move-result-object v0

    iget v1, p1, Lcom/adobe/air/KeyEventData;->mKeyAction:I

    iget v2, p1, Lcom/adobe/air/KeyEventData;->mKeyCode:I

    iget v3, p1, Lcom/adobe/air/KeyEventData;->mUnicode:I

    iget-boolean v4, p1, Lcom/adobe/air/KeyEventData;->mAlt:Z

    iget-boolean v5, p1, Lcom/adobe/air/KeyEventData;->mShift:Z

    iget-boolean v6, p1, Lcom/adobe/air/KeyEventData;->mSym:Z

    iget-boolean v7, p1, Lcom/adobe/air/KeyEventData;->mCtrl:Z

    iget-boolean v8, p1, Lcom/adobe/air/KeyEventData;->mFn:Z

    invoke-virtual/range {v0 .. v8}, Lcom/adobe/air/customHandler;->nativeOnKeyCallback(IIIZZZZZ)Z

    return-void

    .line 348
    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/adobe/air/TouchEventData;

    .line 349
    invoke-static {}, Lcom/adobe/air/Entrypoints;->access$000()Lcom/adobe/air/customHandler;

    move-result-object v0

    iget v1, p1, Lcom/adobe/air/TouchEventData;->mTouchEventType:I

    iget v2, p1, Lcom/adobe/air/TouchEventData;->mXCoord:F

    iget v3, p1, Lcom/adobe/air/TouchEventData;->mYCoord:F

    iget v4, p1, Lcom/adobe/air/TouchEventData;->mPressure:F

    iget v5, p1, Lcom/adobe/air/TouchEventData;->mPointerID:I

    iget v6, p1, Lcom/adobe/air/TouchEventData;->mContactX:F

    iget v7, p1, Lcom/adobe/air/TouchEventData;->mContactY:F

    iget-boolean v8, p1, Lcom/adobe/air/TouchEventData;->mIsPrimaryPoint:Z

    iget-object v9, p1, Lcom/adobe/air/TouchEventData;->mHistory:[F

    iget v10, p1, Lcom/adobe/air/TouchEventData;->mMetaState:I

    invoke-virtual/range {v0 .. v10}, Lcom/adobe/air/customHandler;->nativeOnTouchCallback(IFFFIFFZ[FI)Z

    return-void

    .line 345
    :pswitch_2
    invoke-static {}, Lcom/adobe/air/Entrypoints;->access$000()Lcom/adobe/air/customHandler;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, v1, p1}, Lcom/adobe/air/customHandler;->callTimeoutFunction(II)V

    return-void

    .line 369
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/adobe/air/gestures/GestureEventDataBase;

    .line 370
    invoke-interface {p1}, Lcom/adobe/air/gestures/GestureEventDataBase;->sendEvent()Z

    return-void

    .line 361
    :cond_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/adobe/air/AndroidActivityWrapper$AsyncEntryDetails;

    .line 362
    invoke-virtual {p1}, Lcom/adobe/air/AndroidActivityWrapper$AsyncEntryDetails;->apply()V

    return-void

    .line 365
    :cond_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/adobe/air/WindowEventData;

    .line 366
    invoke-virtual {p1}, Lcom/adobe/air/WindowEventData;->run()Z

    return-void

    .line 357
    :cond_3
    invoke-static {}, Lcom/adobe/air/Entrypoints;->access$000()Lcom/adobe/air/customHandler;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lcom/adobe/air/customHandler;->callTimeoutFunction(II)V

    .line 358
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->quit()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x45f
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
