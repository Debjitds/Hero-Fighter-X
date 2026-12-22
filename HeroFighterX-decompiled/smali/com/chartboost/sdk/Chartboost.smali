.class public final Lcom/chartboost/sdk/Chartboost;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Chartboost$CBFramework;,
        Lcom/chartboost/sdk/Chartboost$a;
    }
.end annotation


# static fields
.field protected static volatile a:Landroid/os/Handler; = null

.field protected static b:Lcom/chartboost/sdk/Libraries/k; = null

.field private static volatile c:Lcom/chartboost/sdk/Chartboost; = null

.field private static d:Lcom/chartboost/sdk/CBImpressionActivity; = null

.field private static e:Lcom/chartboost/sdk/Model/a; = null

.field private static f:Lcom/chartboost/sdk/impl/ay; = null

.field private static g:Lcom/chartboost/sdk/impl/ba; = null

.field private static h:Lcom/chartboost/sdk/impl/m; = null

.field private static i:Lcom/chartboost/sdk/Tracking/a; = null

.field private static j:Z = false

.field private static k:Landroid/util/SparseBooleanArray;

.field private static l:Lcom/chartboost/sdk/e;

.field private static m:Lcom/chartboost/sdk/c;

.field private static n:Z

.field private static o:Ljava/lang/Runnable;

.field private static p:Z

.field private static q:Z

