.class Lcom/chartboost/sdk/impl/bz$p;
.super Lcom/chartboost/sdk/impl/bw;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "p"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bw;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/bz$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bz$p;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/chartboost/sdk/impl/by;->a(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method
