.class public Lcom/google/android/gms/internal/cx;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/cx$a;
    }
.end annotation


# instance fields
.field private fm:Lcom/google/android/gms/internal/al;

.field private final fx:Ljava/lang/Object;

.field protected final gv:Lcom/google/android/gms/internal/cw;

.field private final iU:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/an;",
            ">;"
        }
    .end annotation
.end field

.field private iV:Lcom/google/android/gms/internal/q;

.field private iW:Lcom/google/android/gms/internal/bn;

.field private iX:Lcom/google/android/gms/internal/cx$a;

.field private iY:Z

.field private iZ:Z

.field private ja:Lcom/google/android/gms/internal/bq;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cw;Z)V
    .locals 1

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cx;->iU:Ljava/util/HashMap;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cx;->fx:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cx;->iY:Z

    iput-object p1, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    iput-boolean p2, p0, Lcom/google/android/gms/internal/cx;->iZ:Z

    return-void
.end method

.method private a(Lcom/google/android/gms/internal/bm;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/bk;->a(Landroid/content/Context;Lcom/google/android/gms/internal/bm;)V

    return-void
.end method

.method private static b(Landroid/net/Uri;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p0

    const-string v0, "http"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "https"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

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

.method private c(Landroid/net/Uri;)V
    .locals 5

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/cx;->iU:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/an;

    if-eqz v1, :cond_2

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Landroid/net/UrlQuerySanitizer;

    invoke-direct {v3}, Landroid/net/UrlQuerySanitizer;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/net/UrlQuerySanitizer;->setAllowUnregisteredParamaters(Z)V

    invoke-static {}, Landroid/net/UrlQuerySanitizer;->getAllButNulLegal()Landroid/net/UrlQuerySanitizer$ValueSanitizer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/UrlQuerySanitizer;->setUnregisteredParameterValueSanitizer(Landroid/net/UrlQuerySanitizer$ValueSanitizer;)V

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/net/UrlQuerySanitizer;->parseUrl(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/net/UrlQuerySanitizer;->getParameterList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/UrlQuerySanitizer$ParameterValuePair;

    iget-object v4, v3, Landroid/net/UrlQuerySanitizer$ParameterValuePair;->mParameter:Ljava/lang/String;

    iget-object v3, v3, Landroid/net/UrlQuerySanitizer$ParameterValuePair;->mValue:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->n(I)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "Received GMSG: "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-interface {v1, p1, v2}, Lcom/google/android/gms/internal/an;->a(Lcom/google/android/gms/internal/cw;Ljava/util/Map;)V

    return-void

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No GMSG handler found for GMSG: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final Y()V
    .locals 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->fx:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/google/android/gms/internal/cx;->iY:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/gms/internal/cx;->iZ:Z

    iget-object v1, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cw;->aB()Lcom/google/android/gms/internal/bk;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/google/android/gms/internal/cs;->ay()Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/google/android/gms/internal/cs;->iI:Landroid/os/Handler;

    new-instance v3, Lcom/google/android/gms/internal/cx$1;

    invoke-direct {v3, p0, v1}, Lcom/google/android/gms/internal/cx$1;-><init>(Lcom/google/android/gms/internal/cx;Lcom/google/android/gms/internal/bk;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/google/android/gms/internal/bk;->Y()V

    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final a(Lcom/google/android/gms/internal/bj;)V
    .locals 7

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aF()Z

    move-result v0

    new-instance v1, Lcom/google/android/gms/internal/bm;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v3, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cw;->y()Lcom/google/android/gms/internal/x;

    move-result-object v3

    iget-boolean v3, v3, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v3, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/google/android/gms/internal/cx;->iV:Lcom/google/android/gms/internal/q;

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/google/android/gms/internal/cx;->iW:Lcom/google/android/gms/internal/bn;

    :goto_1
    move-object v4, v2

    iget-object v5, p0, Lcom/google/android/gms/internal/cx;->ja:Lcom/google/android/gms/internal/bq;

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aE()Lcom/google/android/gms/internal/cu;

    move-result-object v6

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/bj;Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cu;)V

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/bm;)V

    return-void
.end method

.method public final a(Lcom/google/android/gms/internal/cx$a;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/cx;->iX:Lcom/google/android/gms/internal/cx$a;

    return-void
.end method

.method public a(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Z)V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/ak;

    invoke-direct {v0, p3}, Lcom/google/android/gms/internal/ak;-><init>(Lcom/google/android/gms/internal/al;)V

    const-string v1, "/appEvent"

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/canOpenURLs"

    sget-object v1, Lcom/google/android/gms/internal/am;->fn:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/click"

    sget-object v1, Lcom/google/android/gms/internal/am;->fo:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/close"

    sget-object v1, Lcom/google/android/gms/internal/am;->fp:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/customClose"

    sget-object v1, Lcom/google/android/gms/internal/am;->fq:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/httpTrack"

    sget-object v1, Lcom/google/android/gms/internal/am;->fr:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/log"

    sget-object v1, Lcom/google/android/gms/internal/am;->fs:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/open"

    sget-object v1, Lcom/google/android/gms/internal/am;->ft:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/touch"

    sget-object v1, Lcom/google/android/gms/internal/am;->fu:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    const-string v0, "/video"

    sget-object v1, Lcom/google/android/gms/internal/am;->fv:Lcom/google/android/gms/internal/an;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/cx;->a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cx;->iV:Lcom/google/android/gms/internal/q;

    iput-object p2, p0, Lcom/google/android/gms/internal/cx;->iW:Lcom/google/android/gms/internal/bn;

    iput-object p3, p0, Lcom/google/android/gms/internal/cx;->fm:Lcom/google/android/gms/internal/al;

    iput-object p4, p0, Lcom/google/android/gms/internal/cx;->ja:Lcom/google/android/gms/internal/bq;

    invoke-virtual {p0, p5}, Lcom/google/android/gms/internal/cx;->m(Z)V

    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/google/android/gms/internal/an;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->iU:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final a(ZI)V
    .locals 9

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aF()Z

    move-result v0

    new-instance v1, Lcom/google/android/gms/internal/bm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->y()Lcom/google/android/gms/internal/x;

    move-result-object v0

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->iV:Lcom/google/android/gms/internal/q;

    :goto_0
    move-object v2, v0

    iget-object v3, p0, Lcom/google/android/gms/internal/cx;->iW:Lcom/google/android/gms/internal/bn;

    iget-object v4, p0, Lcom/google/android/gms/internal/cx;->ja:Lcom/google/android/gms/internal/bq;

    iget-object v5, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v5}, Lcom/google/android/gms/internal/cw;->aE()Lcom/google/android/gms/internal/cu;

    move-result-object v8

    move v6, p1

    move v7, p2

    invoke-direct/range {v1 .. v8}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cw;ZILcom/google/android/gms/internal/cu;)V

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/bm;)V

    return-void
