.class Lcom/chartboost/sdk/impl/aw$a$1;
.super Lcom/chartboost/sdk/impl/bk;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/aw$a;-><init>(Lcom/chartboost/sdk/impl/aw;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/aw;

.field final synthetic b:Lcom/chartboost/sdk/impl/aw$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/aw$a;Landroid/content/Context;Lcom/chartboost/sdk/impl/aw;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/aw$a$1;->b:Lcom/chartboost/sdk/impl/aw$a;

    iput-object p3, p0, Lcom/chartboost/sdk/impl/aw$a$1;->a:Lcom/chartboost/sdk/impl/aw;

    invoke-direct {p0, p2}, Lcom/chartboost/sdk/impl/bk;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/MotionEvent;)V
    .locals 0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/aw$a$1;->b:Lcom/chartboost/sdk/impl/aw$a;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/aw;->a(Lcom/chartboost/sdk/impl/aw;)V

    return-void
.end method
