.class public Lrrrrrr/rcrcrr;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "rcrcrr"
.end annotation


# static fields
.field public static b044A044A044A044A044Aъ:I = 0x2

.field public static b044Aъ044A044A044Aъ:I = 0x0

.field public static bъ044A044A044A044Aъ:I = 0x1

.field public static bъъ044A044A044Aъ:I = 0x20


# instance fields
.field public mHapticDataOffset:I

.field public mMappedByteBuffer:Ljava/nio/MappedByteBuffer;


# direct methods
.method private constructor <init>()V
    .locals 2

    sget v0, Lrrrrrr/rcrcrr;->bъъ044A044A044Aъ:I

    sget v1, Lrrrrrr/rcrcrr;->bъ044A044A044A044Aъ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lrrrrrr/rcrcrr;->b044A044A044A044A044Aъ:I

    rem-int/2addr v1, v0

    sget v0, Lrrrrrr/rcrcrr;->b044Aъ044A044A044Aъ:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lrrrrrr/rcrcrr;->bъъъъъ044A()I

    move-result v0

    sput v0, Lrrrrrr/rcrcrr;->bъъ044A044A044Aъ:I

    const/16 v0, 0x5f

    sput v0, Lrrrrrr/rcrcrr;->b044Aъ044A044A044Aъ:I

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lrrrrrr/crrcrr;)V
    .locals 1

    sget p1, Lrrrrrr/rcrcrr;->bъъ044A044A044Aъ:I

    invoke-static {}, Lrrrrrr/rcrcrr;->b044Aъъъъ044A()I

    move-result v0

    add-int/2addr p1, v0

    sget v0, Lrrrrrr/rcrcrr;->bъъ044A044A044Aъ:I

    mul-int p1, p1, v0

    invoke-static {}, Lrrrrrr/rcrcrr;->bъ044Aъъъ044A()I

    move-result v0

    rem-int/2addr p1, v0

    sget v0, Lrrrrrr/rcrcrr;->b044Aъ044A044A044Aъ:I

    if-eq p1, v0, :cond_0

    invoke-static {}, Lrrrrrr/rcrcrr;->bъъъъъ044A()I

    move-result p1

    sput p1, Lrrrrrr/rcrcrr;->bъъ044A044A044Aъ:I

    invoke-static {}, Lrrrrrr/rcrcrr;->bъъъъъ044A()I

    move-result p1

    sput p1, Lrrrrrr/rcrcrr;->b044Aъ044A044A044Aъ:I

    :cond_0
    invoke-direct {p0}, Lrrrrrr/rcrcrr;-><init>()V

    return-void
.end method

.method public static b044Aъъъъ044A()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bъ044Aъъъ044A()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static bъъъъъ044A()I
    .locals 1

    const/16 v0, 0xd

    return v0
.end method
