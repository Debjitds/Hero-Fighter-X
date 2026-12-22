.class Lcom/chartboost/sdk/impl/bl$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bl$1;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/chartboost/sdk/impl/bl$1;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bl$1;I)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bl$1$1;->b:Lcom/chartboost/sdk/impl/bl$1;

    iput p2, p0, Lcom/chartboost/sdk/impl/bl$1$1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bl$1$1;->b:Lcom/chartboost/sdk/impl/bl$1;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/bl$1;->e:Lcom/chartboost/sdk/impl/bl;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Lcom/chartboost/sdk/impl/bl$b;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bl$1$1;->b:Lcom/chartboost/sdk/impl/bl$1;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/bl$1;->e:Lcom/chartboost/sdk/impl/bl;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Lcom/chartboost/sdk/impl/bl$b;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$1$1;->b:Lcom/chartboost/sdk/impl/bl$1;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/bl$1;->e:Lcom/chartboost/sdk/impl/bl;

    iget v1, p0, Lcom/chartboost/sdk/impl/bl$1$1;->a:I

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/bl$b;->a(Lcom/chartboost/sdk/impl/bl;I)V

    :cond_0
    iget-object p1, p0, Lcom/chartboost/sdk/impl/bl$1$1;->b:Lcom/chartboost/sdk/impl/bl$1;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/bl$1;->a:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
