.class public final enum Lcom/chartboost/sdk/impl/bh$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chartboost/sdk/impl/bh$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum b:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum c:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum d:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum e:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum f:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum g:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum h:Lcom/chartboost/sdk/impl/bh$b;

.field public static final enum i:Lcom/chartboost/sdk/impl/bh$b;

.field private static final synthetic j:[Lcom/chartboost/sdk/impl/bh$b;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v0, Lcom/chartboost/sdk/impl/bh$b;

    const-string v1, "CBAnimationTypePerspectiveRotate"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/impl/bh$b;->a:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v1, Lcom/chartboost/sdk/impl/bh$b;

    const-string v3, "CBAnimationTypeBounce"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chartboost/sdk/impl/bh$b;->b:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v3, Lcom/chartboost/sdk/impl/bh$b;

    const-string v5, "CBAnimationTypePerspectiveZoom"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/chartboost/sdk/impl/bh$b;->c:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v5, Lcom/chartboost/sdk/impl/bh$b;

    const-string v7, "CBAnimationTypeSlideFromTop"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/chartboost/sdk/impl/bh$b;->d:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v7, Lcom/chartboost/sdk/impl/bh$b;

    const-string v9, "CBAnimationTypeSlideFromBottom"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/chartboost/sdk/impl/bh$b;->e:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v9, Lcom/chartboost/sdk/impl/bh$b;

    const-string v11, "CBAnimationTypeFade"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/chartboost/sdk/impl/bh$b;->f:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v11, Lcom/chartboost/sdk/impl/bh$b;

    const-string v13, "CBAnimationTypeNone"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/chartboost/sdk/impl/bh$b;->g:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v13, Lcom/chartboost/sdk/impl/bh$b;

    const-string v15, "CBAnimationTypeSlideFromLeft"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/chartboost/sdk/impl/bh$b;->h:Lcom/chartboost/sdk/impl/bh$b;

    new-instance v15, Lcom/chartboost/sdk/impl/bh$b;

    const/16 v17, 0x7

    const-string v2, "CBAnimationTypeSlideFromRight"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/chartboost/sdk/impl/bh$b;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/chartboost/sdk/impl/bh$b;->i:Lcom/chartboost/sdk/impl/bh$b;

    const/16 v2, 0x9

    new-array v2, v2, [Lcom/chartboost/sdk/impl/bh$b;

    aput-object v0, v2, v16

    aput-object v1, v2, v18

    aput-object v3, v2, v6

    aput-object v5, v2, v8

    aput-object v7, v2, v10

    aput-object v9, v2, v12

    aput-object v11, v2, v14

    aput-object v13, v2, v17

    aput-object v15, v2, v4

    sput-object v2, Lcom/chartboost/sdk/impl/bh$b;->j:[Lcom/chartboost/sdk/impl/bh$b;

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

.method public static a(I)Lcom/chartboost/sdk/impl/bh$b;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    if-lez p0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/impl/bh$b;->values()[Lcom/chartboost/sdk/impl/bh$b;

    move-result-object v1

    array-length v1, v1

    if-gt p0, v1, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/impl/bh$b;->values()[Lcom/chartboost/sdk/impl/bh$b;

    move-result-object v0

    add-int/lit8 p0, p0, -0x1

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bh$b;
    .locals 1

    const-class v0, Lcom/chartboost/sdk/impl/bh$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chartboost/sdk/impl/bh$b;

    return-object p0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/bh$b;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bh$b;->j:[Lcom/chartboost/sdk/impl/bh$b;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/bh$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/bh$b;

    return-object v0
.end method
