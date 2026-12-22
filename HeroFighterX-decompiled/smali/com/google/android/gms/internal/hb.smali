.class public final Lcom/google/android/gms/internal/hb;
.super Lcom/google/android/gms/internal/gs;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;


# static fields
.field private static final AJ:Lcom/google/android/gms/internal/hb;

.field public static final CREATOR:Lcom/google/android/gms/internal/hc;


# instance fields
.field private final AK:[Lcom/google/android/gms/internal/hd;

.field private final AL:[F

.field final kg:I

.field private final vO:J


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/google/android/gms/internal/hc;

    invoke-direct {v0}, Lcom/google/android/gms/internal/hc;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/hb;->CREATOR:Lcom/google/android/gms/internal/hc;

    new-instance v1, Lcom/google/android/gms/internal/hb;

    const/4 v0, 0x0

    new-array v3, v0, [Lcom/google/android/gms/internal/hd;

    new-array v4, v0, [F

    const-wide/16 v5, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/hb;-><init>(I[Lcom/google/android/gms/internal/hd;[FJ)V

    sput-object v1, Lcom/google/android/gms/internal/hb;->AJ:Lcom/google/android/gms/internal/hb;

    return-void
.end method

.method constructor <init>(I[Lcom/google/android/gms/internal/hd;[FJ)V
    .locals 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/gs;-><init>()V

    array-length v0, p2

    array-length v1, p3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "mismatched places to probabilities arrays"

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/eg;->b(ZLjava/lang/Object;)V

    iput p1, p0, Lcom/google/android/gms/internal/hb;->kg:I

    iput-object p2, p0, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    iput-object p3, p0, Lcom/google/android/gms/internal/hb;->AL:[F

    iput-wide p4, p0, Lcom/google/android/gms/internal/hb;->vO:J

    return-void
.end method


# virtual methods
.method public dU()[Lcom/google/android/gms/internal/hd;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    return-object v0
.end method

.method public dV()[F
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hb;->AL:[F

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/google/android/gms/internal/hb;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/google/android/gms/internal/hb;

    iget-object v1, p0, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    iget-object v3, p1, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/hb;->AL:[F

    iget-object p1, p1, Lcom/google/android/gms/internal/hb;->AL:[F

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getTimestampMillis()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/hb;->vO:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    iget-object v1, p0, Lcom/google/android/gms/internal/hb;->AL:[F

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    invoke-static {v2}, Lcom/google/android/gms/internal/ee;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PlaceEstimate{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lcom/google/android/gms/internal/hb;->AL:[F

    aget v3, v3, v2

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget-object v4, p0, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lcom/google/android/gms/internal/hd;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v1

    const/4 v3, 0x1

    aput-object v4, v5, v3

    const-string v4, "(%f, %s)"

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/google/android/gms/internal/hb;->AK:[Lcom/google/android/gms/internal/hd;

    array-length v4, v4

    sub-int/2addr v4, v3

    if-eq v2, v4, :cond_0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/hc;->a(Lcom/google/android/gms/internal/hb;Landroid/os/Parcel;I)V

    return-void
.end method
