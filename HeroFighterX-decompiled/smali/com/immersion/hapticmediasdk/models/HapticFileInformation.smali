.class public Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;,
        Lrrrrrr/rrrcrr;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;

.field public static b04210421С04210421С:I = 0x0

.field public static b0421С042104210421С:I = 0x2

.field public static bС0421042104210421С:I = 0x1

.field public static bС0421С04210421С:I = 0x51


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:[I

.field private j:I

.field private k:I

.field private l:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bСС042104210421С()I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v1

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v0, v1, :cond_0

    const/16 v0, 0x51

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v0, 0x4f

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    new-instance v0, Lrrrrrr/rrrcrr;

    invoke-direct {v0}, Lrrrrrr/rrrcrr;-><init>()V

    sput-object v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bСС042104210421С()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x6

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v0, 0x17

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->a:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->c:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->d:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->f:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->g:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->h:I

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bССССС0421()I

    move-result v0

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->h:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->i:[I

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->h:I

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->i:[I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->j:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->k:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->l:I

    return-void
.end method

.method private constructor <init>(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bХХХ0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0425ХХ0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bХ0425Х0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->c:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04250425Х0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->d:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bХХ04250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->e:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0425Х04250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->f:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bХ042504250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->g:I

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0425042504250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->h:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bХХХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->i:[I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0425ХХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->j:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bХ0425ХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result v0

    iput v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->k:I

    invoke-static {p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04250425ХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I

    move-result p1

    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->l:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;Lrrrrrr/rrrcrr;)V
    .locals 1

    sget p2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v0, p2

    mul-int p2, p2, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421СССС0421()I

    move-result v0

    rem-int/2addr p2, v0

    if-eqz p2, :cond_0

    const/16 p2, 0x2a

    sput p2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result p2

    sput p2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;-><init>(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)V

    return-void
.end method

.method public static b04210421042104210421С()I
    .locals 1

    const/16 v0, 0x17

    return v0
.end method

.method public static b0421СССС0421()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static bСС042104210421С()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bССССС0421()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public describeContents()I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v0, 0x48

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getActuatorArray()[I
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->i:[I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421СССС0421()I

    move-result v1

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v2, v1, :cond_0

    const/4 v1, 0x6

    sput v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v1, 0x3f

    sput v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    return-object v0
.end method

.method public getBitsPerSample()I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bСС042104210421С()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v0, 0x42

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->g:I

    return v0
.end method

.method public getCompressionScheme()I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bСС042104210421С()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v0, v1, :cond_0

    const/16 v0, 0x2b

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v0, 0x5e

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->j:I

    return v0
.end method

.method public getEncoding()I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v0, 0x50

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->e:I

    return v0
.end method

.method public getFileLength()I
    .locals 1

    :try_start_0
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b:I

    return v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421СССС0421()I

    move-result v0

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getHapticDataLength()I
    .locals 1

    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->k:I

    return v0
.end method

.method public getHapticDataStartByteOffset()I
    .locals 1

    :try_start_0
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/16 v0, 0x52

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    :try_start_1
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    :try_start_2
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->l:I

    return v0
.end method

.method public getMajorVersion()I
    .locals 1

    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->c:I

    return v0
.end method

.method public getMinorVersion()I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->d:I

    return v0
.end method

.method public getNumberOfChannels()I
    .locals 3

    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->h:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    sget v2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421042104210421С:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq v2, v1, :cond_0

    const/16 v1, 0x42

    sput v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 v1, 0xb

    sput v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    return v0
.end method

.method public getSampleHertz()I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bСС042104210421С()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->f:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->d:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    sget p2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bСС042104210421С()I

    move-result v0

    add-int/2addr p2, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    mul-int p2, p2, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b0421С042104210421С:I

    rem-int/2addr p2, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    if-eq p2, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421042104210421С()I

    move-result p2

    sput p2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->bС0421С04210421С:I

    const/16 p2, 0x52

    sput p2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->b04210421С04210421С:I

    :cond_0
    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->e:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->f:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->g:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->h:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p2, 0x0

    :goto_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->h:I

    if-ge p2, v0, :cond_1

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->i:[I

    aget v0, v0, p2

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->j:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->k:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->l:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
