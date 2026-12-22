.class final Lcom/chartboost/sdk/impl/da$e;
.super Lcom/chartboost/sdk/impl/da$h;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/da;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chartboost/sdk/impl/da$h<",
        "TK;TV;>;",
        "Ljava/io/Serializable;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/da;

.field private final transient b:Lcom/chartboost/sdk/impl/da$d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/da<",
            "TK;TV;TM;>.d;"
        }
    .end annotation
.end field

.field private final transient c:Lcom/chartboost/sdk/impl/da$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/da<",
            "TK;TV;TM;>.b;"
        }
    .end annotation
.end field

.field private final transient d:Lcom/chartboost/sdk/impl/da$g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/da<",
            "TK;TV;TM;>.g;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/da;)V
    .locals 2

    iput-object p1, p0, Lcom/chartboost/sdk/impl/da$e;->a:Lcom/chartboost/sdk/impl/da;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da$h;-><init>()V

    new-instance v0, Lcom/chartboost/sdk/impl/da$d;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/da$d;-><init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/da$1;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da$e;->b:Lcom/chartboost/sdk/impl/da$d;

    new-instance v0, Lcom/chartboost/sdk/impl/da$b;

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/da$b;-><init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/da$1;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da$e;->c:Lcom/chartboost/sdk/impl/da$b;

    new-instance v0, Lcom/chartboost/sdk/impl/da$g;

    invoke-direct {v0, p1, v1}, Lcom/chartboost/sdk/impl/da$g;-><init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/da$1;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/da$e;->d:Lcom/chartboost/sdk/impl/da$g;

    return-void
.end method


# virtual methods
.method public a()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$e;->b:Lcom/chartboost/sdk/impl/da$d;

    return-object v0
.end method

.method public b()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$e;->c:Lcom/chartboost/sdk/impl/da$b;

    return-object v0
.end method

.method public c()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$e;->d:Lcom/chartboost/sdk/impl/da$g;

    return-object v0
.end method
