.class final enum Lcom/chartboost/sdk/impl/aw$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/aw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chartboost/sdk/impl/aw$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/aw$b;

.field public static final enum b:Lcom/chartboost/sdk/impl/aw$b;

.field public static final enum c:Lcom/chartboost/sdk/impl/aw$b;

.field public static final enum d:Lcom/chartboost/sdk/impl/aw$b;

.field private static final synthetic g:[Lcom/chartboost/sdk/impl/aw$b;


# instance fields
.field private e:Ljava/lang/String;

.field private f:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/chartboost/sdk/impl/ap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/chartboost/sdk/impl/aw$b;

    const-string v1, "featured"

    const-class v2, Lcom/chartboost/sdk/impl/aq;

    const-string v3, "FEATURED"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/chartboost/sdk/impl/aw$b;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/chartboost/sdk/impl/aw$b;->a:Lcom/chartboost/sdk/impl/aw$b;

    new-instance v1, Lcom/chartboost/sdk/impl/aw$b;

    const-string v2, "regular"

    const-class v3, Lcom/chartboost/sdk/impl/ar;

    const-string v5, "REGULAR"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v3}, Lcom/chartboost/sdk/impl/aw$b;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v1, Lcom/chartboost/sdk/impl/aw$b;->b:Lcom/chartboost/sdk/impl/aw$b;

    new-instance v2, Lcom/chartboost/sdk/impl/aw$b;

    const-string v3, "webview"

    const-class v5, Lcom/chartboost/sdk/impl/at;

    const-string v7, "WEBVIEW"

    const/4 v8, 0x2

    invoke-direct {v2, v7, v8, v3, v5}, Lcom/chartboost/sdk/impl/aw$b;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v2, Lcom/chartboost/sdk/impl/aw$b;->c:Lcom/chartboost/sdk/impl/aw$b;

    new-instance v3, Lcom/chartboost/sdk/impl/aw$b;

    const-string v5, "video"

    const-class v7, Lcom/chartboost/sdk/impl/as;

    const-string v9, "VIDEO"

    const/4 v10, 0x3

    invoke-direct {v3, v9, v10, v5, v7}, Lcom/chartboost/sdk/impl/aw$b;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V

    sput-object v3, Lcom/chartboost/sdk/impl/aw$b;->d:Lcom/chartboost/sdk/impl/aw$b;

    const/4 v5, 0x4

    new-array v5, v5, [Lcom/chartboost/sdk/impl/aw$b;

    aput-object v0, v5, v4

    aput-object v1, v5, v6

    aput-object v2, v5, v8

    aput-object v3, v5, v10

    sput-object v5, Lcom/chartboost/sdk/impl/aw$b;->g:[Lcom/chartboost/sdk/impl/aw$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/chartboost/sdk/impl/ap;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/chartboost/sdk/impl/aw$b;->e:Ljava/lang/String;

    iput-object p4, p0, Lcom/chartboost/sdk/impl/aw$b;->f:Ljava/lang/Class;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/aw$b;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/aw$b;->e:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/aw$b;)Ljava/lang/Class;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/aw$b;->f:Ljava/lang/Class;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/aw$b;
    .locals 1

    const-class v0, Lcom/chartboost/sdk/impl/aw$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chartboost/sdk/impl/aw$b;

    return-object p0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/aw$b;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/aw$b;->g:[Lcom/chartboost/sdk/impl/aw$b;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/aw$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/aw$b;

    return-object v0
.end method
