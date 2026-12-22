.class public Lcom/immersion/hapticmediasdk/utils/Log;
.super Ljava/lang/Object;


# static fields
.field private static final a:Z = false

.field public static b044A044Aъъъ044A:I = 0x30

.field public static b044Aъ044Aъъ044A:I = 0x1

.field public static bъъ044Aъъ044A:I = 0x0

.field public static bъъъ044Aъ044A:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044Aъъъ044A:I

    sget v1, Lcom/immersion/hapticmediasdk/utils/Log;->b044Aъ044Aъъ044A:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/Log;->bъ044A044Aъъ044A()I

    move-result v0

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/utils/Log;->bъъ044Aъъ044A:I

    if-eq v1, v0, :cond_0

    const/4 v0, 0x0

    sput v0, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044Aъъъ044A:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044A044Aъъ044A()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/utils/Log;->bъъ044Aъъ044A:I

    :cond_0
    return-void
.end method

.method public static b044A044A044Aъъ044A()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static b044Aъъ044Aъ044A()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bъ044A044Aъъ044A()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044A044Aъъ044A()I

    move-result p0

    sget p1, Lcom/immersion/hapticmediasdk/utils/Log;->b044Aъ044Aъъ044A:I

    add-int/2addr p1, p0

    mul-int p0, p0, p1

    sget p1, Lcom/immersion/hapticmediasdk/utils/Log;->bъъъ044Aъ044A:I

    rem-int/2addr p0, p1

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044A044Aъъ044A()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044Aъъъ044A:I

    const/16 p0, 0x38

    sput p0, Lcom/immersion/hapticmediasdk/utils/Log;->bъъ044Aъъ044A:I

    :cond_0
    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044Aъъъ044A:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/Log;->b044Aъъ044Aъ044A()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/utils/Log;->bъъъ044Aъ044A:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x4b

    sput v0, Lcom/immersion/hapticmediasdk/utils/Log;->b044A044Aъъъ044A:I

    const/16 v0, 0x9

    sput v0, Lcom/immersion/hapticmediasdk/utils/Log;->bъъ044Aъъ044A:I

    :cond_0
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
