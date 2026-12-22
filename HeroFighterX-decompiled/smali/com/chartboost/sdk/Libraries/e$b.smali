.class public Lcom/chartboost/sdk/Libraries/e$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Libraries/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/e$b;->a:Ljava/lang/String;

    instance-of p1, p2, Lcom/chartboost/sdk/Libraries/e$a;

    if-eqz p1, :cond_0

    check-cast p2, Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/e$a;->n()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/e$b;->b:Ljava/lang/Object;

    return-void

    :cond_0
    iput-object p2, p0, Lcom/chartboost/sdk/Libraries/e$b;->b:Ljava/lang/Object;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/e$b;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/Libraries/e$b;->a:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/Libraries/e$b;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/Libraries/e$b;->b:Ljava/lang/Object;

    return-object p0
.end method
