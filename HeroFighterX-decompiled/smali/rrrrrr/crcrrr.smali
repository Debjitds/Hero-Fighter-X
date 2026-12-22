.class public Lrrrrrr/crcrrr;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "crcrrr"
.end annotation


# static fields
.field public static b042704270427ЧЧЧ:I = 0x2

.field public static b04270427ЧЧЧЧ:I = 0x0

.field public static bЧ0427ЧЧЧЧ:I = 0x30

.field public static bЧЧ0427ЧЧЧ:I = 0x1


# instance fields
.field public final synthetic b04440444ф0444фф:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;


# direct methods
.method public constructor <init>(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V
    .locals 1

    iput-object p1, p0, Lrrrrrr/crcrrr;->b04440444ф0444фф:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    sget p1, Lrrrrrr/crcrrr;->bЧ0427ЧЧЧЧ:I

    sget v0, Lrrrrrr/crcrrr;->bЧЧ0427ЧЧЧ:I

    add-int/2addr v0, p1

    mul-int v0, v0, p1

    invoke-static {}, Lrrrrrr/crcrrr;->b0427Ч0427ЧЧЧ()I

    move-result p1

    rem-int/2addr v0, p1

    sget p1, Lrrrrrr/crcrrr;->b04270427ЧЧЧЧ:I

    if-eq v0, p1, :cond_0

    invoke-static {}, Lrrrrrr/crcrrr;->bЧ04270427ЧЧЧ()I

    move-result p1

    sput p1, Lrrrrrr/crcrrr;->bЧ0427ЧЧЧЧ:I

    invoke-static {}, Lrrrrrr/crcrrr;->bЧ04270427ЧЧЧ()I

    move-result p1

    sput p1, Lrrrrrr/crcrrr;->b04270427ЧЧЧЧ:I

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b0427Ч0427ЧЧЧ()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static bЧ04270427ЧЧЧ()I
    .locals 1

    const/16 v0, 0xf

    return v0
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lrrrrrr/crcrrr;->b04440444ф0444фф:Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;

    sget v1, Lrrrrrr/crcrrr;->bЧ0427ЧЧЧЧ:I

    sget v2, Lrrrrrr/crcrrr;->bЧЧ0427ЧЧЧ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lrrrrrr/crcrrr;->b042704270427ЧЧЧ:I

    rem-int/2addr v2, v1

    sget v1, Lrrrrrr/crcrrr;->b04270427ЧЧЧЧ:I

    if-eq v2, v1, :cond_0

    invoke-static {}, Lrrrrrr/crcrrr;->bЧ04270427ЧЧЧ()I

    move-result v1

    sput v1, Lrrrrrr/crcrrr;->bЧ0427ЧЧЧЧ:I

    const/16 v1, 0x28

    sput v1, Lrrrrrr/crcrrr;->b04270427ЧЧЧЧ:I

    :cond_0
    invoke-static {v0}, Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;->bБ0411Б0411Б0411(Lcom/immersion/hapticmediasdk/controllers/HapticPlaybackThread;)V

    return-void
.end method
