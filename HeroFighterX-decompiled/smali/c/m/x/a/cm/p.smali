.class final Lc/m/x/a/cm/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field final synthetic a:Lc/m/x/a/cm/q;

.field final synthetic b:Lc/m/x/a/cm/n;


# direct methods
.method constructor <init>(Lc/m/x/a/cm/n;Lc/m/x/a/cm/q;)V
    .locals 0

    iput-object p1, p0, Lc/m/x/a/cm/p;->b:Lc/m/x/a/cm/n;

    iput-object p2, p0, Lc/m/x/a/cm/p;->a:Lc/m/x/a/cm/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onActivityStateChanged"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz p2, :cond_5

    aget-object p1, p3, v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "STARTED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p1, p0, Lc/m/x/a/cm/p;->a:Lc/m/x/a/cm/q;

    invoke-interface {p1}, Lc/m/x/a/cm/q;->b()V

    goto :goto_0

    :cond_0
    const-string p2, "RESTARTED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, p0, Lc/m/x/a/cm/p;->a:Lc/m/x/a/cm/q;

    invoke-interface {p1}, Lc/m/x/a/cm/q;->d()V

    goto :goto_0

    :cond_1
    const-string p2, "RESUMED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p1, p0, Lc/m/x/a/cm/p;->a:Lc/m/x/a/cm/q;

    invoke-interface {p1}, Lc/m/x/a/cm/q;->c()V

    goto :goto_0

    :cond_2
    const-string p2, "PAUSED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p1, p0, Lc/m/x/a/cm/p;->a:Lc/m/x/a/cm/q;

    invoke-interface {p1}, Lc/m/x/a/cm/q;->e()V

    goto :goto_0

    :cond_3
    const-string p2, "STOPPED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p1, p0, Lc/m/x/a/cm/p;->a:Lc/m/x/a/cm/q;

    invoke-interface {p1}, Lc/m/x/a/cm/q;->a()V

    goto :goto_0

    :cond_4
    const-string p2, "DESTROYED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lc/m/x/a/cm/p;->a:Lc/m/x/a/cm/q;

    invoke-interface {p1}, Lc/m/x/a/cm/q;->f()V

    goto :goto_0

    :cond_5
    const-string p2, "onConfigurationChanged"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_0

    :cond_6
    const-string p2, "equals"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    aget-object p1, p3, v0

    if-nez p1, :cond_7

    return-object v1

    :cond_7
    if-ne p1, p0, :cond_8

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_8
    return-object v1

    :cond_9
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
