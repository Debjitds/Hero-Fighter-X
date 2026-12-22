.class public Lcom/adobe/air/Automation;
.super Ljava/lang/Object;
.source "Automation.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Lcom/adobe/air/AIRWindowSurfaceView;IIIZZZ)Z
    .locals 9

    if-eqz p5, :cond_0

    const/4 p4, 0x2

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    if-eqz p6, :cond_1

    or-int/lit8 p4, p4, 0x1

    :cond_1
    if-eqz p7, :cond_2

    or-int/lit8 p4, p4, 0x4

    :cond_2
    move v8, p4

    const/4 p4, 0x1

    .line 48
    :try_start_0
    new-instance v0, Landroid/view/KeyEvent;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v7, 0x0

    move v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v8}, Landroid/view/KeyEvent;-><init>(JJIIII)V

    if-nez p2, :cond_3

    .line 51
    invoke-virtual {p1, p3, v0}, Lcom/adobe/air/AIRWindowSurfaceView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    goto :goto_1

    :cond_3
    if-ne p2, p4, :cond_4

    .line 55
    invoke-virtual {p1, p3, v0}, Lcom/adobe/air/AIRWindowSurfaceView;->onKeyUp(ILandroid/view/KeyEvent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 60
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[JP] dispatchKeyEvent caught "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Automation"

    invoke-static {p2, p1}, Lcom/adobe/air/utils/AIRLogger;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    return p4
.end method

.method public dispatchTouchEvent(Lcom/adobe/air/AIRWindowSurfaceView;IFFFIFFZ[FI)Z
    .locals 1

    move p6, p2

    move p7, p3

    .line 25
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p2

    move p8, p4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p4

    move p9, p11

    invoke-static/range {p2 .. p9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p2

    .line 26
    invoke-virtual {p1, p2}, Lcom/adobe/air/AIRWindowSurfaceView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 30
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[JP] dispatchTouchEvent caught "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Automation"

    invoke-static {p2, p1}, Lcom/adobe/air/utils/AIRLogger;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
