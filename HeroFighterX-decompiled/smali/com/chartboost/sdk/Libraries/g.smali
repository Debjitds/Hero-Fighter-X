.class public final Lcom/chartboost/sdk/Libraries/g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Libraries/g$a;,
        Lcom/chartboost/sdk/Libraries/g$b;,
        Lcom/chartboost/sdk/Libraries/g$c;,
        Lcom/chartboost/sdk/Libraries/g$d;,
        Lcom/chartboost/sdk/Libraries/g$e;,
        Lcom/chartboost/sdk/Libraries/g$f;,
        Lcom/chartboost/sdk/Libraries/g$g;,
        Lcom/chartboost/sdk/Libraries/g$h;,
        Lcom/chartboost/sdk/Libraries/g$i;,
        Lcom/chartboost/sdk/Libraries/g$j;,
        Lcom/chartboost/sdk/Libraries/g$k;,
        Lcom/chartboost/sdk/Libraries/g$l;,
        Lcom/chartboost/sdk/Libraries/g$m;,
        Lcom/chartboost/sdk/Libraries/g$n;,
        Lcom/chartboost/sdk/Libraries/g$o;,
        Lcom/chartboost/sdk/Libraries/g$p;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "g"

.field private static b:Lcom/chartboost/sdk/Libraries/g$o;

.field private static c:Lcom/chartboost/sdk/Libraries/g$n;

.field private static d:Lcom/chartboost/sdk/Libraries/g$j;

.field private static e:Lcom/chartboost/sdk/Libraries/g$d;

.field private static f:Lcom/chartboost/sdk/Libraries/g$l;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$o;

    invoke-direct {v0}, Lcom/chartboost/sdk/Libraries/g$o;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/Libraries/g;->b:Lcom/chartboost/sdk/Libraries/g$o;

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$n;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/Libraries/g$n;-><init>(Lcom/chartboost/sdk/Libraries/g$1;)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/g;->c:Lcom/chartboost/sdk/Libraries/g$n;

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$j;

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/Libraries/g$j;-><init>(Lcom/chartboost/sdk/Libraries/g$1;)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/g;->d:Lcom/chartboost/sdk/Libraries/g$j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$d;

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/Libraries/g$d;-><init>(Lcom/chartboost/sdk/Libraries/g$1;)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/g;->e:Lcom/chartboost/sdk/Libraries/g$d;

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$l;

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/Libraries/g$l;-><init>(Lcom/chartboost/sdk/Libraries/g$1;)V

    sput-object v0, Lcom/chartboost/sdk/Libraries/g;->f:Lcom/chartboost/sdk/Libraries/g$l;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/g;->b:Lcom/chartboost/sdk/Libraries/g$o;

    return-object v0
.end method

.method public static a(Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$m;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/g$m;-><init>(Lcom/chartboost/sdk/Libraries/g$a;)V

    return-object v0
.end method

.method public static a(Ljava/lang/Class;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/chartboost/sdk/Libraries/g$a;"
        }
    .end annotation

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$i;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/g$i;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public static varargs a([Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$p;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/g$p;-><init>([Lcom/chartboost/sdk/Libraries/g$a;)V

    return-object v0
.end method

.method public static varargs a([Lcom/chartboost/sdk/Libraries/g$k;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$f;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/g$f;-><init>([Lcom/chartboost/sdk/Libraries/g$k;)V

    return-object v0
.end method

.method public static varargs a([Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$h;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/g$h;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$k;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$k;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/Libraries/g$k;-><init>(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/g$a;)V

    return-object v0
.end method

.method public static b()Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/g;->c:Lcom/chartboost/sdk/Libraries/g$n;

    return-object v0
.end method

.method public static b(Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$c;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/g$c;-><init>(Lcom/chartboost/sdk/Libraries/g$a;)V

    return-object v0
.end method

.method public static varargs b([Lcom/chartboost/sdk/Libraries/g$k;)Lcom/chartboost/sdk/Libraries/g$a;
    .locals 2

    new-instance v0, Lcom/chartboost/sdk/Libraries/g$g;

    new-instance v1, Lcom/chartboost/sdk/Libraries/g$f;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/Libraries/g$f;-><init>([Lcom/chartboost/sdk/Libraries/g$k;)V

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/Libraries/g$g;-><init>(Lcom/chartboost/sdk/Libraries/g$f;)V

    return-object v0
.end method

.method public static c()Lcom/chartboost/sdk/Libraries/g$a;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Libraries/g;->e:Lcom/chartboost/sdk/Libraries/g$d;

    return-object v0
.end method

.method public static c(Lcom/chartboost/sdk/Libraries/g$a;)Z
    .locals 1

    instance-of v0, p0, Lcom/chartboost/sdk/Libraries/g$f;

    if-nez v0, :cond_1

    instance-of p0, p0, Lcom/chartboost/sdk/Libraries/g$g;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method
