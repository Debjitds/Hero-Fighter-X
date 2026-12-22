.class public Lcom/chartboost/sdk/Libraries/g$k;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/Libraries/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "k"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/chartboost/sdk/Libraries/g$a;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/g$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/g$k;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/chartboost/sdk/Libraries/g$k;->b:Lcom/chartboost/sdk/Libraries/g$a;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/g$k;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/Libraries/g$k;->a:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/Libraries/g$k;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/Libraries/g$k;->b:Lcom/chartboost/sdk/Libraries/g$a;

    return-object p0
.end method
