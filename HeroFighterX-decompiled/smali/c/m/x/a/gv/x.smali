.class final Lc/m/x/a/gv/x;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lc/m/x/a/gv/w;


# direct methods
.method constructor <init>(Lc/m/x/a/gv/w;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lc/m/x/a/gv/x;->a:Lc/m/x/a/gv/w;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void

    :cond_0
    iget-object p1, p0, Lc/m/x/a/gv/x;->a:Lc/m/x/a/gv/w;

    invoke-static {p1}, Lc/m/x/a/gv/w;->a(Lc/m/x/a/gv/w;)V

    return-void
.end method
