.class final Lc/m/x/a/iab/v;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field final synthetic a:Lc/m/x/a/iab/y;

.field final synthetic b:Lc/m/x/a/iab/u;


# direct methods
.method constructor <init>(Lc/m/x/a/iab/u;Lc/m/x/a/iab/y;)V
    .locals 0

    iput-object p1, p0, Lc/m/x/a/iab/v;->b:Lc/m/x/a/iab/u;

    iput-object p2, p0, Lc/m/x/a/iab/v;->a:Lc/m/x/a/iab/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onActivityResult"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz p2, :cond_0

    iget-object p1, p0, Lc/m/x/a/iab/v;->a:Lc/m/x/a/iab/y;

    aget-object p2, p3, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aget-object v0, p3, v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    aget-object p3, p3, v1

    check-cast p3, Landroid/content/Intent;

    invoke-interface {p1, p2, v0, p3}, Lc/m/x/a/iab/y;->a(IILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const-string p2, "equals"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    aget-object p1, p3, v1

    if-nez p1, :cond_1

    return-object v2

    :cond_1
    if-ne p1, p0, :cond_2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v2

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
