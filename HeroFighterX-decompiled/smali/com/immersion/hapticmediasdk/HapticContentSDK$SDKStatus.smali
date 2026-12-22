.class public final enum Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/immersion/hapticmediasdk/HapticContentSDK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SDKStatus"
.end annotation


# static fields
.field public static final enum DISPOSED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum INITIALIZED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum NOT_INITIALIZED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum PAUSED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum PAUSED_DUE_TO_BUFFERING:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum PAUSED_DUE_TO_TIMEOUT:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum PLAYING:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum STOPPED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static final enum STOPPED_DUE_TO_ERROR:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field private static final synthetic a:[Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

.field public static b04170417ЗЗЗЗ:I = 0x0

.field public static b0417ЗЗЗЗЗ:I = 0x2

.field public static b044Aъ044A044A044A044A:I = 0x6

.field public static bъ044A044A044A044A044A:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 19

    new-instance v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v1, "NOT_INITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->NOT_INITIALIZED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    new-instance v1, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v3, "INITIALIZED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->INITIALIZED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    new-instance v3, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v5, "PLAYING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->PLAYING:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    new-instance v5, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v7, "STOPPED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->STOPPED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    new-instance v7, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v9, "STOPPED_DUE_TO_ERROR"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->STOPPED_DUE_TO_ERROR:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    new-instance v9, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v11, "PAUSED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->PAUSED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    new-instance v11, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v13, "PAUSED_DUE_TO_TIMEOUT"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->PAUSED_DUE_TO_TIMEOUT:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    new-instance v13, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v15, "PAUSED_DUE_TO_BUFFERING"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->PAUSED_DUE_TO_BUFFERING:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bЗ0417ЗЗЗЗ()I

    move-result v15

    sget v17, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bъ044A044A044A044A044A:I

    add-int v15, v15, v17

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bЗ0417ЗЗЗЗ()I

    move-result v17

    mul-int v15, v15, v17

    sget v17, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b0417ЗЗЗЗЗ:I

    rem-int v15, v15, v17

    const/16 v17, 0x7

    sget v2, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b04170417ЗЗЗЗ:I

    if-eq v15, v2, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bЗ0417ЗЗЗЗ()I

    move-result v2

    sput v2, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bЗ0417ЗЗЗЗ()I

    move-result v2

    sput v2, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b04170417ЗЗЗЗ:I

    :cond_0
    new-instance v2, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const-string v15, "DISPOSED"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v2, v15, v4}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->DISPOSED:Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    const/16 v15, 0x9

    new-array v15, v15, [Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    aput-object v0, v15, v16

    aput-object v1, v15, v18

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    aput-object v11, v15, v14

    aput-object v13, v15, v17

    aput-object v2, v15, v4

    sput-object v15, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->a:[Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static b0417З0417ЗЗЗ()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static bЗ0417ЗЗЗЗ()I
    .locals 1

    const/16 v0, 0x25

    return v0
.end method

.method public static bЗЗ0417ЗЗЗ()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;
    .locals 2

    const-class v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    sget v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bЗЗ0417ЗЗЗ()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b0417ЗЗЗЗЗ:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b04170417ЗЗЗЗ:I

    if-eq v0, v1, :cond_0

    const/16 v0, 0x16

    sput v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    const/4 v0, 0x7

    sput v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b04170417ЗЗЗЗ:I

    :cond_0
    check-cast p0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    return-object p0
.end method

.method public static valueOfCaseInsensitive(Ljava/lang/String;)Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;
    .locals 5

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->values()[Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    sget v3, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    sget v4, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bъ044A044A044A044A044A:I

    add-int/2addr v4, v3

    mul-int v4, v4, v3

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b0417З0417ЗЗЗ()I

    move-result v3

    rem-int/2addr v4, v3

    sget v3, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b04170417ЗЗЗЗ:I

    if-eq v4, v3, :cond_0

    const/16 v3, 0x37

    sput v3, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bЗ0417ЗЗЗЗ()I

    move-result v3

    sput v3, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b04170417ЗЗЗЗ:I

    :cond_0
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static values()[Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    sget v1, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bъ044A044A044A044A044A:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b0417ЗЗЗЗЗ:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bЗ0417ЗЗЗЗ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->b044Aъ044A044A044A044A:I

    const/16 v0, 0x48

    sput v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->bъ044A044A044A044A044A:I

    :cond_0
    sget-object v0, Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->a:[Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    invoke-virtual {v0}, [Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/immersion/hapticmediasdk/HapticContentSDK$SDKStatus;

    return-object v0
.end method
