.class Lcom/jirbo/adcolony/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/a$a;,
        Lcom/jirbo/adcolony/a$b;
    }
.end annotation


# static fields
.field static A:Z = false

.field static B:Z = false

.field static C:Z = false

.field static D:Z = false

.field static E:Z = false

.field static F:Z = false

.field static G:Z = false

.field static H:Z = false

.field static I:Lcom/jirbo/adcolony/h; = null

.field static J:Lcom/jirbo/adcolony/AdColonyAd; = null

.field static K:Lcom/jirbo/adcolony/ADCVideo; = null

.field static L:Lcom/jirbo/adcolony/ADCVideo; = null

.field static M:Lcom/jirbo/adcolony/a$a; = null

.field static N:Lcom/jirbo/adcolony/a$b; = null

.field static O:Z = false

.field static P:Z = false

.field static Q:Z = false

.field static R:Z = false

.field static S:I = 0x0

.field static T:Ljava/lang/String; = null

.field static U:Ljava/lang/String; = null

.field static V:Ljava/lang/String; = null

.field static W:Ljava/lang/String; = null

.field static X:Ljava/lang/String; = null

.field static Y:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static Z:Lcom/jirbo/adcolony/ADCData$c; = null

.field public static final a:Z = false

.field static aa:Z = false

.field static ab:J = 0x0L

.field static ac:I = 0x0

.field static ad:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field static ae:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/AdColonyV4VCListener;",
            ">;"
        }
    .end annotation
.end field

.field static af:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/AdColonyAdAvailabilityListener;",
            ">;"
        }
    .end annotation
.end field

.field static ag:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/AdColonyNativeAdView;",
            ">;"
        }
    .end annotation
.end field

.field static ah:Ljava/util/HashMap; = null

.field private static ai:Landroid/app/Activity; = null

.field public static final b:Z = false

.field public static final c:Z = false

.field public static final d:Z = false

.field public static e:Ljava/lang/String; = null

.field public static final f:Ljava/lang/String; = null

.field public static final g:I = 0x0

.field public static final h:I = 0x1

.field public static final i:I = 0x2

.field public static final j:I = 0x3

.field static final k:Ljava/lang/String; = "AdColony"

.field static l:Lcom/jirbo/adcolony/d;

.field static m:Z

.field static n:I

.field static o:Z

.field static p:Z

.field static q:Z

.field static r:Z

.field static s:Z

.field static t:Z

.field static u:Z

.field static v:Z

.field static w:I

.field static x:D

.field static y:Z

