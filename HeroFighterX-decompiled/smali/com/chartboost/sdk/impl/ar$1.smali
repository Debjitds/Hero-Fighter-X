.class Lcom/chartboost/sdk/impl/ar$1;
.super Lcom/chartboost/sdk/impl/bk;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ar;-><init>(Lcom/chartboost/sdk/impl/aw;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ar;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ar;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ar$1;->a:Lcom/chartboost/sdk/impl/ar;

    invoke-direct {p0, p2}, Lcom/chartboost/sdk/impl/bk;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/MotionEvent;)V
    .locals 1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ar$1;->a:Lcom/chartboost/sdk/impl/ar;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/ar;->b(Lcom/chartboost/sdk/impl/ar;)Landroid/view/View$OnClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ar$1;->a:Lcom/chartboost/sdk/impl/ar;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ar;->a(Lcom/chartboost/sdk/impl/ar;)Lcom/chartboost/sdk/impl/bk;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method
