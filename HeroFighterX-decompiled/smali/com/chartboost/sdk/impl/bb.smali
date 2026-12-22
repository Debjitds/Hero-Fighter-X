.class public final Lcom/chartboost/sdk/impl/bb;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bb$a;
    }
.end annotation


# static fields
.field private static c:Lcom/chartboost/sdk/impl/bb;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/bb$a;

.field private b:Lcom/chartboost/sdk/Model/a;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/bb$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bb;->a:Lcom/chartboost/sdk/impl/bb$a;

    return-void
.end method

.method public static a(Lcom/chartboost/sdk/impl/bb$a;)Lcom/chartboost/sdk/impl/bb;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bb;->c:Lcom/chartboost/sdk/impl/bb;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/bb;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/bb;-><init>(Lcom/chartboost/sdk/impl/bb$a;)V

    sput-object v0, Lcom/chartboost/sdk/impl/bb;->c:Lcom/chartboost/sdk/impl/bb;

    :cond_0
    sget-object p0, Lcom/chartboost/sdk/impl/bb;->c:Lcom/chartboost/sdk/impl/bb;

    return-object p0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bb;Ljava/lang/String;Landroid/content/Context;Lcom/chartboost/sdk/c$b;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/bb;->a(Ljava/lang/String;Landroid/content/Context;Lcom/chartboost/sdk/c$b;)V

    return-void
.end method

.method private a(Ljava/lang/String;Landroid/content/Context;Lcom/chartboost/sdk/c$b;)V
    .locals 9

    const-string v0, "android.intent.action.VIEW"

    const-string v1, "http://market.android.com/"

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bb;->b:Lcom/chartboost/sdk/Model/a;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/chartboost/sdk/Model/a;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bb;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v3, Lcom/chartboost/sdk/Model/a$b;->f:Lcom/chartboost/sdk/Model/a$b;

    iput-object v3, v2, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    :cond_0
    if-nez p2, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, p2

    :goto_0
    if-nez v2, :cond_2

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bb;->a:Lcom/chartboost/sdk/impl/bb$a;

    if-eqz v1, :cond_7

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bb;->b:Lcom/chartboost/sdk/Model/a;

    const/4 v3, 0x0

    sget-object v5, Lcom/chartboost/sdk/Model/CBError$CBClickError;->NO_HOST_ACTIVITY:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    move-object v4, p1

    move-object v6, p3

    invoke-interface/range {v1 .. v6}, Lcom/chartboost/sdk/impl/bb$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;Lcom/chartboost/sdk/c$b;)V

    return-void

    :cond_2
    const/high16 v3, 0x10000000

    :try_start_0
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    instance-of v6, v2, Landroid/app/Activity;

    if-nez v6, :cond_3

    invoke-virtual {v5, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_3
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v2, v5}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    const-string v5, "market://"

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x9

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :try_start_2
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    instance-of v0, v2, Landroid/app/Activity;

    if-nez v0, :cond_4

    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_4
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v2, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v6, v1

    goto :goto_3

    :catch_1
    move-exception v0

    move-object v6, v1

    goto :goto_1

    :catch_2
    move-exception v0

    move-object v6, p1

    :goto_1
    const-string v1, "CBURLOpener"

    const-string v2, "Exception raised openeing an inavld playstore URL"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/bb;->a:Lcom/chartboost/sdk/impl/bb$a;

    if-eqz v3, :cond_7

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bb;->b:Lcom/chartboost/sdk/Model/a;

    const/4 v5, 0x0

    sget-object v7, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_UNRECOGNIZED:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    goto :goto_4

    :cond_5
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bb;->a:Lcom/chartboost/sdk/impl/bb$a;

    if-eqz v1, :cond_6

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bb;->b:Lcom/chartboost/sdk/Model/a;

    const/4 v3, 0x0

    sget-object v5, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_UNRECOGNIZED:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    move-object v4, p1

    move-object v6, p3

    invoke-interface/range {v1 .. v6}, Lcom/chartboost/sdk/impl/bb$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;Lcom/chartboost/sdk/c$b;)V

    :cond_6
    :goto_2
    move-object v6, p1

    :goto_3
    iget-object v3, p0, Lcom/chartboost/sdk/impl/bb;->a:Lcom/chartboost/sdk/impl/bb$a;

    if-eqz v3, :cond_7

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bb;->b:Lcom/chartboost/sdk/Model/a;

    const/4 v5, 0x1

    const/4 v7, 0x0

    :goto_4
    move-object v8, p3

    invoke-interface/range {v3 .. v8}, Lcom/chartboost/sdk/impl/bb$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;Lcom/chartboost/sdk/c$b;)V

    :cond_7
    return-void
.end method

.method public static a(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    instance-of v3, v1, Landroid/app/Activity;

    if-nez v3, :cond_0

    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/high16 v1, 0x10000

    invoke-virtual {p0, v2, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0

    :catch_0
    move-exception p0

    const-string v1, "CBURLOpener"

    const-string v2, "Cannot open URL"

    invoke-static {v1, v2, p0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Landroid/app/Activity;Lcom/chartboost/sdk/c$b;)V
    .locals 6

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bb;->b:Lcom/chartboost/sdk/Model/a;

    :try_start_0
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v2}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bb;->a:Lcom/chartboost/sdk/impl/bb$a;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    sget-object v4, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_INVALID:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    move-object v1, p1

    move-object v3, p2

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/chartboost/sdk/impl/bb$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;Lcom/chartboost/sdk/c$b;)V

    return-void

    :cond_0
    const-string v1, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "https"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0, p2, p3, p4}, Lcom/chartboost/sdk/impl/bb;->a(Ljava/lang/String;Landroid/content/Context;Lcom/chartboost/sdk/c$b;)V

    return-void

    :cond_1
    new-instance v1, Lcom/chartboost/sdk/impl/bb$1;

    invoke-direct {v1, p0, p2, p3, p4}, Lcom/chartboost/sdk/impl/bb$1;-><init>(Lcom/chartboost/sdk/impl/bb;Ljava/lang/String;Landroid/app/Activity;Lcom/chartboost/sdk/c$b;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    nop

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bb;->a:Lcom/chartboost/sdk/impl/bb$a;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    sget-object v4, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_INVALID:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    move-object v1, p1

    move-object v3, p2

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/chartboost/sdk/impl/bb$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;Lcom/chartboost/sdk/c$b;)V

    :cond_2
    return-void
.end method
