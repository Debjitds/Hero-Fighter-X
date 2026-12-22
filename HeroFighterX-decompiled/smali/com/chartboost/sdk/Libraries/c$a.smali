.class public final enum Lcom/chartboost/sdk/Libraries/c$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Libraries/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chartboost/sdk/Libraries/c$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/Libraries/c$a;

.field public static final enum b:Lcom/chartboost/sdk/Libraries/c$a;

.field public static final enum c:Lcom/chartboost/sdk/Libraries/c$a;

.field public static final enum d:Lcom/chartboost/sdk/Libraries/c$a;

.field public static final enum e:Lcom/chartboost/sdk/Libraries/c$a;

.field private static final synthetic g:[Lcom/chartboost/sdk/Libraries/c$a;


# instance fields
.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/chartboost/sdk/Libraries/c$a;

    const-string v1, "PRELOAD"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/chartboost/sdk/Libraries/c$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/c$a;->a:Lcom/chartboost/sdk/Libraries/c$a;

    new-instance v1, Lcom/chartboost/sdk/Libraries/c$a;

    const-string v4, "LOADING"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/chartboost/sdk/Libraries/c$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/chartboost/sdk/Libraries/c$a;->b:Lcom/chartboost/sdk/Libraries/c$a;

    new-instance v4, Lcom/chartboost/sdk/Libraries/c$a;

    const-string v6, "UNKNOWN"

    const/4 v7, 0x2

    invoke-direct {v4, v6, v7, v3}, Lcom/chartboost/sdk/Libraries/c$a;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/chartboost/sdk/Libraries/c$a;->c:Lcom/chartboost/sdk/Libraries/c$a;

    new-instance v3, Lcom/chartboost/sdk/Libraries/c$a;

    const-string v6, "TRACKING_ENABLED"

    const/4 v8, 0x3

    invoke-direct {v3, v6, v8, v2}, Lcom/chartboost/sdk/Libraries/c$a;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/chartboost/sdk/Libraries/c$a;->d:Lcom/chartboost/sdk/Libraries/c$a;

    new-instance v6, Lcom/chartboost/sdk/Libraries/c$a;

    const-string v9, "TRACKING_DISABLED"

    const/4 v10, 0x4

    invoke-direct {v6, v9, v10, v5}, Lcom/chartboost/sdk/Libraries/c$a;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/chartboost/sdk/Libraries/c$a;->e:Lcom/chartboost/sdk/Libraries/c$a;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/chartboost/sdk/Libraries/c$a;

    aput-object v0, v9, v2

    aput-object v1, v9, v5

    aput-object v4, v9, v7

    aput-object v3, v9, v8

    aput-object v6, v9, v10

    sput-object v9, Lcom/chartboost/sdk/Libraries/c$a;->g:[Lcom/chartboost/sdk/Libraries/c$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/chartboost/sdk/Libraries/c$a;->f:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/c$a;
    .locals 1

    const-class v0, Lcom/chartboost/sdk/Libraries/c$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chartboost/sdk/Libraries/c$a;

    return-object p0
.end method

.method public static values()[Lcom/chartboost/sdk/Libraries/c$a;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/c$a;->g:[Lcom/chartboost/sdk/Libraries/c$a;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/Libraries/c$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/Libraries/c$a;

    return-object v0
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/Libraries/c$a;->f:I

    return v0
.end method

.method public b()Z
    .locals 2

    iget v0, p0, Lcom/chartboost/sdk/Libraries/c$a;->f:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
