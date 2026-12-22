.class Lcom/chartboost/sdk/impl/bl$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bl;-><init>(Landroid/content/Context;Landroid/os/Bundle;Lcom/chartboost/sdk/impl/bl$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/app/AlertDialog;

.field final synthetic b:I

.field final synthetic c:Ljava/util/ArrayList;

.field final synthetic d:I

.field final synthetic e:Lcom/chartboost/sdk/impl/bl;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bl;Landroid/app/AlertDialog;ILjava/util/ArrayList;I)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bl$1;->e:Lcom/chartboost/sdk/impl/bl;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/bl$1;->a:Landroid/app/AlertDialog;

    iput p3, p0, Lcom/chartboost/sdk/impl/bl$1;->b:I

    iput-object p4, p0, Lcom/chartboost/sdk/impl/bl$1;->c:Ljava/util/ArrayList;

    iput p5, p0, Lcom/chartboost/sdk/impl/bl$1;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 5

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bl$1;->a:Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bl;->a(Landroid/app/AlertDialog;)[Landroid/widget/Button;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/chartboost/sdk/impl/bl$1;->b:I

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bl$1;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    aget-object v2, p1, v0

    iget v3, p0, Lcom/chartboost/sdk/impl/bl$1;->d:I

    if-ne v3, v0, :cond_0

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/chartboost/sdk/impl/bl$1$1;

    invoke-direct {v1, p0, v0}, Lcom/chartboost/sdk/impl/bl$1$1;-><init>(Lcom/chartboost/sdk/impl/bl$1;I)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
