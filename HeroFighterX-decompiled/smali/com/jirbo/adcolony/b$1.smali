.class Lcom/jirbo/adcolony/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jirbo/adcolony/b;-><init>(Lcom/jirbo/adcolony/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/jirbo/adcolony/b;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/b;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/b$1;->a:Lcom/jirbo/adcolony/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/b$1;->a:Lcom/jirbo/adcolony/b;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/jirbo/adcolony/b;->e:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/b$1;->a:Lcom/jirbo/adcolony/b;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/b;->f:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/b$1;->a:Lcom/jirbo/adcolony/b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/b;->e()V

    :cond_0
    return-void
.end method
