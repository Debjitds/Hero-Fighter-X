.class Lcom/jirbo/adcolony/t$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:I

.field c:Ljava/lang/String;

.field d:D


# direct methods
.method constructor <init>(Ljava/lang/String;DLjava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/t$a;->c:Ljava/lang/String;

    iput-wide p2, p0, Lcom/jirbo/adcolony/t$a;->d:D

    iput-object p4, p0, Lcom/jirbo/adcolony/t$a;->a:Ljava/lang/String;

    iput p5, p0, Lcom/jirbo/adcolony/t$a;->b:I

    return-void
.end method
