.class public Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field public static b04210421С0421СС:I = 0x1

.field public static b0421С04210421СС:I = 0x0

.field public static bС0421С0421СС:I = 0x42

.field public static bСС04210421СС:I = 0x2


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
.method public constructor <init>()V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x2f

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x3c

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b0421042104210421СС()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static b0421С0421С0421С()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic b0425042504250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    :try_start_0
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "divide by zero"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->h:I

    return p0
.end method

.method public static synthetic b04250425Х0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->d:I

    return p0
.end method

.method public static synthetic b04250425ХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x37

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x13

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->l:I

    return p0
.end method

.method public static synthetic b0425Х04250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    :try_start_0
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "divide by zero"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->f:I

    return p0
.end method

.method public static synthetic b0425ХХ0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С0421С0421С()I

    move-result v0

    if-eq v1, v0, :cond_0

    const/16 v0, 0x29

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x24

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b:I

    return p0
.end method

.method public static synthetic b0425ХХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->j:I

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС0421С0421С()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x54

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    return p0
.end method

.method public static bС042104210421СС()I
    .locals 1

    const/16 v0, 0x3d

    return v0
.end method

.method public static bСС0421С0421С()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic bХ042504250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 0

    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->g:I

    return p0
.end method

.method public static synthetic bХ0425Х0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v1

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->c:I

    return p0
.end method

.method public static synthetic bХ0425ХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0xd

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->k:I

    return p0
.end method

.method public static synthetic bХХ04250425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)I
    .locals 2

    iget p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->e:I

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС0421С0421С()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x4c

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x5d

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    return p0
.end method

.method public static synthetic bХХХ0425Х0425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->a:Ljava/lang/String;

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x3a

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    return-object p0
.end method

.method public static synthetic bХХХХ04250425(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;)[I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421042104210421СС()I

    move-result v1

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iget-object p0, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->i:[I

    return-object p0
.end method


# virtual methods
.method public build()Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    new-instance v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;-><init>(Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;Lrrrrrr/rrrcrr;)V

    return-object v0
.end method

.method public setActuatorArray([I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС0421С0421С()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x35

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput-object p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->i:[I

    return-object p0
.end method

.method public setBitsPerSample(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС0421С0421С()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421042104210421СС()I

    move-result v1

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x47

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x29

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->g:I

    return-object p0
.end method

.method public setCompressionScheme(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС0421С0421С()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->j:I

    return-object p0
.end method

.method public setEncoding(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v1

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x62

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->e:I

    return-object p0
.end method

.method public setFilePath(Ljava/lang/String;)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 0

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->a:Ljava/lang/String;

    return-object p0
.end method

.method public setHapticDataLength(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С0421С0421С()I

    move-result v0

    if-eq v1, v0, :cond_0

    const/16 v0, 0xe

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->k:I

    return-object p0
.end method

.method public setHapticDataStartByteOffset(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->l:I

    return-object p0
.end method

.method public setMajorVersion(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 1

    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->c:I

    sget p1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v0, p1

    mul-int v0, v0, p1

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421042104210421СС()I

    move-result p1

    rem-int/2addr v0, p1

    sget p1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v0, p1, :cond_0

    const/16 p1, 0x12

    sput p1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sput p1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    return-object p0
.end method

.method public setMinorVersion(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x29

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->d:I

    return-object p0
.end method

.method public setNumberOfChannels(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С0421С0421С()I

    move-result v0

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    const/16 v0, 0x20

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->h:I

    return-object p0
.end method

.method public setSampleHertz(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 1

    :try_start_0
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    :try_start_1
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/16 v0, 0x35

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->f:I

    return-object p0
.end method

.method public setTotalFileLength(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    sget v1, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b04210421С0421СС:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bСС04210421СС:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    if-eq v1, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС0421С0421СС:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->bС042104210421СС()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b0421С04210421СС:I

    :cond_0
    iput p1, p0, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->b:I

    return-object p0
.end method