.end method

.method public final a(ZILjava/lang/String;)V
    .locals 11

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aF()Z

    move-result v0

    new-instance v1, Lcom/google/android/gms/internal/bm;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v3, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cw;->y()Lcom/google/android/gms/internal/x;

    move-result-object v3

    iget-boolean v3, v3, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v3, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/google/android/gms/internal/cx;->iV:Lcom/google/android/gms/internal/q;

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/google/android/gms/internal/cx;->iW:Lcom/google/android/gms/internal/bn;

    :goto_1
    iget-object v4, p0, Lcom/google/android/gms/internal/cx;->fm:Lcom/google/android/gms/internal/al;

    iget-object v5, p0, Lcom/google/android/gms/internal/cx;->ja:Lcom/google/android/gms/internal/bq;

    iget-object v6, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/cw;->aE()Lcom/google/android/gms/internal/cu;

    move-result-object v10

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    move v7, p1

    move v8, p2

    move-object v9, p3

    invoke-direct/range {v1 .. v10}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cw;ZILjava/lang/String;Lcom/google/android/gms/internal/cu;)V

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/bm;)V

    return-void
.end method

.method public final a(ZILjava/lang/String;Ljava/lang/String;)V
    .locals 12

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aF()Z

    move-result v0

    new-instance v1, Lcom/google/android/gms/internal/bm;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v3, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cw;->y()Lcom/google/android/gms/internal/x;

    move-result-object v3

    iget-boolean v3, v3, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v3, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/google/android/gms/internal/cx;->iV:Lcom/google/android/gms/internal/q;

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/google/android/gms/internal/cx;->iW:Lcom/google/android/gms/internal/bn;

    :goto_1
    iget-object v4, p0, Lcom/google/android/gms/internal/cx;->fm:Lcom/google/android/gms/internal/al;

    iget-object v5, p0, Lcom/google/android/gms/internal/cx;->ja:Lcom/google/android/gms/internal/bq;

    iget-object v6, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/cw;->aE()Lcom/google/android/gms/internal/cu;

    move-result-object v11

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    move v7, p1

    move v8, p2

    move-object v9, p3

    move-object/from16 v10, p4

    invoke-direct/range {v1 .. v11}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cw;ZILjava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/cu;)V

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/bm;)V

    return-void
