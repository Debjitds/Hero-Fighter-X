.class abstract Lcom/jirbo/adcolony/j;
.super Ljava/lang/Object;


# instance fields
.field o:Lcom/jirbo/adcolony/d;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/d;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/jirbo/adcolony/j;-><init>(Lcom/jirbo/adcolony/d;Z)V

    return-void
.end method

.method constructor <init>(Lcom/jirbo/adcolony/d;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/j;->o:Lcom/jirbo/adcolony/d;

    if-eqz p2, :cond_0

    invoke-virtual {p1, p0}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/j;)V

    :cond_0
    return-void
.end method


# virtual methods
.method abstract a()V
.end method
