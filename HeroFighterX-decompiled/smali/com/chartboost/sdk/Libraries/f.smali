.class public final enum Lcom/chartboost/sdk/Libraries/f;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chartboost/sdk/Libraries/f;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/Libraries/f;

.field public static final enum b:Lcom/chartboost/sdk/Libraries/f;

.field public static final enum c:Lcom/chartboost/sdk/Libraries/f;

.field public static final enum d:Lcom/chartboost/sdk/Libraries/f;

.field public static final e:Lcom/chartboost/sdk/Libraries/f;

.field public static final f:Lcom/chartboost/sdk/Libraries/f;

.field public static final g:Lcom/chartboost/sdk/Libraries/f;

.field public static final h:Lcom/chartboost/sdk/Libraries/f;

.field private static final synthetic i:[Lcom/chartboost/sdk/Libraries/f;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/chartboost/sdk/Libraries/f;

    const-string v1, "PORTRAIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/f;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/f;->a:Lcom/chartboost/sdk/Libraries/f;

    new-instance v1, Lcom/chartboost/sdk/Libraries/f;

    const-string v3, "LANDSCAPE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/chartboost/sdk/Libraries/f;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/chartboost/sdk/Libraries/f;->b:Lcom/chartboost/sdk/Libraries/f;

    new-instance v3, Lcom/chartboost/sdk/Libraries/f;

    const-string v5, "PORTRAIT_REVERSE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/chartboost/sdk/Libraries/f;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/chartboost/sdk/Libraries/f;->c:Lcom/chartboost/sdk/Libraries/f;

    new-instance v5, Lcom/chartboost/sdk/Libraries/f;

    const-string v7, "LANDSCAPE_REVERSE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/chartboost/sdk/Libraries/f;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/chartboost/sdk/Libraries/f;->d:Lcom/chartboost/sdk/Libraries/f;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/chartboost/sdk/Libraries/f;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/chartboost/sdk/Libraries/f;->i:[Lcom/chartboost/sdk/Libraries/f;

    sput-object v3, Lcom/chartboost/sdk/Libraries/f;->e:Lcom/chartboost/sdk/Libraries/f;

    sput-object v0, Lcom/chartboost/sdk/Libraries/f;->f:Lcom/chartboost/sdk/Libraries/f;

    sput-object v1, Lcom/chartboost/sdk/Libraries/f;->g:Lcom/chartboost/sdk/Libraries/f;

    sput-object v5, Lcom/chartboost/sdk/Libraries/f;->h:Lcom/chartboost/sdk/Libraries/f;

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

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/f;
    .locals 1

    const-class v0, Lcom/chartboost/sdk/Libraries/f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chartboost/sdk/Libraries/f;

    return-object p0
.end method

.method public static values()[Lcom/chartboost/sdk/Libraries/f;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->i:[Lcom/chartboost/sdk/Libraries/f;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/Libraries/f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/Libraries/f;

    return-object v0
.end method


# virtual methods
.method public a()Lcom/chartboost/sdk/Libraries/f;
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/Libraries/f$1;->a:[I

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/f;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->g:Lcom/chartboost/sdk/Libraries/f;

    return-object v0

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->f:Lcom/chartboost/sdk/Libraries/f;

    return-object v0

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->h:Lcom/chartboost/sdk/Libraries/f;

    return-object v0

    :cond_2
    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->e:Lcom/chartboost/sdk/Libraries/f;

    return-object v0
.end method

.method public b()Z
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->a:Lcom/chartboost/sdk/Libraries/f;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->c:Lcom/chartboost/sdk/Libraries/f;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public c()Z
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->b:Lcom/chartboost/sdk/Libraries/f;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/chartboost/sdk/Libraries/f;->d:Lcom/chartboost/sdk/Libraries/f;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
