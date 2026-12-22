.class final enum Lcom/chartboost/sdk/impl/cg$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/cg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/chartboost/sdk/impl/cg$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum b:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum c:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum d:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum e:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum f:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum g:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum h:Lcom/chartboost/sdk/impl/cg$a;

.field public static final enum i:Lcom/chartboost/sdk/impl/cg$a;

.field private static final m:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Lcom/chartboost/sdk/impl/cg$a;",
            ">;"
        }
    .end annotation
.end field

.field private static final synthetic n:[Lcom/chartboost/sdk/impl/cg$a;


# instance fields
.field public final j:I

.field public final k:C

.field public final l:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v4, 0x63

    const-string v5, "Pattern.CANON_EQ"

    const-string v1, "CANON_EQ"

    const/4 v2, 0x0

    const/16 v3, 0x80

    invoke-direct/range {v0 .. v5}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v0, Lcom/chartboost/sdk/impl/cg$a;->a:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v1, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v5, 0x64

    const-string v6, "Pattern.UNIX_LINES"

    const-string v2, "UNIX_LINES"

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v6}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v1, Lcom/chartboost/sdk/impl/cg$a;->b:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v2, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v6, 0x67

    const/4 v7, 0x0

    const-string v3, "GLOBAL"

    const/4 v4, 0x2

    const/16 v5, 0x100

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v2, Lcom/chartboost/sdk/impl/cg$a;->c:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v3, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v7, 0x69

    const/4 v8, 0x0

    const-string v4, "CASE_INSENSITIVE"

    const/4 v5, 0x3

    const/4 v6, 0x2

    invoke-direct/range {v3 .. v8}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v3, Lcom/chartboost/sdk/impl/cg$a;->d:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v4, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v8, 0x6d

    const/4 v9, 0x0

    const-string v5, "MULTILINE"

    const/4 v6, 0x4

    const/16 v7, 0x8

    invoke-direct/range {v4 .. v9}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v4, Lcom/chartboost/sdk/impl/cg$a;->e:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v5, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v9, 0x73

    const-string v10, "Pattern.DOTALL"

    const-string v6, "DOTALL"

    const/4 v7, 0x5

    const/16 v8, 0x20

    invoke-direct/range {v5 .. v10}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v5, Lcom/chartboost/sdk/impl/cg$a;->f:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v6, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v10, 0x74

    const-string v11, "Pattern.LITERAL"

    const-string v7, "LITERAL"

    const/4 v8, 0x6

    const/16 v9, 0x10

    invoke-direct/range {v6 .. v11}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v6, Lcom/chartboost/sdk/impl/cg$a;->g:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v7, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v11, 0x75

    const-string v12, "Pattern.UNICODE_CASE"

    const-string v8, "UNICODE_CASE"

    const/4 v9, 0x7

    const/16 v10, 0x40

    invoke-direct/range {v7 .. v12}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v7, Lcom/chartboost/sdk/impl/cg$a;->h:Lcom/chartboost/sdk/impl/cg$a;

    new-instance v8, Lcom/chartboost/sdk/impl/cg$a;

    const/16 v12, 0x78

    const/4 v13, 0x0

    const-string v9, "COMMENTS"

    const/16 v10, 0x8

    const/4 v11, 0x4

    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/cg$a;-><init>(Ljava/lang/String;IICLjava/lang/String;)V

    sput-object v8, Lcom/chartboost/sdk/impl/cg$a;->i:Lcom/chartboost/sdk/impl/cg$a;

    const/16 v9, 0x9

    new-array v9, v9, [Lcom/chartboost/sdk/impl/cg$a;

    const/4 v10, 0x0

    aput-object v0, v9, v10

    const/4 v0, 0x1

    aput-object v1, v9, v0

    const/4 v0, 0x2

    aput-object v2, v9, v0

    const/4 v0, 0x3

    aput-object v3, v9, v0

    const/4 v0, 0x4

    aput-object v4, v9, v0

    const/4 v0, 0x5

    aput-object v5, v9, v0

    const/4 v0, 0x6

    aput-object v6, v9, v0

    const/4 v0, 0x7

    aput-object v7, v9, v0

    const/16 v0, 0x8

    aput-object v8, v9, v0

    sput-object v9, Lcom/chartboost/sdk/impl/cg$a;->n:[Lcom/chartboost/sdk/impl/cg$a;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/cg$a;->m:Ljava/util/Map;

    invoke-static {}, Lcom/chartboost/sdk/impl/cg$a;->values()[Lcom/chartboost/sdk/impl/cg$a;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v10, v1, :cond_0

    aget-object v2, v0, v10

    sget-object v3, Lcom/chartboost/sdk/impl/cg$a;->m:Ljava/util/Map;

    iget-char v4, v2, Lcom/chartboost/sdk/impl/cg$a;->k:C

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IICLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IC",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/chartboost/sdk/impl/cg$a;->j:I

    int-to-char p1, p4

    iput-char p1, p0, Lcom/chartboost/sdk/impl/cg$a;->k:C

    iput-object p5, p0, Lcom/chartboost/sdk/impl/cg$a;->l:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chartboost/sdk/impl/cg$a;
    .locals 1

    const-class v0, Lcom/chartboost/sdk/impl/cg$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/chartboost/sdk/impl/cg$a;

    return-object p0
.end method

.method public static values()[Lcom/chartboost/sdk/impl/cg$a;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/cg$a;->n:[Lcom/chartboost/sdk/impl/cg$a;

    invoke-virtual {v0}, [Lcom/chartboost/sdk/impl/cg$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chartboost/sdk/impl/cg$a;

    return-object v0
.end method
