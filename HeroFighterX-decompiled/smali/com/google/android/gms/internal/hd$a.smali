.class public final Lcom/google/android/gms/internal/hd$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/hd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/hd$a$a;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/google/android/gms/internal/ha;


# instance fields
.field private final Bc:Ljava/lang/String;

.field private final Bd:Ljava/lang/String;

.field private final Be:I

.field final kg:I

.field private final mTag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ha;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ha;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/hd$a;->CREATOR:Lcom/google/android/gms/internal/ha;

    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/hd$a;->kg:I

    iput-object p2, p0, Lcom/google/android/gms/internal/hd$a;->Bc:Ljava/lang/String;

    iput-object p3, p0, Lcom/google/android/gms/internal/hd$a;->mTag:Ljava/lang/String;

    iput-object p4, p0, Lcom/google/android/gms/internal/hd$a;->Bd:Ljava/lang/String;

    iput p5, p0, Lcom/google/android/gms/internal/hd$a;->Be:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public eh()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hd$a;->Bc:Ljava/lang/String;

    return-object v0
.end method

.method public ei()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hd$a;->Bd:Ljava/lang/String;

    return-object v0
.end method

.method public ej()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/hd$a;->Be:I

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/google/android/gms/internal/hd$a;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/google/android/gms/internal/hd$a;

    iget-object v1, p0, Lcom/google/android/gms/internal/hd$a;->Bc:Ljava/lang/String;

    iget-object v3, p1, Lcom/google/android/gms/internal/hd$a;->Bc:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/hd$a;->mTag:Ljava/lang/String;

    iget-object p1, p1, Lcom/google/android/gms/internal/hd$a;->mTag:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/google/android/gms/internal/ee;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hd$a;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    iget-object v0, p0, Lcom/google/android/gms/internal/hd$a;->Bc:Ljava/lang/String;

    iget-object v1, p0, Lcom/google/android/gms/internal/hd$a;->mTag:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/gms/internal/hd$a;->Bd:Ljava/lang/String;

    iget v3, p0, Lcom/google/android/gms/internal/hd$a;->Be:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    invoke-static {v4}, Lcom/google/android/gms/internal/ee;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/google/android/gms/internal/ee;->e(Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "placeId"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd$a;->Bc:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "tag"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd$a;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "callingAppPackageName"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd$a;->Bd:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    iget v1, p0, Lcom/google/android/gms/internal/hd$a;->Be:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "callingAppVersionCode"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ee$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ha;->a(Lcom/google/android/gms/internal/hd$a;Landroid/os/Parcel;I)V

    return-void
.end method
