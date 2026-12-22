.class public Lcom/chartboost/sdk/impl/cg;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/cg$a;
    }
.end annotation


# static fields
.field private static a:Z

.field private static b:Z

.field static final f:Ljava/util/logging/Logger;

.field static g:Lcom/chartboost/sdk/impl/dd;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/dd<",
            "Ljava/util/List<",
            "Lcom/chartboost/sdk/impl/cn;",
            ">;>;"
        }
    .end annotation
.end field

.field static h:Lcom/chartboost/sdk/impl/dd;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/dd<",
            "Ljava/util/List<",
            "Lcom/chartboost/sdk/impl/cn;",
            ">;>;"
        }
    .end annotation
.end field

.field protected static i:Ljava/nio/charset/Charset;

.field static j:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/chartboost/sdk/impl/ci;",
            ">;"
        }
    .end annotation
.end field

.field static k:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/chartboost/sdk/impl/ch;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "org.bson.BSON"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/cg;->f:Ljava/util/logging/Logger;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/impl/cg;->a:Z

    sput-boolean v0, Lcom/chartboost/sdk/impl/cg;->b:Z

    new-instance v0, Lcom/chartboost/sdk/impl/dd;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/dd;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/cg;->g:Lcom/chartboost/sdk/impl/dd;

    new-instance v0, Lcom/chartboost/sdk/impl/dd;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/dd;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/cg;->h:Lcom/chartboost/sdk/impl/dd;

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/cg;->i:Ljava/nio/charset/Charset;

    new-instance v0, Lcom/chartboost/sdk/impl/cg$1;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cg$1;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/cg;->j:Ljava/lang/ThreadLocal;

    new-instance v0, Lcom/chartboost/sdk/impl/cg$2;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cg$2;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/cg;->k:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public static a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/impl/cg;->a()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/cg;->g:Lcom/chartboost/sdk/impl/dd;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/dd;->a()I

    move-result v0

    if-eqz v0, :cond_2

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/impl/cg;->g:Lcom/chartboost/sdk/impl/dd;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dd;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chartboost/sdk/impl/cn;

    invoke-interface {v1, p0}, Lcom/chartboost/sdk/impl/cn;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_2
    :goto_1
    return-object p0
.end method

.method public static a(I)Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/chartboost/sdk/impl/cg$a;->values()[Lcom/chartboost/sdk/impl/cg$a;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    iget v5, v4, Lcom/chartboost/sdk/impl/cg$a;->j:I

    and-int/2addr v5, p0

    if-lez v5, :cond_0

    iget-char v5, v4, Lcom/chartboost/sdk/impl/cg$a;->k:C

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v4, v4, Lcom/chartboost/sdk/impl/cg$a;->j:I

    sub-int/2addr p0, v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-gtz p0, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "some flags could not be recognized."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static a()Z
    .locals 1

    sget-boolean v0, Lcom/chartboost/sdk/impl/cg;->a:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/chartboost/sdk/impl/cg;->b:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