.field static z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/jirbo/adcolony/d;

    invoke-direct {v0}, Lcom/jirbo/adcolony/d;-><init>()V

    sput-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    const/4 v0, 0x2

    sput v0, Lcom/jirbo/adcolony/a;->n:I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/a;->u:Z

    const/4 v1, 0x1

    sput-boolean v1, Lcom/jirbo/adcolony/a;->v:Z

    sput v0, Lcom/jirbo/adcolony/a;->w:I

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sput-wide v2, Lcom/jirbo/adcolony/a;->x:D

    sput-boolean v0, Lcom/jirbo/adcolony/a;->y:Z

    sput-boolean v0, Lcom/jirbo/adcolony/a;->z:Z

    sput-boolean v0, Lcom/jirbo/adcolony/a;->A:Z

    sput-boolean v0, Lcom/jirbo/adcolony/a;->B:Z

    sput-boolean v1, Lcom/jirbo/adcolony/a;->C:Z

    sput-boolean v0, Lcom/jirbo/adcolony/a;->F:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/jirbo/adcolony/a;->Y:Ljava/util/ArrayList;

    new-instance v1, Lcom/jirbo/adcolony/ADCData$c;

    invoke-direct {v1}, Lcom/jirbo/adcolony/ADCData$c;-><init>()V

    sput-object v1, Lcom/jirbo/adcolony/a;->Z:Lcom/jirbo/adcolony/ADCData$c;

    sput v0, Lcom/jirbo/adcolony/a;->ac:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jirbo/adcolony/a;->ae:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jirbo/adcolony/a;->af:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(I)V
    .locals 4

    sput p0, Lcom/jirbo/adcolony/a;->n:I

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gtz p0, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, v0, Lcom/jirbo/adcolony/l;->f:Z

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    if-gt p0, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    iput-boolean v3, v0, Lcom/jirbo/adcolony/l;->f:Z

    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const/4 v3, 0x2

    if-gt p0, v3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, v0, Lcom/jirbo/adcolony/l;->f:Z

    sget-object v0, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const/4 v3, 0x3

    if-gt p0, v3, :cond_3

    const/4 v1, 0x1

    :cond_3
    iput-boolean v1, v0, Lcom/jirbo/adcolony/l;->f:Z

    if-gtz p0, :cond_4

    const-string v0, "DEVELOPER LOGGING ENABLED"

    invoke-static {v0}, Lcom/jirbo/adcolony/a;->b(Ljava/lang/String;)V

    :cond_4
    if-gt p0, v2, :cond_5

    const-string p0, "DEBUG LOGGING ENABLED"

    invoke-static {p0}, Lcom/jirbo/adcolony/a;->c(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method static a(ILjava/lang/String;)V
    .locals 2

    sget v0, Lcom/jirbo/adcolony/a;->n:I

    if-gt v0, p0, :cond_3

    const-string v0, "AdColony"

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method static a(Landroid/app/Activity;)V
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->ai:Landroid/app/Activity;

    if-eq p0, v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    sput-object p0, Lcom/jirbo/adcolony/a;->ai:Landroid/app/Activity;

    new-instance p0, Lcom/jirbo/adcolony/a$a;

    invoke-direct {p0}, Lcom/jirbo/adcolony/a$a;-><init>()V

    sput-object p0, Lcom/jirbo/adcolony/a;->M:Lcom/jirbo/adcolony/a$a;

    new-instance p0, Lcom/jirbo/adcolony/a$b;

    invoke-direct {p0}, Lcom/jirbo/adcolony/a$b;-><init>()V

    sput-object p0, Lcom/jirbo/adcolony/a;->N:Lcom/jirbo/adcolony/a$b;

    new-instance p0, Lcom/jirbo/adcolony/p$a;

    invoke-direct {p0}, Lcom/jirbo/adcolony/p$a;-><init>()V

    :cond_1
    :goto_0
    return-void
.end method

.method static a(Lcom/jirbo/adcolony/AdColonyNativeAdView;)V
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static a(Lcom/jirbo/adcolony/j;)V
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/j;)V

    return-void
.end method

