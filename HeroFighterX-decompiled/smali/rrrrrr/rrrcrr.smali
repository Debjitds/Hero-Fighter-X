.class public final Lrrrrrr/rrrcrr;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "rrrcrr"
.end annotation


# static fields
.field public static b0446ц04460446ц0446:I = 0x0

.field public static bц044604460446ц0446:I = 0x1

.field public static bц0446цц04460446:I = 0x2

.field public static bцц04460446ц0446:I = 0x54


# direct methods
.method public constructor <init>()V
    .locals 2

    sget v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    sget v1, Lrrrrrr/rrrcrr;->bц044604460446ц0446:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    invoke-static {}, Lrrrrrr/rrrcrr;->b0446044604460446ц0446()I

    move-result v0

    rem-int/2addr v1, v0

    sget v0, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v0

    sput v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v0

    sput v0, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b0446044604460446ц0446()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static b04460446цц04460446()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static b0446ццц04460446()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bцццц04460446()I
    .locals 1

    const/16 v0, 0x36

    return v0
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
    .locals 2

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v0

    invoke-static {}, Lrrrrrr/rrrcrr;->b0446ццц04460446()I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v1

    mul-int v0, v0, v1

    sget v1, Lrrrrrr/rrrcrr;->bц0446цц04460446:I

    rem-int/2addr v0, v1

    sget v1, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v0

    sput v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v0

    sput v0, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    :cond_0
    new-instance v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-direct {v0, p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 2

    invoke-virtual {p0, p1}, Lrrrrrr/rrrcrr;->createFromParcel(Landroid/os/Parcel;)Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    move-result-object p1

    sget v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    sget v1, Lrrrrrr/rrrcrr;->bц044604460446ц0446:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    invoke-static {}, Lrrrrrr/rrrcrr;->b0446044604460446ц0446()I

    move-result v0

    rem-int/2addr v1, v0

    invoke-static {}, Lrrrrrr/rrrcrr;->b04460446цц04460446()I

    move-result v0

    if-eq v1, v0, :cond_0

    const/16 v0, 0x2e

    sput v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v0

    sput v0, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    :cond_0
    return-object p1
.end method

.method public newArray(I)[Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
    .locals 2

    new-array p1, p1, [Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    sget v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    sget v1, Lrrrrrr/rrrcrr;->bц044604460446ц0446:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lrrrrrr/rrrcrr;->bц0446цц04460446:I

    rem-int/2addr v1, v0

    sget v0, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x20

    sput v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    const/16 v0, 0x50

    sput v0, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    :cond_0
    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 2

    sget v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    sget v1, Lrrrrrr/rrrcrr;->bц044604460446ц0446:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lrrrrrr/rrrcrr;->bц0446цц04460446:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lrrrrrr/rrrcrr;->bцццц04460446()I

    move-result v0

    sput v0, Lrrrrrr/rrrcrr;->bцц04460446ц0446:I

    const/16 v0, 0x2f

    sput v0, Lrrrrrr/rrrcrr;->b0446ц04460446ц0446:I

    :cond_0
    invoke-virtual {p0, p1}, Lrrrrrr/rrrcrr;->newArray(I)[Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    move-result-object p1

    return-object p1
.end method
