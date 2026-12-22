.class public Lcom/adobe/air/gestures/AIRGestureListener;
.super Ljava/lang/Object;
.source "AIRGestureListener.java"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;
.implements Landroid/view/GestureDetector$OnDoubleTapListener;
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AIRGestureListener"

.field private static final MAX_TOUCH_POINTS:I = 0x2

.field private static final MM_PER_INCH:F = 25.4f

.field private static final _FP_GESTURE_PAN_THRESHOLD_MM:F = 3.0f

.field private static final _FP_GESTURE_ROTATION_THRESHOLD_DEGREES:F = 15.0f

.field private static final _FP_GESTURE_SWIPE_PRIMARY_AXIS_MIN_MM:F = 10.0f

.field private static final _FP_GESTURE_SWIPE_SECONDARY_AXIS_MAX_MM:F = 5.0f

.field private static final _FP_GESTURE_ZOOM_PER_AXIS_THRESHOLD_MM:F = 3.0f

.field private static final _FP_GESTURE_ZOOM_THRESHOLD_MM:F = 8.0f

.field private static final kGestureAll:I = 0x8

.field private static final kGestureBegin:I = 0x2

.field private static final kGestureEnd:I = 0x4

.field private static final kGesturePan:I = 0x1

.field private static final kGestureRotate:I = 0x2

.field private static final kGestureSwipe:I = 0x5

.field private static final kGestureTwoFingerTap:I = 0x3

.field private static final kGestureUpdate:I = 0x1

.field private static final kGestureZoom:I

.field private static screenPPI:I


# instance fields
.field private mCheckForSwipe:Z

.field private mCouldBeTwoFingerTap:I

.field private mDidOccurTwoFingerGesture:Z

.field private mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

.field private mInPanTransformGesture:Z

.field private mInRotateTransformGesture:Z

.field private mInZoomTransformGesture:Z

.field private mInZoomTransformGestureX:Z

.field private mInZoomTransformGestureY:Z

.field private mPreviousAbsoluteRotation:F

.field private mPreviousPanLocX:F

.field private mPreviousPanLocY:F

.field private mPreviousRotateLocX:F

.field private mPreviousRotateLocY:F

.field private mPreviousZoomLocX:F

.field private mPreviousZoomLocY:F

.field private mPrimaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

.field private mSecondaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

.field private mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

