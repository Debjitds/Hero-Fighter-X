.class public Lcom/chartboost/sdk/impl/av;
.super Lcom/chartboost/sdk/d;


# static fields
.field private static final c:Ljava/lang/String; = "av"

.field private static d:Lcom/chartboost/sdk/impl/av;


# instance fields
.field protected b:I

.field private e:Lcom/chartboost/sdk/Model/a;

.field private f:Z

.field private g:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/d;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/av;->e:Lcom/chartboost/sdk/Model/a;

    return-void
.end method

.method public static f()Lcom/chartboost/sdk/impl/av;
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/impl/av;->d:Lcom/chartboost/sdk/impl/av;

    if-nez v0, :cond_1

    const-class v0, Lcom/chartboost/sdk/impl/av;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/av;->d:Lcom/chartboost/sdk/impl/av;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/av;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/av;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/av;->d:Lcom/chartboost/sdk/impl/av;

    :cond_0
    const-class v0, Lcom/chartboost/sdk/impl/av;

    monitor-exit v0

    goto :goto_1

    :goto_0
    const-class v1, Lcom/chartboost/sdk/impl/av;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_1
    :goto_1
    sget-object v0, Lcom/chartboost/sdk/impl/av;->d:Lcom/chartboost/sdk/impl/av;

    return-object v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;
    .locals 3

    new-instance v0, Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->b:Lcom/chartboost/sdk/Model/a$c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, p1, v2}, Lcom/chartboost/sdk/Model/a;-><init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V

    return-object v0
.end method

.method public a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/av;->e:Lcom/chartboost/sdk/Model/a;

    return-void
.end method

.method protected a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/av;->f:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/av;->g:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/av;->g:Z

    const-string v0, "cells"

    invoke-virtual {p2, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->o()I

    move-result v0

    iput v0, p0, Lcom/chartboost/sdk/impl/av;->b:I

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/av;->b:I

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/av;->g()V

    invoke-super {p0, p1}, Lcom/chartboost/sdk/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method protected c()Lcom/chartboost/sdk/d$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/impl/av$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/av$1;-><init>(Lcom/chartboost/sdk/impl/av;)V

    return-object v0
.end method

.method protected d(Ljava/lang/String;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/av;->e:Lcom/chartboost/sdk/Model/a;

    return-object p1
.end method

.method protected e(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/az;
    .locals 1

    new-instance p1, Lcom/chartboost/sdk/impl/az;

    const-string v0, "/more/get"

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/impl/l$a;->c:Lcom/chartboost/sdk/impl/l$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/l$a;)V

    sget-object v0, Lcom/chartboost/sdk/Model/b;->c:Lcom/chartboost/sdk/Libraries/g$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/Libraries/g$a;)V

    return-object p1
.end method

.method public e()Ljava/lang/String;
    .locals 1

    const-string v0, "more-apps"

    return-object v0
.end method

.method protected e(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/av;->e:Lcom/chartboost/sdk/Model/a;

    return-void
.end method

.method protected g()V
    .locals 0

    return-void
.end method

.method protected l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/az;
    .locals 3

    new-instance v0, Lcom/chartboost/sdk/impl/az;

    const-string v1, "/more/show"

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "location"

    iget-object v2, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v2, "cells"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    return-object v0
.end method

.method protected q(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/av;->e:Lcom/chartboost/sdk/Model/a;

    return-void
.end method
