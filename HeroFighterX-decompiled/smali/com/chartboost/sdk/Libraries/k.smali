.class public final Lcom/chartboost/sdk/Libraries/k;
.super Ljava/lang/ref/WeakReference;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ref/WeakReference<",
        "Landroid/app/Activity;",
        ">;"
    }
.end annotation


# static fields
.field private static b:Lcom/chartboost/sdk/Libraries/k;


# instance fields
.field private a:I


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iput p1, p0, Lcom/chartboost/sdk/Libraries/k;->a:I

    return-void
.end method

.method public static a(Landroid/app/Activity;)Lcom/chartboost/sdk/Libraries/k;
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/Libraries/k;->b:Lcom/chartboost/sdk/Libraries/k;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/chartboost/sdk/Libraries/k;->a:I

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    if-eq v0, v1, :cond_1

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Libraries/k;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/k;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/k;->b:Lcom/chartboost/sdk/Libraries/k;

    :cond_1
    sget-object p0, Lcom/chartboost/sdk/Libraries/k;->b:Lcom/chartboost/sdk/Libraries/k;

    return-object p0
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/Libraries/k;->a:I

    return v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/k;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/k;->a()I

    move-result p1

    iget v1, p0, Lcom/chartboost/sdk/Libraries/k;->a:I

    if-ne p1, v1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method

.method public b()Landroid/content/Context;
    .locals 1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/k;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public b(Landroid/app/Activity;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iget v1, p0, Lcom/chartboost/sdk/Libraries/k;->a:I

    if-ne p1, v1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method

.method public hashCode()I
    .locals 1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/k;->a()I

    move-result v0

    return v0
.end method