.field private mTwoFingerTapStartTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/adobe/air/AIRWindowSurfaceView;)V
    .locals 4

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousAbsoluteRotation:F

    const/4 v1, 0x0

    .line 64
    iput-boolean v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    .line 65
    iput-boolean v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    .line 66
    iput-boolean v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureX:Z

    .line 67
    iput-boolean v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureY:Z

    .line 68
    iput-boolean v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    .line 70
    iput v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousRotateLocX:F

    .line 71
    iput v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousRotateLocY:F

    .line 72
    iput v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocX:F

    .line 73
    iput v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocY:F

    .line 74
    iput v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousPanLocX:F

    .line 75
    iput v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousPanLocY:F

    const-wide/16 v2, 0x0

    .line 77
    iput-wide v2, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mTwoFingerTapStartTime:J

    .line 78
    iput-boolean v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mDidOccurTwoFingerGesture:Z

    .line 90
    iput v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mCouldBeTwoFingerTap:I

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSecondaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    .line 92
    iput-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPrimaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    const/4 v0, 0x1

    .line 93
    iput-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mCheckForSwipe:Z

    .line 168
    iput-object p2, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    const/4 p2, 0x2

    .line 170
    new-array v0, p2, [Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    iput-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    :goto_0
    if-ge v1, p2, :cond_0

    .line 173
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    new-instance v2, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-direct {v2, p0}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;-><init>(Lcom/adobe/air/gestures/AIRGestureListener;)V

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 176
    :cond_0
    new-instance p2, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-direct {p2, p0}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;-><init>(Lcom/adobe/air/gestures/AIRGestureListener;)V

    iput-object p2, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSecondaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    .line 177
    invoke-static {p1}, Lcom/adobe/air/SystemCapabilities;->GetScreenDPI(Landroid/content/Context;)I

    move-result p1

    sput p1, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    return-void
.end method

.method private distanceBetweenPoints(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)D
    .locals 4

    .line 935
    invoke-static {p2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v0

    invoke-static {p1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v1

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    invoke-static {p2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p2

    invoke-static {p1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p1

    sub-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    add-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    return-wide p1
.end method

.method private endPanGesture()V
    .locals 13

    .line 335
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v0}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v0

    iget-object v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    :cond_0
    move-object v1, p0

    goto :goto_0

    .line 339
    :cond_1
    iget-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    if-eqz v0, :cond_0

    .line 351
    iget v5, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousPanLocX:F

    .line 352
    iget v6, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousPanLocY:F

    const/4 v4, 0x1

    const/4 v12, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v1, p0

    .line 354
    invoke-direct/range {v1 .. v12}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    const/4 v0, 0x0

    .line 355
    iput-boolean v0, v1, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    :goto_0
    return-void
.end method

.method private endRotateGesture()V
    .locals 13

    .line 281
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v0}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v0

    iget-object v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    :cond_0
    move-object v1, p0

    goto :goto_0

    .line 285
    :cond_1
    iget-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    if-eqz v0, :cond_0

    .line 297
    iget v5, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousRotateLocX:F

    .line 298
    iget v6, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousRotateLocY:F

    const/4 v4, 0x1

    const/4 v12, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v1, p0

    .line 300
    invoke-direct/range {v1 .. v12}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    const/4 v0, 0x0

    .line 301
    iput-boolean v0, v1, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    :goto_0
    return-void
.end method

.method private endZoomGesture()V
    .locals 13

    .line 307
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v0}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v0

    iget-object v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    :cond_0
    move-object v1, p0

    goto :goto_0

    .line 311
    :cond_1
    iget-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    if-eqz v0, :cond_0

    .line 323
    iget v5, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocX:F

    .line 324
    iget v6, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocY:F

    const/4 v4, 0x1

    const/4 v12, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v1, p0

    .line 326
    invoke-direct/range {v1 .. v12}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    const/4 v0, 0x0

    .line 327
    iput-boolean v0, v1, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    .line 328
    iput-boolean v0, v1, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureX:Z

    .line 329
    iput-boolean v0, v1, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureY:Z

    :goto_0
    return-void
.end method

.method private getRotation(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F
    .locals 6

    .line 878
    invoke-static {p1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v0

    invoke-static {p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {p2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v0

    invoke-static {p4}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 881
    invoke-static {p2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v0

    invoke-static {p1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v1

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {p2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p2

    invoke-static {p1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p1

    sub-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    const-wide v0, 0x4066800000000000L    # 180.0

    mul-double p1, p1, v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr p1, v2

    .line 883
    invoke-static {p4}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v4

    invoke-static {p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v5

    sub-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {p4}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p4

    invoke-static {p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p3

    sub-float/2addr p4, p3

    float-to-double p3, p4

    invoke-static {v4, v5, p3, p4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p3

    mul-double p3, p3, v0

    div-double/2addr p3, v2

    sub-double/2addr p3, p1

    double-to-float p1, p3

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private isPanGesture(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)Z
    .locals 4

    .line 902
    invoke-static {p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v0

    invoke-static {p1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v1

    sub-float/2addr v0, v1

    .line 903
    invoke-static {p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p3

    invoke-static {p1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p1

    sub-float/2addr p3, p1

    .line 905
    invoke-static {p4}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p1

    invoke-static {p2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v1

    sub-float/2addr p1, v1

    .line 906
    invoke-static {p4}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p4

    invoke-static {p2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result p2

    sub-float/2addr p4, p2

    .line 908
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 909
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float p2, p2, p2

    mul-float v1, v1, v1

    add-float/2addr p2, v1

    float-to-double v1, p2

    .line 910
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    const/4 p2, 0x0

    cmpl-float v3, v0, p2

    if-ltz v3, :cond_0

    cmpl-float v3, p1, p2

    if-gez v3, :cond_1

    :cond_0
    cmpg-float v0, v0, p2

    if-gtz v0, :cond_5

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_5

    :cond_1
    cmpl-float p1, p3, p2

    if-ltz p1, :cond_2

    cmpl-float p1, p4, p2

    if-gez p1, :cond_3

    :cond_2
    cmpg-float p1, p3, p2

    if-gtz p1, :cond_5

    cmpg-float p1, p4, p2

    if-gtz p1, :cond_5

    .line 915
    :cond_3
    iget-boolean p1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    if-nez p1, :cond_4

    sget p1, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    int-to-float p1, p1

    const/high16 p2, 0x40400000    # 3.0f

    mul-float p1, p1, p2

    const p2, 0x41cb3333    # 25.4f

    div-float/2addr p1, p2

    float-to-double p1, p1

    cmpl-double p3, v1, p1

    if-lez p3, :cond_5

    :cond_4
    const/4 p1, 0x1

    return p1

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method private sendOnGestureListener(IIZFFFFFFFF)Z
    .locals 13

    .line 116
    new-instance v0, Lcom/adobe/air/gestures/GestureEventData;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    invoke-direct/range {v0 .. v12}, Lcom/adobe/air/gestures/GestureEventData;-><init>(Lcom/adobe/air/gestures/AIRGestureListener;IIZFFFFFFFF)V

    .line 117
    invoke-static {v0}, Lcom/adobe/air/Entrypoints;->registerGestureCallback(Lcom/adobe/air/gestures/GestureEventDataBase;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public endTwoFingerGesture()Z
    .locals 6

    .line 255
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v0}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v0

    iget-object v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    return v2

    .line 261
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 263
    iget-boolean v3, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mDidOccurTwoFingerGesture:Z

    if-nez v3, :cond_1

    iget v3, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mCouldBeTwoFingerTap:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    iget-wide v3, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mTwoFingerTapStartTime:J

    sub-long/2addr v0, v3

    .line 265
    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result v3

    int-to-long v3, v3

    cmp-long v5, v0, v3

    if-gez v5, :cond_1

    .line 267
    invoke-virtual {p0}, Lcom/adobe/air/gestures/AIRGestureListener;->onTwoFingerTap()Z

    .line 274
    :cond_1
    invoke-direct {p0}, Lcom/adobe/air/gestures/AIRGestureListener;->endRotateGesture()V

    .line 275
    invoke-direct {p0}, Lcom/adobe/air/gestures/AIRGestureListener;->endPanGesture()V

    return v2
.end method

.method public getCheckForSwipe()Z
    .locals 1

    .line 245
    iget-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mCheckForSwipe:Z

    return v0
.end method

.method public getCouldBeTwoFingerTap()I
    .locals 1

    .line 221
    iget v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mCouldBeTwoFingerTap:I

    return v0
.end method

.method public getDownTouchPoint(I)Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public mayStartNewTransformGesture()V
    .locals 1

    const/4 v0, 0x0

    .line 236
    iput-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    .line 237
    iput-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    .line 238
    iput-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureX:Z

    .line 239
    iput-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureY:Z

    .line 240
    iput-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    return-void
.end method

.method native nativeOnGestureListener(IIZFFFFFFFF)Z
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 710
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 712
    new-instance v0, Lcom/adobe/air/gestures/DoubleClickEventData;

    iget-object v2, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {v0, v2, v4, p1}, Lcom/adobe/air/gestures/DoubleClickEventData;-><init>(Lcom/adobe/air/AIRWindowSurfaceView;FF)V

    .line 713
    invoke-static {v0}, Lcom/adobe/air/Entrypoints;->registerGestureCallback(Lcom/adobe/air/gestures/GestureEventDataBase;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    :cond_0
    return v3

    :cond_1
    return v1
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 20

    move-object/from16 v0, p0

    .line 754
    iget-object v1, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v1}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v1

    iget-object v2, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v12, 0x1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    return v12

    .line 762
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v4

    .line 763
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v5

    .line 771
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpan()F

    move-result v1

    float-to-double v6, v1

    .line 772
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F

    move-result v1

    float-to-double v8, v1

    sub-double/2addr v8, v6

    .line 773
    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    .line 778
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanX()F

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpanX()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v10, v1

    .line 779
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanY()F

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpanY()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v13, v1

    const-wide/16 v15, 0x0

    cmpl-double v3, v6, v15

    if-eqz v3, :cond_9

    .line 784
    iget-boolean v3, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    const-wide v6, 0x4039666660000000L    # 25.399999618530273

    if-nez v3, :cond_2

    mul-double v8, v8, v6

    sget v15, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    const/16 v17, 0x0

    int-to-double v1, v15

    div-double/2addr v8, v1

    const-wide/high16 v1, 0x4020000000000000L    # 8.0

    cmpl-double v15, v8, v1

    if-lez v15, :cond_1

    goto :goto_0

    :cond_1
    return v17

    :cond_2
    :goto_0
    if-nez v3, :cond_3

    .line 788
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    .line 790
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mDidOccurTwoFingerGesture:Z

    const/4 v1, 0x2

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    .line 797
    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpanX()F

    move-result v2

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    cmpl-float v2, v2, v15

    if-eqz v2, :cond_5

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanX()F

    move-result v2

    cmpl-float v2, v2, v15

    if-eqz v2, :cond_5

    iget-boolean v2, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureX:Z

    if-nez v2, :cond_4

    mul-double v10, v10, v6

    sget v2, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    move-wide/from16 v18, v6

    int-to-double v6, v2

    div-double/2addr v10, v6

    cmpl-double v2, v10, v8

    if-lez v2, :cond_6

    goto :goto_2

    :cond_4
    move-wide/from16 v18, v6

    .line 800
    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpanX()F

    move-result v6

    div-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 801
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureX:Z

    move v6, v2

    goto :goto_3

    :cond_5
    move-wide/from16 v18, v6

    :cond_6
    const/high16 v6, 0x3f800000    # 1.0f

    .line 804
    :goto_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpanY()F

    move-result v2

    cmpl-float v2, v2, v15

    if-eqz v2, :cond_8

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanY()F

    move-result v2

    cmpl-float v2, v2, v15

    if-eqz v2, :cond_8

    iget-boolean v2, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureY:Z

    if-nez v2, :cond_7

    mul-double v13, v13, v18

    sget v2, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    int-to-double v10, v2

    div-double/2addr v13, v10

    cmpl-double v2, v13, v8

    if-lez v2, :cond_8

    .line 807
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpanY()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpanY()F

    move-result v3

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 808
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGestureY:Z

    move v7, v3

    goto :goto_4

    :cond_8
    const/high16 v7, 0x3f800000    # 1.0f

    .line 823
    :goto_4
    iput v4, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocX:F

    .line 824
    iput v5, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocY:F

    const/4 v3, 0x1

    const/4 v11, 0x0

    const/4 v2, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 827
    invoke-direct/range {v0 .. v11}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    return v12

    :cond_9
    const/16 v17, 0x0

    return v17
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 0

    .line 735
    iget-boolean p1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    if-eqz p1, :cond_0

    .line 738
    invoke-direct {p0}, Lcom/adobe/air/gestures/AIRGestureListener;->endZoomGesture()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 13

    .line 847
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v0}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v0

    iget-object v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 854
    :cond_0
    iget-boolean v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    if-eqz v0, :cond_1

    .line 856
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v7

    .line 862
    iget v5, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocX:F

    iget v6, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousZoomLocY:F

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move v8, v7

    move-object v1, p0

    invoke-direct/range {v1 .. v12}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 391
    iget-object v3, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v3}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v3

    iget-object v4, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v12, 0x1

    const/4 v13, 0x2

    if-eq v3, v13, :cond_0

    return v12

    .line 413
    :cond_0
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    const/high16 v14, -0x40800000    # -1.0f

    const/4 v4, 0x0

    const/4 v15, 0x0

    const/4 v10, 0x0

    if-ne v3, v13, :cond_b

    .line 420
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {v2, v12}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    add-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    .line 421
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-virtual {v2, v12}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    add-float/2addr v5, v8

    div-float/2addr v5, v3

    .line 426
    new-array v3, v13, [Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v13, :cond_1

    .line 430
    new-instance v11, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-virtual {v2, v8}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {v2, v8}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-virtual {v2, v8}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v9

    invoke-direct {v11, v0, v6, v7, v9}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;-><init>(Lcom/adobe/air/gestures/AIRGestureListener;FFI)V

    aput-object v11, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 433
    :cond_1
    aget-object v2, v3, v15

    invoke-static {v2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v2

    .line 434
    aget-object v6, v3, v12

    invoke-static {v6}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v6

    if-ltz v2, :cond_11

    if-ge v2, v13, :cond_11

    if-ltz v6, :cond_11

    if-ge v6, v13, :cond_11

    .line 442
    iget-boolean v7, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    if-nez v7, :cond_8

    .line 451
    iget-object v7, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    aget-object v8, v7, v2

    aget-object v7, v7, v6

    aget-object v9, v3, v15

    aget-object v11, v3, v12

    invoke-direct {v0, v8, v7, v9, v11}, Lcom/adobe/air/gestures/AIRGestureListener;->getRotation(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v7

    .line 456
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v9, 0x43340000    # 180.0f

    const/high16 v11, 0x43b40000    # 360.0f

    cmpl-float v8, v8, v9

    if-lez v8, :cond_3

    cmpl-float v8, v7, v4

    if-lez v8, :cond_2

    sub-float v7, v11, v7

    mul-float v7, v7, v14

    goto :goto_1

    :cond_2
    add-float/2addr v7, v11

    .line 464
    :cond_3
    :goto_1
    iget-boolean v8, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    if-nez v8, :cond_4

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v19, 0x41700000    # 15.0f

    cmpl-float v8, v8, v19

    if-lez v8, :cond_8

    .line 467
    :cond_4
    iget-boolean v8, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    if-nez v8, :cond_5

    .line 470
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    .line 471
    iput v4, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousAbsoluteRotation:F

    .line 472
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mDidOccurTwoFingerGesture:Z

    const/4 v8, 0x2

    goto :goto_2

    :cond_5
    const/4 v8, 0x1

    :goto_2
    const/16 v19, 0x0

    .line 475
    iget v4, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousAbsoluteRotation:F

    sub-float v4, v7, v4

    .line 480
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v20

    cmpl-float v9, v20, v9

    if-lez v9, :cond_7

    cmpl-float v9, v4, v19

    if-lez v9, :cond_6

    sub-float/2addr v11, v4

    mul-float v11, v11, v14

    move v4, v11

    goto :goto_3

    :cond_6
    add-float/2addr v4, v11

    .line 487
    :cond_7
    :goto_3
    iput v7, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousAbsoluteRotation:F

    .line 488
    iput v1, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousRotateLocX:F

    .line 489
    iput v5, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousRotateLocY:F

    move-object v7, v3

    const/4 v3, 0x1

    const/4 v11, 0x0

    move v9, v2

    const/4 v2, 0x2

    move/from16 v16, v4

    move v4, v1

    move v1, v8

    move/from16 v8, v16

    move/from16 v18, v6

    move-object/from16 v16, v7

    move/from16 v17, v9

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    .line 492
    invoke-direct/range {v0 .. v11}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    move v8, v1

    goto :goto_4

    :cond_8
    move v4, v1

    move/from16 v17, v2

    move-object/from16 v16, v3

    move/from16 v18, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    .line 503
    :goto_4
    iget-boolean v1, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInZoomTransformGesture:Z

    if-nez v1, :cond_11

    iget-boolean v1, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInRotateTransformGesture:Z

    if-nez v1, :cond_11

    .line 506
    iget-object v1, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    aget-object v2, v1, v17

    aget-object v1, v1, v18

    aget-object v3, v16, v15

    aget-object v9, v16, v12

    invoke-direct {v0, v2, v1, v3, v9}, Lcom/adobe/air/gestures/AIRGestureListener;->isPanGesture(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 512
    iget-boolean v1, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    if-nez v1, :cond_9

    .line 515
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    .line 516
    iput-boolean v12, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mDidOccurTwoFingerGesture:Z

    const/4 v1, 0x2

    goto :goto_5

    :cond_9
    move v1, v8

    :goto_5
    mul-float v9, p3, v14

    mul-float v10, p4, v14

    .line 521
    iput v4, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousPanLocX:F

    .line 522
    iput v5, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mPreviousPanLocY:F

    const/4 v3, 0x1

    const/4 v11, 0x0

    const/4 v2, 0x1

    const/4 v8, 0x0

    .line 527
    invoke-direct/range {v0 .. v11}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    goto/16 :goto_a

    .line 535
    :cond_a
    iget-boolean v1, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mInPanTransformGesture:Z

    if-eqz v1, :cond_11

    .line 538
    invoke-direct {v0}, Lcom/adobe/air/gestures/AIRGestureListener;->endPanGesture()V

    .line 539
    aget-object v1, v16, v15

    invoke-static {v1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v1

    aget-object v2, v16, v15

    invoke-static {v2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v2

    aget-object v3, v16, v15

    invoke-static {v3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/adobe/air/gestures/AIRGestureListener;->setDownTouchPoint(FFI)V

    .line 540
    aget-object v1, v16, v12

    invoke-static {v1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v1

    aget-object v2, v16, v12

    invoke-static {v2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v2

    aget-object v3, v16, v12

    invoke-static {v3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$100(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/adobe/air/gestures/AIRGestureListener;->setDownTouchPoint(FFI)V

    goto/16 :goto_a

    :cond_b
    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 550
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    if-ne v3, v12, :cond_11

    .line 552
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    if-ltz v3, :cond_11

    if-ge v3, v13, :cond_11

    .line 562
    iget-boolean v4, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mCheckForSwipe:Z

    if-eqz v4, :cond_11

    .line 564
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    if-ne v4, v12, :cond_11

    .line 571
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    iget-object v5, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    aget-object v5, v5, v3

    invoke-static {v5}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v5

    sub-float/2addr v4, v5

    .line 572
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    iget-object v8, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    aget-object v3, v8, v3

    invoke-static {v3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v3

    sub-float/2addr v5, v3

    .line 576
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v8, 0x41cb3333    # 25.4f

    mul-float v3, v3, v8

    sget v9, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    int-to-float v9, v9

    div-float/2addr v3, v9

    const/high16 v9, 0x447a0000    # 1000.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v13, 0x40a00000    # 5.0f

    const/high16 v16, 0x41200000    # 10.0f

    cmpl-float v3, v3, v16

    if-ltz v3, :cond_d

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    mul-float v3, v3, v8

    sget v6, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    int-to-float v6, v6

    div-float/2addr v3, v6

    cmpg-float v3, v3, v13

    if-gtz v3, :cond_d

    cmpl-float v3, v4, v19

    if-lez v3, :cond_c

    goto :goto_6

    :cond_c
    const/high16 v11, -0x40800000    # -1.0f

    .line 581
    :goto_6
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {v1, v15}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v16

    sub-long v4, v4, v16

    long-to-float v4, v4

    div-float/2addr v3, v4

    mul-float v3, v3, v9

    move v9, v11

    const/4 v4, 0x1

    const/4 v10, 0x0

    goto :goto_9

    .line 583
    :cond_d
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    mul-float v3, v3, v8

    sget v6, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    int-to-float v6, v6

    div-float/2addr v3, v6

    cmpl-float v3, v3, v16

    if-ltz v3, :cond_f

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    mul-float v3, v3, v8

    sget v4, Lcom/adobe/air/gestures/AIRGestureListener;->screenPPI:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    cmpg-float v3, v3, v13

    if-gtz v3, :cond_f

    cmpl-float v3, v5, v19

    if-lez v3, :cond_e

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_e
    const/high16 v10, -0x40800000    # -1.0f

    .line 588
    :goto_7
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {v1, v15}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v16

    sub-long v4, v4, v16

    long-to-float v4, v4

    div-float/2addr v3, v4

    mul-float v3, v3, v9

    const/4 v4, 0x1

    goto :goto_8

    :cond_f
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    const/4 v9, 0x0

    :goto_9
    if-eqz v4, :cond_11

    .line 604
    invoke-virtual {v1, v15}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    .line 605
    invoke-virtual {v2, v15}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    cmpg-float v1, v3, v19

    if-gez v1, :cond_10

    mul-float v3, v3, v14

    :cond_10
    move v11, v3

    const/4 v3, 0x1

    const/16 v1, 0x8

    const/4 v2, 0x5

    const/4 v8, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    .line 611
    invoke-direct/range {v0 .. v11}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    .line 613
    iput-boolean v15, v0, Lcom/adobe/air/gestures/AIRGestureListener;->mCheckForSwipe:Z

    :cond_11
    :goto_a
    return v12
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onTwoFingerTap()Z
    .locals 14

    .line 662
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {v0}, Lcom/adobe/air/AIRWindowSurfaceView;->getMultitouchMode()I

    move-result v0

    iget-object v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSurfaceView:Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    .line 671
    :cond_0
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSecondaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-static {v0}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v0

    iget-object v1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPrimaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-static {v1}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$200(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v1

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v6, v0, v1

    .line 672
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSecondaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-static {v0}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v0

    iget-object v2, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPrimaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-static {v2}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$300(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;)F

    move-result v2

    add-float/2addr v0, v2

    div-float v7, v0, v1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v3, 0x8

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v2, p0

    .line 675
    invoke-direct/range {v2 .. v13}, Lcom/adobe/air/gestures/AIRGestureListener;->sendOnGestureListener(IIZFFFFFFFF)Z

    move-result v0

    const/4 v1, 0x0

    .line 678
    iput v1, v2, Lcom/adobe/air/gestures/AIRGestureListener;->mCouldBeTwoFingerTap:I

    return v0
.end method

.method public setCheckForSwipe(Z)V
    .locals 0

    .line 250
    iput-boolean p1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mCheckForSwipe:Z

    return-void
.end method

.method public setCouldBeTwoFingerTap(I)V
    .locals 2

    .line 210
    iput p1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mCouldBeTwoFingerTap:I

    if-nez p1, :cond_0

    .line 213
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mTwoFingerTapStartTime:J

    const/4 p1, 0x0

    .line 214
    iput-boolean p1, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mDidOccurTwoFingerGesture:Z

    :cond_0
    return-void
.end method

.method public setDownTouchPoint(FFI)V
    .locals 1

    if-ltz p3, :cond_0

    const/4 v0, 0x2

    if-ge p3, v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mDownTouchPoints:[Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    aget-object v0, v0, p3

    invoke-static {v0, p1, p2, p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;->access$000(Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;FFI)V

    :cond_0
    return-void
.end method

.method public setPrimaryPointOfTwoFingerTap(FFI)V
    .locals 1

    .line 231
    new-instance v0, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;-><init>(Lcom/adobe/air/gestures/AIRGestureListener;FFI)V

    iput-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mPrimaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    return-void
.end method

.method public setSecondaryPointOfTwoFingerTap(FFI)V
    .locals 1

    .line 226
    new-instance v0, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;-><init>(Lcom/adobe/air/gestures/AIRGestureListener;FFI)V

    iput-object v0, p0, Lcom/adobe/air/gestures/AIRGestureListener;->mSecondaryPointOfTwoFingerTap:Lcom/adobe/air/gestures/AIRGestureListener$TouchPoint;

    return-void
.end method
