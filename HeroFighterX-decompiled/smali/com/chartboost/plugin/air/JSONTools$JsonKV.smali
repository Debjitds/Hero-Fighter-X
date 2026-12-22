.class public Lcom/chartboost/plugin/air/JSONTools$JsonKV;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/plugin/air/JSONTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "JsonKV"
.end annotation


# instance fields
.field private key:Ljava/lang/String;

.field private value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chartboost/plugin/air/JSONTools$JsonKV;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chartboost/plugin/air/JSONTools$JsonKV;->value:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000(Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/plugin/air/JSONTools$JsonKV;->key:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/plugin/air/JSONTools$JsonKV;->value:Ljava/lang/Object;

    return-object p0
.end method
