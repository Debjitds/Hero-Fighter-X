.class final enum Lcom/facebook/TestSession$Mode;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/facebook/TestSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/facebook/TestSession$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/facebook/TestSession$Mode;

.field public static final enum PRIVATE:Lcom/facebook/TestSession$Mode;

.field public static final enum SHARED:Lcom/facebook/TestSession$Mode;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/facebook/TestSession$Mode;

    const-string v1, "PRIVATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/facebook/TestSession$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/facebook/TestSession$Mode;->PRIVATE:Lcom/facebook/TestSession$Mode;

    new-instance v1, Lcom/facebook/TestSession$Mode;

    const-string v3, "SHARED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/facebook/TestSession$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/facebook/TestSession$Mode;->SHARED:Lcom/facebook/TestSession$Mode;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/facebook/TestSession$Mode;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/facebook/TestSession$Mode;->$VALUES:[Lcom/facebook/TestSession$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/facebook/TestSession$Mode;
    .locals 1

    const-class v0, Lcom/facebook/TestSession$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/facebook/TestSession$Mode;

    return-object p0
.end method

.method public static values()[Lcom/facebook/TestSession$Mode;
    .locals 1

    sget-object v0, Lcom/facebook/TestSession$Mode;->$VALUES:[Lcom/facebook/TestSession$Mode;

    invoke-virtual {v0}, [Lcom/facebook/TestSession$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/facebook/TestSession$Mode;

    return-object v0
.end method
