.class public Lcom/chartboost/sdk/impl/ck;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/ch;


# static fields
.field static final a:[Ljava/lang/String;


# instance fields
.field private b:[B

.field private c:[B

.field private d:Lcom/chartboost/sdk/impl/cq;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x80

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/chartboost/sdk/impl/ck;->a:[Ljava/lang/String;

    const/16 v0, 0x30

    const/16 v1, 0x39

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/ck;->a(BB)V

    const/16 v0, 0x61

    const/16 v1, 0x7a

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/ck;->a(BB)V

    const/16 v0, 0x41

    const/16 v1, 0x5a

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/ck;->a(BB)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x400

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/chartboost/sdk/impl/ck;->b:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ck;->c:[B

    new-instance v0, Lcom/chartboost/sdk/impl/cq;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/cq;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ck;->d:Lcom/chartboost/sdk/impl/cq;

    return-void
.end method

.method static a(BB)V
    .locals 2

    :goto_0
    if-ge p0, p1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/chartboost/sdk/impl/ck;->a:[Ljava/lang/String;

    aput-object v0, v1, p0

    add-int/lit8 p0, p0, 0x1

    int-to-byte p0, p0

    goto :goto_0

    :cond_0
    return-void
.end method
