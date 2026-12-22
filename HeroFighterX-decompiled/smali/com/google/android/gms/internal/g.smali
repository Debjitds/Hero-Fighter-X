.class public Lcom/google/android/gms/internal/g;
.super Lcom/google/android/gms/internal/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/g$a;
    }
.end annotation


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/j;Lcom/google/android/gms/internal/k;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/f;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/j;Lcom/google/android/gms/internal/k;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Landroid/content/Context;)Lcom/google/android/gms/internal/g;
    .locals 3

    new-instance v0, Lcom/google/android/gms/internal/a;

    invoke-direct {v0}, Lcom/google/android/gms/internal/a;-><init>()V

    invoke-static {p0, p1, v0}, Lcom/google/android/gms/internal/g;->a(Ljava/lang/String;Landroid/content/Context;Lcom/google/android/gms/internal/j;)V

    new-instance p0, Lcom/google/android/gms/internal/g;

    new-instance v1, Lcom/google/android/gms/internal/m;

    const/16 v2, 0xef

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/m;-><init>(I)V

    invoke-direct {p0, p1, v0, v1}, Lcom/google/android/gms/internal/g;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/j;Lcom/google/android/gms/internal/k;)V

    return-object p0
.end method


# virtual methods
.method protected b(Landroid/content/Context;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/google/android/gms/internal/f;->b(Landroid/content/Context;)V

    const-wide/16 v0, 0x1

    const/16 v2, 0x1c

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/g;->f(Landroid/content/Context;)Lcom/google/android/gms/internal/g$a;

    move-result-object p1
    :try_end_0
    .catch Lcom/google/android/gms/common/GooglePlayServicesNotAvailableException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/g$a;->isLimitAdTrackingEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    invoke-virtual {p0, v2, v0, v1}, Lcom/google/android/gms/internal/g;->a(IJ)V

    invoke-virtual {p1}, Lcom/google/android/gms/internal/g$a;->getId()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const/16 v0, 0x1e

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/g;->a(ILjava/lang/String;)V

    return-void

    :catch_0
    invoke-virtual {p0, v2, v0, v1}, Lcom/google/android/gms/internal/g;->a(IJ)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method

.method f(Landroid/content/Context;)Lcom/google/android/gms/internal/g$a;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/google/android/gms/common/GooglePlayServicesNotAvailableException;
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient;->getAdvertisingIdInfo(Landroid/content/Context;)Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    move-result-object p1
    :try_end_0
    .catch Lcom/google/android/gms/common/GooglePlayServicesRepairableException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {p1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->getId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "^[a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12}$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x10

    new-array v2, v1, [B

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ge v3, v5, :cond_2

    const/16 v5, 0x8

    if-eq v3, v5, :cond_0

    const/16 v5, 0xd

    if-eq v3, v5, :cond_0

    const/16 v5, 0x12

    if-eq v3, v5, :cond_0

    const/16 v5, 0x17

    if-ne v3, v5, :cond_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v1}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    shl-int/lit8 v5, v5, 0x4

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7, v1}, Ljava/lang/Character;->digit(CI)I

    move-result v7

    add-int/2addr v5, v7

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    add-int/2addr v4, v6

    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/g;->dw:Lcom/google/android/gms/internal/j;

    invoke-interface {v0, v2, v6}, Lcom/google/android/gms/internal/j;->a([BZ)Ljava/lang/String;

    move-result-object v0

    :cond_3
    new-instance v1, Lcom/google/android/gms/internal/g$a;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->isLimitAdTrackingEnabled()Z

    move-result p1

    invoke-direct {v1, p0, v0, p1}, Lcom/google/android/gms/internal/g$a;-><init>(Lcom/google/android/gms/internal/g;Ljava/lang/String;Z)V

    return-object v1

    :catch_0
    move-exception p1

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
