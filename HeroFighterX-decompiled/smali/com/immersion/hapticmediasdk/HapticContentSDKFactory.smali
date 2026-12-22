.class public Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HapticContentSDKFactory"

.field public static b04460446044604460446ц:I = 0x13

.field public static b0446цццц0446:I = 0x2

.field public static bццццц0446:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->b04460446044604460446ц:I

    sget v1, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->bццццц0446:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->b0446цццц0446:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->bц0446ццц0446()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->b04460446044604460446ц:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->bц0446ццц0446()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->bццццц0446:I

    :cond_0
    return-void
.end method

.method public static GetNewSDKInstance(ILandroid/content/Context;)Lcom/immersion/hapticmediasdk/HapticContentSDK;
    .locals 4

    invoke-static {}, Lcom/immersion/content/EndpointWarp;->loadSharedLibrary()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const-string v0, "HapticContentSDKFactory"

    if-nez p1, :cond_1

    const-string p0, "Failed to create a Haptic Content SDK instance. invalid context: null"

    :goto_0
    invoke-static {v0, p0}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    if-eqz p0, :cond_2

    const-string p0, "Failed to create a Haptic Content SDK instance. Invalid mode"

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;

    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/MediaPlaybackSDK;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->bБ04110411Б04110411()I

    move-result p1

    if-eqz p1, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to create Haptic Content SDK instance. error="

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->b04460446044604460446ц:I

    sget v3, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->bццццц0446:I

    add-int/2addr v3, v2

    mul-int v2, v2, v3

    sget v3, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->b0446цццц0446:I

    rem-int/2addr v2, v3

    if-eqz v2, :cond_3

    const/16 v2, 0x2a

    sput v2, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->b04460446044604460446ц:I

    const/16 v2, 0x5c

    sput v2, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->bццццц0446:I

    :cond_3
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_4
    const-string p1, "Haptic Content SDK instance was created successfully"

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static bц0446ццц0446()I
    .locals 1

    const/16 v0, 0x60

    return v0
.end method
