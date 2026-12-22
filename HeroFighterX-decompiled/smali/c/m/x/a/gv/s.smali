.class final Lc/m/x/a/gv/s;
.super Lc/m/x/a/gv/r;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/m/x/a/gv/s$a;
    }
.end annotation


# static fields
.field static a:Z = false


# instance fields
.field final b:Lc/m/x/a/gv/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc/m/x/a/gv/af<",
            "Lc/m/x/a/gv/s$a;",
            ">;"
        }
    .end annotation
.end field

.field final c:Lc/m/x/a/gv/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc/m/x/a/gv/af<",
            "Lc/m/x/a/gv/s$a;",
            ">;"
        }
    .end annotation
.end field

.field final d:Ljava/lang/String;

.field e:Lc/m/x/a/gv/g;

.field f:Z

.field g:Z

.field h:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lc/m/x/a/gv/g;Z)V
    .locals 1

    invoke-direct {p0}, Lc/m/x/a/gv/r;-><init>()V

    new-instance v0, Lc/m/x/a/gv/af;

    invoke-direct {v0}, Lc/m/x/a/gv/af;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    new-instance v0, Lc/m/x/a/gv/af;

    invoke-direct {v0}, Lc/m/x/a/gv/af;-><init>()V

    iput-object v0, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    iput-object p1, p0, Lc/m/x/a/gv/s;->d:Ljava/lang/String;

    iput-object p2, p0, Lc/m/x/a/gv/s;->e:Lc/m/x/a/gv/g;

    iput-boolean p3, p0, Lc/m/x/a/gv/s;->f:Z

    return-void
.end method

.method private b(Lc/m/x/a/gv/r$a;)Lc/m/x/a/gv/s$a;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/m/x/a/gv/r$a<",
            "Ljava/lang/Object;",
            ">;)",
            "Lc/m/x/a/gv/s$a;"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lc/m/x/a/gv/s;->h:Z

    new-instance v0, Lc/m/x/a/gv/s$a;

    invoke-direct {v0, p0, p1}, Lc/m/x/a/gv/s$a;-><init>(Lc/m/x/a/gv/s;Lc/m/x/a/gv/r$a;)V

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Lc/m/x/a/gv/r$a;->onCreateLoader(ILandroid/os/Bundle;)Lc/m/x/a/gv/v;

    move-result-object p1

    iput-object p1, v0, Lc/m/x/a/gv/s$a;->d:Lc/m/x/a/gv/v;

    invoke-virtual {p0, v0}, Lc/m/x/a/gv/s;->a(Lc/m/x/a/gv/s$a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v1, p0, Lc/m/x/a/gv/s;->h:Z

    return-object v0

    :catchall_0
    move-exception p1

    iput-boolean v1, p0, Lc/m/x/a/gv/s;->h:Z

    throw p1
.end method


# virtual methods
.method public final a(Lc/m/x/a/gv/r$a;)Lc/m/x/a/gv/v;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<D:",
            "Ljava/lang/Object;",
            ">(",
            "Lc/m/x/a/gv/r$a<",
            "TD;>;)",
            "Lc/m/x/a/gv/v<",
            "TD;>;"
        }
    .end annotation

    iget-boolean v0, p0, Lc/m/x/a/gv/s;->h:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc/m/x/a/gv/af;->a(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/m/x/a/gv/s$a;

    sget-boolean v1, Lc/m/x/a/gv/s;->a:Z

    const-string v2, "LoaderManager"

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "initLoader in "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ": args=null"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lc/m/x/a/gv/s;->b(Lc/m/x/a/gv/r$a;)Lc/m/x/a/gv/s$a;

    move-result-object v0

    sget-boolean p1, Lc/m/x/a/gv/s;->a:Z

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "  Created new loader "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    sget-boolean v1, Lc/m/x/a/gv/s;->a:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "  Re-using existing loader "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iput-object p1, v0, Lc/m/x/a/gv/s$a;->c:Lc/m/x/a/gv/r$a;

    :cond_3
    :goto_0
    iget-boolean p1, v0, Lc/m/x/a/gv/s$a;->e:Z

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lc/m/x/a/gv/s;->f:Z

    if-eqz p1, :cond_4

    iget-object p1, v0, Lc/m/x/a/gv/s$a;->d:Lc/m/x/a/gv/v;

    iget-object v1, v0, Lc/m/x/a/gv/s$a;->g:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lc/m/x/a/gv/s$a;->b(Lc/m/x/a/gv/v;Ljava/lang/Object;)V

    :cond_4
    iget-object p1, v0, Lc/m/x/a/gv/s$a;->d:Lc/m/x/a/gv/v;

    return-object p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Called while creating a loader"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method final a(Lc/m/x/a/gv/g;)V
    .locals 0

    iput-object p1, p0, Lc/m/x/a/gv/s;->e:Lc/m/x/a/gv/g;

    return-void
.end method

.method final a(Lc/m/x/a/gv/s$a;)V
    .locals 2

    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    iget v1, p1, Lc/m/x/a/gv/s$a;->a:I

    invoke-virtual {v0, v1, p1}, Lc/m/x/a/gv/af;->a(ILjava/lang/Object;)V

    iget-boolean v0, p0, Lc/m/x/a/gv/s;->f:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lc/m/x/a/gv/s$a;->a()V

    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 8

    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    const-string v1, ": "

    const-string v2, "  #"

    const/4 v3, 0x0

    const-string v4, "    "

    if-lez v0, :cond_0

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "Active Loaders:"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    :goto_0
    iget-object v6, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v6}, Lc/m/x/a/gv/af;->a()I

    move-result v6

    if-ge v5, v6, :cond_0

    iget-object v6, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v6, v5}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/m/x/a/gv/s$a;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v7, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v7, v5}, Lc/m/x/a/gv/af;->c(I)I

    move-result v7

    invoke-virtual {p3, v7}, Ljava/io/PrintWriter;->print(I)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v6}, Lc/m/x/a/gv/s$a;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {v6, v0, p2, p3, p4}, Lc/m/x/a/gv/s$a;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "Inactive Loaders:"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    iget-object v4, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    invoke-virtual {v4}, Lc/m/x/a/gv/af;->a()I

    move-result v4

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    invoke-virtual {v4, v3}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/s$a;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v5, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    invoke-virtual {v5, v3}, Lc/m/x/a/gv/af;->c(I)I

    move-result v5

    invoke-virtual {p3, v5}, Ljava/io/PrintWriter;->print(I)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v4}, Lc/m/x/a/gv/s$a;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {v4, v0, p2, p3, p4}, Lc/m/x/a/gv/s$a;->a(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public final a()Z
    .locals 6

    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    iget-object v4, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v4, v2}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/s$a;

    iget-boolean v5, v4, Lc/m/x/a/gv/s$a;->h:Z

    if-eqz v5, :cond_0

    iget-boolean v4, v4, Lc/m/x/a/gv/s$a;->f:Z

    if-nez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    add-int/lit8 v2, v2, 0x1

    or-int/2addr v3, v4

    goto :goto_0

    :cond_1
    return v3
