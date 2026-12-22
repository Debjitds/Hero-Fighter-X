.class public interface abstract Lcom/chartboost/sdk/Libraries/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/chartboost/sdk/Libraries/g$a;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chartboost/sdk/Libraries/g$a;

    const/4 v1, 0x0

    invoke-static {}, Lcom/chartboost/sdk/Libraries/g;->b()Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Lcom/chartboost/sdk/Libraries/a$1;

    invoke-direct {v1}, Lcom/chartboost/sdk/Libraries/a$1;-><init>()V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/g;->a([Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/Libraries/a;->a:Lcom/chartboost/sdk/Libraries/g$a;

    return-void
.end method
