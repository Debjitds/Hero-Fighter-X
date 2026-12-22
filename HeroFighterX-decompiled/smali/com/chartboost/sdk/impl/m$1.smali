.class Lcom/chartboost/sdk/impl/m$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/m$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/m;->a(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/m;

.field private final synthetic b:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/m;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/m$1;->a:Lcom/chartboost/sdk/impl/m;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/m$1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/l;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/l;->b()Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/m$1;->b:Ljava/lang/Object;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
