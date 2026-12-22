.class public final Lcom/google/android/gms/internal/jb;
.super Ljava/lang/Object;


# static fields
.field static final HA:I

.field public static final HB:[I

.field public static final HC:[J

.field public static final HD:[F

.field public static final HE:[D

.field public static final HF:[Z

.field public static final HG:[Ljava/lang/String;

.field public static final HH:[[B

.field public static final HI:[B

.field static final Hx:I

.field static final Hy:I

.field static final Hz:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/jb;->g(II)I

    move-result v2

    sput v2, Lcom/google/android/gms/internal/jb;->Hx:I

    const/4 v2, 0x4

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/jb;->g(II)I

    move-result v0

    sput v0, Lcom/google/android/gms/internal/jb;->Hy:I

    const/4 v0, 0x2

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/jb;->g(II)I

    move-result v3

    sput v3, Lcom/google/android/gms/internal/jb;->Hz:I

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/jb;->g(II)I

    move-result v0

    sput v0, Lcom/google/android/gms/internal/jb;->HA:I

    new-array v0, v2, [I

    sput-object v0, Lcom/google/android/gms/internal/jb;->HB:[I

    new-array v0, v2, [J

    sput-object v0, Lcom/google/android/gms/internal/jb;->HC:[J

    new-array v0, v2, [F

    sput-object v0, Lcom/google/android/gms/internal/jb;->HD:[F

    new-array v0, v2, [D

    sput-object v0, Lcom/google/android/gms/internal/jb;->HE:[D

    new-array v0, v2, [Z

    sput-object v0, Lcom/google/android/gms/internal/jb;->HF:[Z

    new-array v0, v2, [Ljava/lang/String;

    sput-object v0, Lcom/google/android/gms/internal/jb;->HG:[Ljava/lang/String;

    new-array v0, v2, [[B

    sput-object v0, Lcom/google/android/gms/internal/jb;->HH:[[B

    new-array v0, v2, [B

    sput-object v0, Lcom/google/android/gms/internal/jb;->HI:[B

    return-void
.end method

.method public static a(Lcom/google/android/gms/internal/iw;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/iw;->bJ(I)Z

    move-result p0

    return p0
.end method

.method static bS(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x7

    return p0
.end method

.method public static bT(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x3

    return p0
.end method

.method static g(II)I
    .locals 0

    shl-int/lit8 p0, p0, 0x3

    or-int/2addr p0, p1

    return p0
.end method