.end method

.method final b()V
    .locals 4

    sget-boolean v0, Lc/m/x/a/gv/s;->a:Z

    const-string v1, "LoaderManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Starting in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p0, Lc/m/x/a/gv/s;->f:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "here"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->fillInStackTrace()Ljava/lang/Throwable;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Called doStart when already started: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lc/m/x/a/gv/s;->f:Z

    iget-object v1, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v1}, Lc/m/x/a/gv/af;->a()I

    move-result v1

    sub-int/2addr v1, v0

    :goto_0
    if-ltz v1, :cond_2

    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0, v1}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/m/x/a/gv/s$a;

    invoke-virtual {v0}, Lc/m/x/a/gv/s$a;->a()V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method final c()V
    .locals 4

    sget-boolean v0, Lc/m/x/a/gv/s;->a:Z

    const-string v1, "LoaderManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Stopping in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p0, Lc/m/x/a/gv/s;->f:Z

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "here"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->fillInStackTrace()Ljava/lang/Throwable;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Called doStop when not started: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    iget-object v1, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v1, v0}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/s$a;

    invoke-virtual {v1}, Lc/m/x/a/gv/s$a;->b()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/s;->f:Z

    return-void
.end method

.method final d()V
    .locals 7

    sget-boolean v0, Lc/m/x/a/gv/s;->a:Z

    const-string v1, "LoaderManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Retaining in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-boolean v0, p0, Lc/m/x/a/gv/s;->f:Z

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "here"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->fillInStackTrace()Ljava/lang/Throwable;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Called doRetain when not started: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lc/m/x/a/gv/s;->g:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lc/m/x/a/gv/s;->f:Z

    iget-object v3, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v3}, Lc/m/x/a/gv/af;->a()I

    move-result v3

    sub-int/2addr v3, v0

    :goto_0
    if-ltz v3, :cond_3

    iget-object v4, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v4, v3}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/m/x/a/gv/s$a;

    sget-boolean v5, Lc/m/x/a/gv/s;->a:Z

    if-eqz v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "  Retaining: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iput-boolean v0, v4, Lc/m/x/a/gv/s$a;->i:Z

    iget-boolean v5, v4, Lc/m/x/a/gv/s$a;->h:Z

    iput-boolean v5, v4, Lc/m/x/a/gv/s$a;->j:Z

    iput-boolean v2, v4, Lc/m/x/a/gv/s$a;->h:Z

    const/4 v5, 0x0

    iput-object v5, v4, Lc/m/x/a/gv/s$a;->c:Lc/m/x/a/gv/r$a;

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method final e()V
    .locals 6

    iget-boolean v0, p0, Lc/m/x/a/gv/s;->g:Z

    if-eqz v0, :cond_4

    sget-boolean v0, Lc/m/x/a/gv/s;->a:Z

    const-string v1, "LoaderManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Finished Retaining in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m/x/a/gv/s;->g:Z

    iget-object v2, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v2}, Lc/m/x/a/gv/af;->a()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_0
    if-ltz v2, :cond_4

    iget-object v3, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v3, v2}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/m/x/a/gv/s$a;

    iget-boolean v4, v3, Lc/m/x/a/gv/s$a;->i:Z

    if-eqz v4, :cond_2

    sget-boolean v4, Lc/m/x/a/gv/s;->a:Z

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "  Finished Retaining: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iput-boolean v0, v3, Lc/m/x/a/gv/s$a;->i:Z

    iget-boolean v4, v3, Lc/m/x/a/gv/s$a;->h:Z

    iget-boolean v5, v3, Lc/m/x/a/gv/s$a;->j:Z

    if-eq v4, v5, :cond_2

    iget-boolean v4, v3, Lc/m/x/a/gv/s$a;->h:Z

    if-nez v4, :cond_2

    invoke-virtual {v3}, Lc/m/x/a/gv/s$a;->b()V

    :cond_2
    iget-boolean v4, v3, Lc/m/x/a/gv/s$a;->h:Z

    if-eqz v4, :cond_3

    iget-boolean v4, v3, Lc/m/x/a/gv/s$a;->e:Z

    if-eqz v4, :cond_3

    iget-boolean v4, v3, Lc/m/x/a/gv/s$a;->k:Z

    if-nez v4, :cond_3

    iget-object v4, v3, Lc/m/x/a/gv/s$a;->d:Lc/m/x/a/gv/v;

    iget-object v5, v3, Lc/m/x/a/gv/s$a;->g:Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Lc/m/x/a/gv/s$a;->b(Lc/m/x/a/gv/v;Ljava/lang/Object;)V

    :cond_3
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method final f()V
    .locals 3

    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_0

    iget-object v2, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v2, v0}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/gv/s$a;

    iput-boolean v1, v2, Lc/m/x/a/gv/s$a;->k:Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method final g()V
    .locals 4

    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v1, v0}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/s$a;

    iget-boolean v2, v1, Lc/m/x/a/gv/s$a;->h:Z

    if-eqz v2, :cond_0

    iget-boolean v2, v1, Lc/m/x/a/gv/s$a;->k:Z

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    iput-boolean v2, v1, Lc/m/x/a/gv/s$a;->k:Z

    iget-boolean v2, v1, Lc/m/x/a/gv/s$a;->e:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Lc/m/x/a/gv/s$a;->d:Lc/m/x/a/gv/v;

    iget-object v3, v1, Lc/m/x/a/gv/s$a;->g:Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lc/m/x/a/gv/s$a;->b(Lc/m/x/a/gv/v;Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method final h()V
    .locals 3

    iget-boolean v0, p0, Lc/m/x/a/gv/s;->g:Z

    const-string v1, "LoaderManager"

    if-nez v0, :cond_2

    sget-boolean v0, Lc/m/x/a/gv/s;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Destroying Active in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v2, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v2, v0}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/gv/s$a;

    invoke-virtual {v2}, Lc/m/x/a/gv/s$a;->c()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/m/x/a/gv/s;->b:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->b()V

    :cond_2
    sget-boolean v0, Lc/m/x/a/gv/s;->a:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Destroying Inactive in "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-object v0, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_4

    iget-object v1, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    invoke-virtual {v1, v0}, Lc/m/x/a/gv/af;->d(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/m/x/a/gv/s$a;

    invoke-virtual {v1}, Lc/m/x/a/gv/s$a;->c()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lc/m/x/a/gv/s;->c:Lc/m/x/a/gv/af;

    invoke-virtual {v0}, Lc/m/x/a/gv/af;->b()V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "LoaderManager{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/m/x/a/gv/s;->e:Lc/m/x/a/gv/g;

    invoke-static {v1, v0}, Lc/m/x/a/gv/ab;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    const-string v1, "}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
