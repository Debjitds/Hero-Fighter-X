.class public Lcom/chartboost/sdk/impl/aw$a$a;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/aw$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/chartboost/sdk/Libraries/e$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/aw$a;

.field private b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/aw$a;Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/chartboost/sdk/impl/aw$a$a;->a:Lcom/chartboost/sdk/impl/aw$a;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/aw;->m(Lcom/chartboost/sdk/impl/aw;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p2, p0, Lcom/chartboost/sdk/impl/aw$a$a;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(I)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/aw$a$a;->a:Lcom/chartboost/sdk/impl/aw$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/aw;->m(Lcom/chartboost/sdk/impl/aw;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chartboost/sdk/Libraries/e$a;

    return-object p1
.end method

.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/aw$a$a;->a:Lcom/chartboost/sdk/impl/aw$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/aw;->m(Lcom/chartboost/sdk/impl/aw;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/aw$a$a;->a(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    return-object p1
.end method

.method public getItemViewType(I)I
    .locals 4

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/aw$a$a;->a(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string v0, "type"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-static {}, Lcom/chartboost/sdk/impl/aw$b;->values()[Lcom/chartboost/sdk/impl/aw$b;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/chartboost/sdk/impl/aw$b;->a(Lcom/chartboost/sdk/impl/aw$b;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/aw$a$a;->a(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p3

    const-string v0, "type"

    invoke-virtual {p3, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    if-nez p2, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/impl/aw$b;->values()[Lcom/chartboost/sdk/impl/aw$b;

    move-result-object p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p2

    const/4 v4, 0x0

    if-ge v2, v3, :cond_3

    aget-object v3, p2, v2

    invoke-static {v3}, Lcom/chartboost/sdk/impl/aw$b;->a(Lcom/chartboost/sdk/impl/aw$b;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    :try_start_0
    aget-object p2, p2, v2

    invoke-static {p2}, Lcom/chartboost/sdk/impl/aw$b;->b(Lcom/chartboost/sdk/impl/aw$b;)Ljava/lang/Class;

    move-result-object p2

    const/4 v0, 0x2

    new-array v2, v0, [Ljava/lang/Class;

    const-class v3, Lcom/chartboost/sdk/impl/aw;

    aput-object v3, v2, v1

    const-class v3, Landroid/content/Context;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-virtual {p2, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    iget-object v2, p0, Lcom/chartboost/sdk/impl/aw$a$a;->a:Lcom/chartboost/sdk/impl/aw$a;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/aw$a;->b:Lcom/chartboost/sdk/impl/aw;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/aw$a$a;->b:Landroid/content/Context;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v1

    aput-object v3, v0, v5

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chartboost/sdk/impl/ap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, p2

    goto :goto_1

    :catch_0
    move-exception p2

    const-string v0, "error in more apps list"

    invoke-static {p0, v0, p2}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    instance-of v0, p2, Lcom/chartboost/sdk/impl/ap;

    if-nez v0, :cond_2

    return-object p2

    :cond_2
    move-object v4, p2

    check-cast v4, Lcom/chartboost/sdk/impl/ap;

    :cond_3
    :goto_1
    if-nez v4, :cond_4

    new-instance v4, Landroid/view/View;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/aw$a$a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    goto :goto_3

    :cond_4
    invoke-virtual {v4, p3, p1}, Lcom/chartboost/sdk/impl/ap;->a(Lcom/chartboost/sdk/Libraries/e$a;I)V

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/ap;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    const/4 v0, -0x1

    if-eqz p2, :cond_5

    instance-of v1, p2, Landroid/widget/AbsListView$LayoutParams;

    if-eqz v1, :cond_5

    check-cast p2, Landroid/widget/AbsListView$LayoutParams;

    iput v0, p2, Landroid/widget/AbsListView$LayoutParams;->width:I

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/ap;->a()I

    move-result v0

    iput v0, p2, Landroid/widget/AbsListView$LayoutParams;->height:I

    goto :goto_2

    :cond_5
    new-instance p2, Landroid/widget/AbsListView$LayoutParams;

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/ap;->a()I

    move-result v1

    invoke-direct {p2, v0, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    :goto_2
    invoke-virtual {v4, p2}, Lcom/chartboost/sdk/impl/ap;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Lcom/chartboost/sdk/impl/aw$a$a$1;

    invoke-direct {p2, p0, p3, p1}, Lcom/chartboost/sdk/impl/aw$a$a$1;-><init>(Lcom/chartboost/sdk/impl/aw$a$a;Lcom/chartboost/sdk/Libraries/e$a;I)V

    invoke-virtual {v4, p2}, Lcom/chartboost/sdk/impl/ap;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_3
    return-object v4
.end method

.method public getViewTypeCount()I
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/impl/aw$b;->values()[Lcom/chartboost/sdk/impl/aw$b;

    move-result-object v0

    array-length v0, v0

    return v0
.end method