.method static a(Ljava/lang/RuntimeException;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->G:Z

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jirbo/adcolony/a;->e(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->printStackTrace()V

    return-void
.end method

.method static a(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->G:Z

    invoke-static {p0}, Lcom/jirbo/adcolony/a;->e(Ljava/lang/String;)V

    return-void
.end method

.method static a(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    return-void
.end method

.method static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0, p1}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0, p1, p2}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    return-void
.end method

.method static a()Z
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->ai:Landroid/app/Activity;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static b()Landroid/app/Activity;
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/a;->ai:Landroid/app/Activity;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Lcom/jirbo/adcolony/AdColonyException;

    const-string v1, "AdColony.configure() must be called before any other AdColony methods. If you have called AdColony.configure(), the Activity reference you passed in via AdColony.configure() OR AdColony.resume() is null."

    invoke-direct {v0, v1}, Lcom/jirbo/adcolony/AdColonyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static b(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/a;->p:Z

    invoke-static {p0}, Lcom/jirbo/adcolony/a;->a(Landroid/app/Activity;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/jirbo/adcolony/a;->I:Lcom/jirbo/adcolony/h;

    invoke-static {}, Lcom/jirbo/adcolony/g;->i()Z

    move-result p0

    sput-boolean p0, Lcom/jirbo/adcolony/a;->m:Z

    sget-boolean p0, Lcom/jirbo/adcolony/a;->G:Z

    if-eqz p0, :cond_0

    sput-boolean v0, Lcom/jirbo/adcolony/a;->G:Z

    sput-boolean v0, Lcom/jirbo/adcolony/a;->o:Z

    new-instance p0, Lcom/jirbo/adcolony/d;

    invoke-direct {p0}, Lcom/jirbo/adcolony/d;-><init>()V

    sput-object p0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    :cond_0
    return-void
.end method

.method static b(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lcom/jirbo/adcolony/a;->a(ILjava/lang/String;)V

    return-void
.end method

.method static b(I)Z
    .locals 1

    sget v0, Lcom/jirbo/adcolony/a;->n:I

    if-gt v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static c(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0, p0}, Lcom/jirbo/adcolony/a;->a(ILjava/lang/String;)V

    return-void
.end method

.method static c()Z
    .locals 1

    sget-boolean v0, Lcom/jirbo/adcolony/a;->G:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/jirbo/adcolony/a;->q:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/jirbo/adcolony/a;->o:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static d(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    invoke-static {v0, p0}, Lcom/jirbo/adcolony/a;->a(ILjava/lang/String;)V

    return-void
.end method

.method static d()Z
    .locals 1

    sget-boolean v0, Lcom/jirbo/adcolony/a;->o:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/jirbo/adcolony/a;->G:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/jirbo/adcolony/a;->q:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static e()V
    .locals 0

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    return-void
.end method

.method static e(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x3

    invoke-static {v0, p0}, Lcom/jirbo/adcolony/a;->a(ILjava/lang/String;)V

    return-void
.end method

.method static f(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static f()Z
    .locals 1

    sget v0, Lcom/jirbo/adcolony/a;->n:I

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static g(Ljava/lang/String;)D
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0
.end method

.method static g()Z
    .locals 2

    sget v0, Lcom/jirbo/adcolony/a;->n:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static h(Ljava/lang/String;)I
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0}, Lcom/jirbo/adcolony/d;->b(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static h()V
    .locals 9

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    sget-object v0, Lcom/jirbo/adcolony/a;->af:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/jirbo/adcolony/a;->ah:Ljava/util/HashMap;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/jirbo/adcolony/AdColony;->isZoneV4VC(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    sget-object v3, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6, v5, v4}, Lcom/jirbo/adcolony/d;->b(Ljava/lang/String;ZZ)Z

    move-result v3

    goto :goto_0

    :cond_2
    sget-object v3, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6, v5, v4}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;ZZ)Z

    move-result v3

    :goto_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lcom/jirbo/adcolony/AdColony;->isZoneNative(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v3, Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v6

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/16 v8, 0x12c

    invoke-direct {v3, v6, v7, v8, v5}, Lcom/jirbo/adcolony/AdColonyNativeAdView;-><init>(Landroid/app/Activity;Ljava/lang/String;IZ)V

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->b(Z)Z

    move-result v3

    :cond_3
    if-eq v2, v3, :cond_1

    sget-object v2, Lcom/jirbo/adcolony/a;->ah:Ljava/util/HashMap;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    sget-object v2, Lcom/jirbo/adcolony/a;->af:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v4, v2, :cond_1

    sget-object v2, Lcom/jirbo/adcolony/a;->af:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jirbo/adcolony/AdColonyAdAvailabilityListener;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v2, v3, v5}, Lcom/jirbo/adcolony/AdColonyAdAvailabilityListener;->onAdColonyAdAvailabilityChange(ZLjava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return-void
.end method

.method static i(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0}, Lcom/jirbo/adcolony/d;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static j(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    invoke-virtual {v0, p0}, Lcom/jirbo/adcolony/d;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static k(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