.field private static r:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->k:Landroid/util/SparseBooleanArray;

    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/e;

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->m:Lcom/chartboost/sdk/c;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/chartboost/sdk/Chartboost;->n:Z

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    sput-boolean v1, Lcom/chartboost/sdk/Chartboost;->p:Z

    sput-boolean v1, Lcom/chartboost/sdk/Chartboost;->q:Z

    new-instance v0, Lcom/chartboost/sdk/Chartboost$30;

    invoke-direct {v0}, Lcom/chartboost/sdk/Chartboost$30;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->r:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sput-object p0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/Chartboost;

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Landroid/os/Handler;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/b;->a(Landroid/app/Application;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chartboost/sdk/b;->a(Landroid/content/Context;)V

    invoke-static {p2}, Lcom/chartboost/sdk/b;->b(Ljava/lang/String;)V

    invoke-static {p3}, Lcom/chartboost/sdk/b;->c(Ljava/lang/String;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ay;->a()Lcom/chartboost/sdk/impl/ay;

    move-result-object p1

    sput-object p1, Lcom/chartboost/sdk/Chartboost;->f:Lcom/chartboost/sdk/impl/ay;

    invoke-static {}, Lcom/chartboost/sdk/e;->a()Lcom/chartboost/sdk/e;

    move-result-object p1

    sput-object p1, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/e;

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chartboost/sdk/impl/ba;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/ba;

    move-result-object p1

    sput-object p1, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/impl/ba;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ba;->a()Lcom/chartboost/sdk/impl/m;

    move-result-object p1

    sput-object p1, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/m;

    invoke-static {}, Lcom/chartboost/sdk/c;->a()Lcom/chartboost/sdk/c;

    move-result-object p1

    sput-object p1, Lcom/chartboost/sdk/Chartboost;->m:Lcom/chartboost/sdk/c;

    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object p1

    sput-object p1, Lcom/chartboost/sdk/Chartboost;->i:Lcom/chartboost/sdk/Tracking/a;

    sget-object p1, Lcom/chartboost/sdk/Chartboost;->f:Lcom/chartboost/sdk/impl/ay;

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/ay;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->a()Lcom/chartboost/sdk/impl/bd;

    new-instance p1, Lcom/chartboost/sdk/Chartboost$a;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/chartboost/sdk/Chartboost$a;-><init>(Lcom/chartboost/sdk/Chartboost$1;)V

    sput-object p1, Lcom/chartboost/sdk/Chartboost;->o:Ljava/lang/Runnable;

    invoke-static {}, Lcom/chartboost/sdk/Libraries/c;->a()V

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->h()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/Chartboost$1;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/chartboost/sdk/Chartboost;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Chartboost;)Lcom/chartboost/sdk/Chartboost;
    .locals 0

    sput-object p0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/Chartboost;

    return-object p0
.end method

.method protected static a()V
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "Chartboost"

    const-string v1, "The context must be set through the Chartboost method onCreate() before calling startSession()."

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/chartboost/sdk/b;->p()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/chartboost/sdk/Chartboost;->p:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/Chartboost;->q:Z

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->p()V

    return-void

    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/chartboost/sdk/Chartboost;->q:Z

    return-void

    :cond_2
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->p()V

    return-void
.end method

.method private static a(IZ)V
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->k:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p0, p1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void
.end method

.method protected static a(Landroid/app/Activity;)V
    .locals 4

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/b;->a(Landroid/content/Context;)V

    instance-of v0, p0, Lcom/chartboost/sdk/CBImpressionActivity;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/chartboost/sdk/Libraries/k;->a(Landroid/app/Activity;)Lcom/chartboost/sdk/Libraries/k;

    move-result-object v2

    sput-object v2, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    invoke-static {v2, v1}, Lcom/chartboost/sdk/Chartboost;->c(Lcom/chartboost/sdk/Libraries/k;Z)V

    goto :goto_0

    :cond_0
    move-object v2, p0

    check-cast v2, Lcom/chartboost/sdk/CBImpressionActivity;

    invoke-static {v2}, Lcom/chartboost/sdk/Chartboost;->a(Lcom/chartboost/sdk/CBImpressionActivity;)V

    :goto_0
    sget-object v2, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    sget-object v3, Lcom/chartboost/sdk/Chartboost;->o:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/chartboost/sdk/b;->a()Lcom/chartboost/sdk/Chartboost$CBFramework;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/b;->a()Lcom/chartboost/sdk/Chartboost$CBFramework;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Chartboost$CBFramework;->doesWrapperUseCustomBackgroundingBehavior()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz p0, :cond_5

    if-nez v2, :cond_2

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->f(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p0}, Lcom/chartboost/sdk/Libraries/k;->a(Landroid/app/Activity;)Lcom/chartboost/sdk/Libraries/k;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/Libraries/k;Z)V

    if-eqz v0, :cond_3

    sput-boolean v3, Lcom/chartboost/sdk/Chartboost;->n:Z

    :cond_3
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->m:Lcom/chartboost/sdk/c;

    sget-object v1, Lcom/chartboost/sdk/Chartboost;->e:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0, p0, v1}, Lcom/chartboost/sdk/c;->a(Landroid/app/Activity;Lcom/chartboost/sdk/Model/a;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    sput-object p0, Lcom/chartboost/sdk/Chartboost;->e:Lcom/chartboost/sdk/Model/a;

    :cond_4
    sget-object p0, Lcom/chartboost/sdk/Chartboost;->m:Lcom/chartboost/sdk/c;

    invoke-virtual {p0}, Lcom/chartboost/sdk/c;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->y()V

    :cond_5
    :goto_2
    return-void
.end method

.method static synthetic a(Landroid/app/Activity;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Chartboost;->b(Landroid/app/Activity;Z)V

    return-void
.end method

.method protected static a(Lcom/chartboost/sdk/CBImpressionActivity;)V
    .locals 1

    sget-boolean v0, Lcom/chartboost/sdk/Chartboost;->j:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/CBImpressionActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/b;->a(Landroid/content/Context;)V

    sput-object p0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/chartboost/sdk/Chartboost;->j:Z

    :cond_0
    sget-object p0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->o:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected static a(Lcom/chartboost/sdk/Libraries/k;)V
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/c;->a()Lcom/chartboost/sdk/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chartboost/sdk/c;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object p0

    invoke-static {}, Lcom/chartboost/sdk/b;->a()Lcom/chartboost/sdk/Chartboost$CBFramework;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/b;->a()Lcom/chartboost/sdk/Chartboost$CBFramework;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Chartboost$CBFramework;->ordinal()I

    move-result v0

    sget-object v1, Lcom/chartboost/sdk/Chartboost$CBFramework;->CBFrameworkUnity:Lcom/chartboost/sdk/Chartboost$CBFramework;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Chartboost$CBFramework;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->a()V

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->x()V

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/Libraries/k;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Chartboost;->c(Lcom/chartboost/sdk/Libraries/k;Z)V

    return-void
.end method

.method protected static a(Lcom/chartboost/sdk/Model/a;)V
    .locals 6

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->h()Lcom/chartboost/sdk/e;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/e;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/e;->d()Lcom/chartboost/sdk/impl/bp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bp;->h()Lcom/chartboost/sdk/Model/a;

    move-result-object v1

    if-eq v1, p0, :cond_0

    :goto_0
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->IMPRESSION_ALREADY_VISIBLE:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    :goto_1
    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v1

    if-eqz v1, :cond_b

    sget-boolean v1, Lcom/chartboost/sdk/Chartboost;->j:Z

    const-string v2, "Chartboost"

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->f()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/Model/a;)V

    return-void

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->f()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "Activity not found to display the view"

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_HOST_ACTIVITY:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Model/a;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    goto :goto_2

    :cond_2
    const-string v0, "Missing view controller to manage the open impression activity"

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_2
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->ERROR_DISPLAYING_VIEW:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->q()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    :goto_3
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_HOST_ACTIVITY:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    goto :goto_1

    :cond_5
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->getHostActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_6

    const-string v0, "Failed to display impression as the host activity reference has been lost!"

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    sget-object v1, Lcom/chartboost/sdk/Chartboost;->e:Lcom/chartboost/sdk/Model/a;

    if-eqz v1, :cond_7

    if-eq v1, p0, :cond_7

    goto :goto_0

    :cond_7
    sput-object p0, Lcom/chartboost/sdk/Chartboost;->e:Lcom/chartboost/sdk/Model/a;

    new-instance p0, Landroid/content/Intent;

    const-class v1, Lcom/chartboost/sdk/CBImpressionActivity;

    invoke-direct {p0, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v1, v1, 0x400

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_8

    const/4 v1, 0x1

    goto :goto_4

    :cond_8
    const/4 v1, 0x0

    :goto_4
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v5, v5, 0x800

    if-eqz v5, :cond_9

    const/4 v5, 0x1

    goto :goto_5

    :cond_9
    const/4 v5, 0x0

    :goto_5
    if-eqz v1, :cond_a

    if-nez v5, :cond_a

    const/4 v3, 0x1

    :cond_a
    const-string v1, "paramFullscreen"

    invoke-virtual {p0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :try_start_0
    invoke-virtual {v0, p0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    sput-boolean v4, Lcom/chartboost/sdk/Chartboost;->n:Z
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string p0, "Chartboost impression activity not declared in manifest. Please add the following inside your manifest\'s <application> tag: \n<activity android:name=\"com.chartboost.sdk.CBImpressionActivity\" android:theme=\"@android:style/Theme.Translucent.NoTitleBar\" android:excludeFromRecents=\"true\" />"

    invoke-static {v2, p0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_b
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->h()Lcom/chartboost/sdk/e;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->q()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/e;->a(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method protected static a(Ljava/lang/Runnable;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->b()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/chartboost/sdk/Chartboost;->q:Z

    return p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/CBImpressionActivity;)Lcom/chartboost/sdk/CBImpressionActivity;
    .locals 0

    sput-object p0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    return-object p0
.end method

.method static synthetic b(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    sput-object p0, Lcom/chartboost/sdk/Chartboost;->o:Ljava/lang/Runnable;

    return-object p0
.end method

.method protected static b()V
    .locals 4

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    sget-object v1, Lcom/chartboost/sdk/Chartboost;->r:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->c()V

    return-void
.end method

.method protected static b(Landroid/app/Activity;)V
    .locals 1

    invoke-static {p0}, Lcom/chartboost/sdk/Libraries/k;->a(Landroid/app/Activity;)Lcom/chartboost/sdk/Libraries/k;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/Libraries/k;Z)V

    const/4 p0, 0x0

    sput-object p0, Lcom/chartboost/sdk/Chartboost;->e:Lcom/chartboost/sdk/Model/a;

    return-void
.end method

.method private static b(Landroid/app/Activity;Z)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Chartboost;->a(IZ)V

    return-void
.end method

.method protected static b(Lcom/chartboost/sdk/Libraries/k;)V
    .locals 0

    invoke-static {}, Lcom/chartboost/sdk/c;->a()Lcom/chartboost/sdk/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chartboost/sdk/c;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->z()V

    :cond_0
    return-void
.end method

.method private static b(Lcom/chartboost/sdk/Libraries/k;Z)V
    .locals 0

    return-void
.end method

.method protected static c()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/Chartboost;->p:Z

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->i:Lcom/chartboost/sdk/Tracking/a;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->i:Lcom/chartboost/sdk/Tracking/a;

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->i:Lcom/chartboost/sdk/Tracking/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Tracking/a;->c()V

    return-void
.end method

.method protected static c(Landroid/app/Activity;)V
    .locals 2

    invoke-static {p0}, Lcom/chartboost/sdk/impl/bg;->a(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    new-instance v1, Lcom/chartboost/sdk/Chartboost$25;

    invoke-direct {v1, p0}, Lcom/chartboost/sdk/Chartboost$25;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected static c(Lcom/chartboost/sdk/Libraries/k;)V
    .locals 3

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->h()Lcom/chartboost/sdk/e;

    move-result-object v0

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->g(Lcom/chartboost/sdk/Libraries/k;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/c;->a()Lcom/chartboost/sdk/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/c;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/e;->c(Lcom/chartboost/sdk/Model/a;)V

    sput-object v1, Lcom/chartboost/sdk/Chartboost;->e:Lcom/chartboost/sdk/Model/a;

    :cond_0
    invoke-static {p0, v2}, Lcom/chartboost/sdk/Chartboost;->b(Lcom/chartboost/sdk/Libraries/k;Z)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/k;->get()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/chartboost/sdk/CBImpressionActivity;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->g()V

    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/k;->get()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/chartboost/sdk/CBImpressionActivity;

    if-nez v0, :cond_2

    invoke-static {p0, v2}, Lcom/chartboost/sdk/Chartboost;->c(Lcom/chartboost/sdk/Libraries/k;Z)V

    :cond_2
    return-void
.end method

.method private static c(Lcom/chartboost/sdk/Libraries/k;Z)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/k;->a()I

    move-result p0

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Chartboost;->a(IZ)V

    return-void
.end method

.method public static cacheInterstitial(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$6;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$6;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static cacheMoreApps(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$9;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$9;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static cacheRewardedVideo(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$4;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$4;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static clearCache()V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->q()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/bc;->a()Lcom/chartboost/sdk/impl/bc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bc;->b()V

    invoke-static {}, Lcom/chartboost/sdk/impl/af;->h()Lcom/chartboost/sdk/impl/af;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/af;->a()V

    invoke-static {}, Lcom/chartboost/sdk/impl/ae;->f()Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ae;->a()V

    invoke-static {}, Lcom/chartboost/sdk/impl/av;->f()Lcom/chartboost/sdk/impl/av;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/av;->a()V

    invoke-static {}, Lcom/chartboost/sdk/InPlay/a;->b()V

    return-void
.end method

.method public static closeImpression()V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$8;

    invoke-direct {v0}, Lcom/chartboost/sdk/Chartboost$8;-><init>()V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic d(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->e(Landroid/app/Activity;)V

    return-void
.end method

.method protected static d()Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->e()Z

    move-result v0

    return v0
.end method

.method protected static d(Lcom/chartboost/sdk/Libraries/k;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Lcom/chartboost/sdk/Chartboost;->k:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/k;->a()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return p0

    :cond_1
    return v0
.end method

.method public static didPassAgeGate(Z)V
    .locals 0

    invoke-static {p0}, Lcom/chartboost/sdk/b;->d(Z)V

    return-void
.end method

.method private static e(Landroid/app/Activity;)V
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Libraries/k;->b(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->q()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->f(Lcom/chartboost/sdk/Libraries/k;)V

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Chartboost;->c(Lcom/chartboost/sdk/Libraries/k;Z)V

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->a:Landroid/os/Handler;

    sget-object v1, Lcom/chartboost/sdk/Chartboost;->o:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {p0}, Lcom/chartboost/sdk/Libraries/k;->a(Landroid/app/Activity;)Lcom/chartboost/sdk/Libraries/k;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->getImpressionsUseActivities()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->c(Landroid/app/Activity;)V

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->d()V

    return-void
.end method

.method static synthetic e(Lcom/chartboost/sdk/Libraries/k;)V
    .locals 0

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->f(Lcom/chartboost/sdk/Libraries/k;)V

    return-void
.end method

.method protected static e()Z
    .locals 5

    invoke-static {}, Lcom/chartboost/sdk/c;->a()Lcom/chartboost/sdk/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/c;->c()Lcom/chartboost/sdk/Model/a;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget-object v3, v1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    sget-object v4, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-ne v3, v4, :cond_1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a;->w()Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    new-instance v1, Lcom/chartboost/sdk/Chartboost$35;

    invoke-direct {v1, v0}, Lcom/chartboost/sdk/Chartboost$35;-><init>(Lcom/chartboost/sdk/c;)V

    invoke-static {v1}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return v2

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->h()Lcom/chartboost/sdk/e;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/chartboost/sdk/e;->b()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Lcom/chartboost/sdk/Chartboost$2;

    invoke-direct {v3, v1, v0}, Lcom/chartboost/sdk/Chartboost$2;-><init>(Lcom/chartboost/sdk/e;Lcom/chartboost/sdk/c;)V

    invoke-static {v3}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return v2

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method protected static f()Landroid/app/Activity;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->getHostActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method private static f(Lcom/chartboost/sdk/Libraries/k;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/chartboost/sdk/Chartboost;->c(Lcom/chartboost/sdk/Libraries/k;)V

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/k;->get()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/chartboost/sdk/CBImpressionActivity;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chartboost/sdk/Chartboost;->c(Lcom/chartboost/sdk/Libraries/k;Z)V

    :cond_1
    sget-object p0, Lcom/chartboost/sdk/Chartboost;->f:Lcom/chartboost/sdk/impl/ay;

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ay;->c(Landroid/content/Context;)V

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result p0

    if-nez p0, :cond_2

    sget-object p0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/m;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/m;->b()V

    :cond_2
    sget-object p0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/impl/ba;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ba;->g()V

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->b()V

    return-void
.end method

.method private static f(Landroid/app/Activity;)Z
    .locals 3

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    if-ne v0, p0, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    if-nez v0, :cond_3

    if-nez p0, :cond_2

    return v1

    :cond_2
    return v2

    :cond_3
    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Libraries/k;->b(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method private static forwardTouchEventsAIR(Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$29;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$29;-><init>(Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected static g()V
    .locals 1

    sget-boolean v0, Lcom/chartboost/sdk/Chartboost;->j:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/Chartboost;->j:Z

    :cond_0
    return-void
.end method

.method private static g(Lcom/chartboost/sdk/Libraries/k;)Z
    .locals 3

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-nez p0, :cond_1

    sget-object p0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    if-nez p0, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/Libraries/k;->b(Landroid/app/Activity;)Z

    move-result p0

    return p0

    :cond_2
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    if-nez v0, :cond_4

    if-nez p0, :cond_3

    return v1

    :cond_3
    return v2

    :cond_4
    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Libraries/k;->a(Lcom/chartboost/sdk/Libraries/k;)Z

    move-result p0

    return p0
.end method

.method public static getAutoCacheAds()Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->j()Z

    move-result v0

    return v0
.end method

.method public static getCustomId()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->o()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDelegate()Lcom/chartboost/sdk/a;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object v0

    return-object v0
.end method

.method protected static getHostActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/k;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getImpressionsUseActivities()Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    return v0
.end method

.method public static getLoggingLevel()Lcom/chartboost/sdk/Libraries/CBLogging$Level;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->n()Lcom/chartboost/sdk/Libraries/CBLogging$Level;

    move-result-object v0

    return-object v0
.end method

.method protected static getValidContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/k;->b()Landroid/content/Context;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method protected static h()Lcom/chartboost/sdk/e;
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->f()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->l:Lcom/chartboost/sdk/e;

    return-object v0
.end method

.method public static hasInterstitial(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->q()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/ae;->f()Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/ae;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasMoreApps(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->q()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/av;->f()Lcom/chartboost/sdk/impl/av;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/av;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasRewardedVideo(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->q()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/af;->h()Lcom/chartboost/sdk/impl/af;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/impl/af;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic i()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->o:Ljava/lang/Runnable;

    return-object v0
.end method

.method public static isAnyViewVisible()Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->h()Lcom/chartboost/sdk/e;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lcom/chartboost/sdk/e;->c()Z

    move-result v0

    return v0
.end method

.method static synthetic j()Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->q()Z

    move-result v0

    return v0
.end method

.method static synthetic k()Lcom/chartboost/sdk/impl/ay;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->f:Lcom/chartboost/sdk/impl/ay;

    return-object v0
.end method

.method static synthetic l()Lcom/chartboost/sdk/impl/m;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->h:Lcom/chartboost/sdk/impl/m;

    return-object v0
.end method

.method static synthetic m()Lcom/chartboost/sdk/impl/ba;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->g:Lcom/chartboost/sdk/impl/ba;

    return-object v0
.end method

.method static synthetic n()Z
    .locals 1

    sget-boolean v0, Lcom/chartboost/sdk/Chartboost;->q:Z

    return v0
.end method

.method static synthetic o()Lcom/chartboost/sdk/CBImpressionActivity;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->d:Lcom/chartboost/sdk/CBImpressionActivity;

    return-object v0
.end method

.method public static onBackPressed()Z
    .locals 3

    invoke-static {}, Lcom/chartboost/sdk/b;->t()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    if-nez v0, :cond_1

    const-string v0, "Chartboost"

    const-string v2, "The Chartboost methods onCreate(), onStart(), onStop(), and onDestroy() must be called in the corresponding methods of your activity in order for Chartboost to function properly."

    invoke-static {v0, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return v1

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/b;->h()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/chartboost/sdk/Chartboost;->n:Z

    if-eqz v0, :cond_2

    sput-boolean v1, Lcom/chartboost/sdk/Chartboost;->n:Z

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->d()Z

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1

    :cond_3
    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->d()Z

    move-result v0

    return v0
.end method

.method public static onCreate(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/chartboost/sdk/b;->a(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Chartboost$12;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$12;-><init>(Landroid/app/Activity;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static onDestroy(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/chartboost/sdk/b;->a(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Chartboost$3;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$3;-><init>(Landroid/app/Activity;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static onPause(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/chartboost/sdk/b;->a(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Chartboost$33;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$33;-><init>(Landroid/app/Activity;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static onResume(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/chartboost/sdk/b;->a(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Chartboost$32;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$32;-><init>(Landroid/app/Activity;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static onStart(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/chartboost/sdk/b;->a(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Chartboost$23;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$23;-><init>(Landroid/app/Activity;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static onStop(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/b;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/chartboost/sdk/b;->a(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Chartboost$34;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$34;-><init>(Landroid/app/Activity;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static p()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/chartboost/sdk/Chartboost;->p:Z

    invoke-static {v0}, Lcom/chartboost/sdk/b;->c(Z)V

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->i:Lcom/chartboost/sdk/Tracking/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Tracking/a;->h()V

    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->b()V

    new-instance v0, Lcom/chartboost/sdk/Chartboost$31;

    invoke-direct {v0}, Lcom/chartboost/sdk/Chartboost$31;-><init>()V

    invoke-static {v0}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/b$a;)V

    return-void
.end method

.method private static q()Z
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->b:Lcom/chartboost/sdk/Libraries/k;

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->d(Lcom/chartboost/sdk/Libraries/k;)Z

    move-result v0

    return v0
.end method

.method public static setAutoCacheAds(Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$19;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$19;-><init>(Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setCustomId(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$16;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$16;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setDelegate(Lcom/chartboost/sdk/ChartboostDelegate;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$18;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$18;-><init>(Lcom/chartboost/sdk/ChartboostDelegate;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setFramework(Lcom/chartboost/sdk/Chartboost$CBFramework;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$13;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$13;-><init>(Lcom/chartboost/sdk/Chartboost$CBFramework;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setFramework(Lcom/chartboost/sdk/Chartboost$CBFramework;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$14;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/Chartboost$14;-><init>(Lcom/chartboost/sdk/Chartboost$CBFramework;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setFrameworkVersion(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$15;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$15;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setImpressionsUseActivities(Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$24;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$24;-><init>(Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setLoggingLevel(Lcom/chartboost/sdk/Libraries/CBLogging$Level;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$17;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$17;-><init>(Lcom/chartboost/sdk/Libraries/CBLogging$Level;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setMediation(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$11;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/Chartboost$11;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setShouldDisplayLoadingViewForMoreApps(Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$21;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$21;-><init>(Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setShouldPauseClickForConfirmation(Z)V
    .locals 0

    invoke-static {p0}, Lcom/chartboost/sdk/b;->e(Z)V

    return-void
.end method

.method public static setShouldPrefetchVideoContent(Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$22;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$22;-><init>(Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setShouldRequestInterstitialsInFirstSession(Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$20;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$20;-><init>(Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static showInterstitial(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$7;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$7;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static showInterstitialAIR(Ljava/lang/String;Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$26;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/Chartboost$26;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static showMoreApps(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$10;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$10;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static showMoreAppsAIR(Ljava/lang/String;Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$27;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/Chartboost$27;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static showRewardedVideo(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$5;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Chartboost$5;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static showRewardedVideoAIR(Ljava/lang/String;Z)V
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/Chartboost$28;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/Chartboost$28;-><init>(Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static startWithAppId(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/Chartboost;

    if-nez v0, :cond_5

    const-class v0, Lcom/chartboost/sdk/Chartboost;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/Chartboost;->c:Lcom/chartboost/sdk/Chartboost;

    if-nez v0, :cond_4

    if-nez p0, :cond_0

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_0

    const-string p0, "Chartboost"

    const-string p1, "Activity object is null. Please pass a valid activity object"

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lcom/chartboost/sdk/b;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string p0, "Chartboost"

    const-string p1, "Permissions not set correctly"

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/chartboost/sdk/Chartboost$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/chartboost/sdk/Chartboost$1;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chartboost/sdk/Chartboost;->a(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_3
    :goto_0
    const-string p0, "Chartboost"

    const-string p1, "AppId or AppSignature is null. Please pass a valid id\'s"

    invoke-static {p0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_4
    :goto_1
    const-class p0, Lcom/chartboost/sdk/Chartboost;

    monitor-exit p0

    return-void

    :goto_2
    const-class p1, Lcom/chartboost/sdk/Chartboost;

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_5
    return-void
.end method
