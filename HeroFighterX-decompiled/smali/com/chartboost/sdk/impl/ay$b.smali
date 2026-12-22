.class public final enum Lcom/chartboost/sdk/impl/ay$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chartboost/sdk/impl/ay$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/ay$b;

.field public static final enum b:Lcom/chartboost/sdk/impl/ay$b;

.field public static final enum c:Lcom/chartboost/sdk/impl/ay$b;

.field public static final enum d:Lcom/chartboost/sdk/impl/ay$b;

.field private static final synthetic f:[Lcom/chartboost/sdk/impl/ay$b;


# instance fields
.field private e:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/chartboost/sdk/impl/ay$b;

    const/4 v1, -0x1

    const-string v2, "CONNECTION_UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/chartboost/sdk/impl/ay$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/chartboost/sdk/impl/ay$b;->a:Lcom/chartboost/sdk/impl/ay$b;

    new-instance v1, Lcom/chartboost/sdk/impl/ay$b;

    const-string v2, "CONNECTION_ERROR"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3}, Lcom/chartboost/sdk/impl/ay$b;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/chartboost/sdk/impl/ay$b;->b:Lcom/chartboost/sdk/impl/ay$b;

    new-instance v2, Lcom/chartboost/sdk/impl/ay$b;

    const-string v5, "CONNECTION_WIFI"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v4}, Lcom/chartboost/sdk/impl/ay$b;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/chartboost/sdk/impl/ay$b;->c:Lcom/chartboost/sdk/impl/ay$b;

    new-instance v5, Lcom/chartboost/sdk/impl/ay$b;

    const-string v7, "CONNECTION_MOBILE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v6}, Lcom/chartboost/sdk/impl/ay$b;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/chartboost/sdk/impl/ay$b;->d:Lcom/chartboost/sdk/impl/ay$b;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/chartboost/sdk/impl/ay$b;

    aput-object v0, v7, v3

    aput-object v1, v7, v4

    aput-object v2, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/chartboost/sdk/impl/ay$b;->f:[Lcom/chartboost/sdk/impl/ay$b;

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

    iput p3, p0, Lcom/chartboost/sdk/impl/ay$b;->e:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/ay$b;
    .locals 1

    const-class v0, Lcom/chartboost/sdk/impl/ay$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chartboost/sdk/impl/ay$b;

    return-object p0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/ay$b;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ay$b;->f:[Lcom/chartboost/sdk/impl/ay$b;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/ay$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/ay$b;

    return-object v0
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/ay$b;->e:I

    return v0
.end method