.end method

.method public aJ()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->fx:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/google/android/gms/internal/cx;->iZ:Z

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final m(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/gms/internal/cx;->iY:Z

    return-void
.end method

.method public final onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    iget-object p1, p0, Lcom/google/android/gms/internal/cx;->iX:Lcom/google/android/gms/internal/cx$a;

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-interface {p1, p2}, Lcom/google/android/gms/internal/cx$a;->a(Lcom/google/android/gms/internal/cw;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/cx;->iX:Lcom/google/android/gms/internal/cx$a;

    :cond_0
    return-void
.end method

.method public final reset()V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cx;->fx:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/cx;->iU:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/google/android/gms/internal/cx;->iV:Lcom/google/android/gms/internal/q;

    iput-object v1, p0, Lcom/google/android/gms/internal/cx;->iW:Lcom/google/android/gms/internal/bn;

    iput-object v1, p0, Lcom/google/android/gms/internal/cx;->iX:Lcom/google/android/gms/internal/cx$a;

    iput-object v1, p0, Lcom/google/android/gms/internal/cx;->fm:Lcom/google/android/gms/internal/al;

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/google/android/gms/internal/cx;->iY:Z

    iput-boolean v2, p0, Lcom/google/android/gms/internal/cx;->iZ:Z

    iput-object v1, p0, Lcom/google/android/gms/internal/cx;->ja:Lcom/google/android/gms/internal/bq;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AdWebView shouldOverrideUrlLoading: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "gmsg"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "mobileads.google.com"

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cx;->c(Landroid/net/Uri;)V

    goto :goto_1

    :cond_0
    iget-boolean v1, p0, Lcom/google/android/gms/internal/cx;->iY:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    if-ne p1, v1, :cond_1

    invoke-static {v0}, Lcom/google/android/gms/internal/cx;->b(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cw;->willNotDraw()Z

    move-result p1

    if-nez p1, :cond_3

    :try_start_0
    iget-object p1, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cw;->aD()Lcom/google/android/gms/internal/h;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/h;->a(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/cx;->gv:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cw;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/h;->a(Landroid/net/Uri;Landroid/content/Context;)Landroid/net/Uri;

    move-result-object p1
    :try_end_0
    .catch Lcom/google/android/gms/internal/i; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_0

    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unable to append parameter to URL: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    :cond_2
    :goto_0
    new-instance v1, Lcom/google/android/gms/internal/bj;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v2, "android.intent.action.VIEW"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/google/android/gms/internal/bj;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/bj;)V

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "AdWebView unable to handle URL: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    :goto_1
    const/4 p1, 0x1

    return p1
.end method
