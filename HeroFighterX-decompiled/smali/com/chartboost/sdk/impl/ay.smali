.class public Lcom/chartboost/sdk/impl/ay;
.super Ljava/util/Observable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ay$a;,
        Lcom/chartboost/sdk/impl/ay$b;
    }
.end annotation


# static fields
.field private static c:Lcom/chartboost/sdk/impl/ay;

.field private static d:Lcom/chartboost/sdk/impl/ay$b;


# instance fields
.field private a:Z

.field private b:Z

.field private e:Lcom/chartboost/sdk/impl/ay$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ay$b;->a:Lcom/chartboost/sdk/impl/ay$b;

    sput-object v0, Lcom/chartboost/sdk/impl/ay;->d:Lcom/chartboost/sdk/impl/ay$b;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/util/Observable;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->b:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Lcom/chartboost/sdk/impl/ay$a;

    new-instance v0, Lcom/chartboost/sdk/impl/ay$a;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ay$a;-><init>(Lcom/chartboost/sdk/impl/ay;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Lcom/chartboost/sdk/impl/ay$a;

    return-void
.end method

.method public static a()Lcom/chartboost/sdk/impl/ay;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/impl/ay;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/ay;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/ay;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/impl/ay;

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/ay;->c:Lcom/chartboost/sdk/impl/ay;

    return-object v0
.end method

.method public static d()Ljava/lang/Integer;
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :catch_0
    const-string v0, "CBReachability"

    const-string v1, "Chartboost SDK requires \'android.permission.ACCESS_NETWORK_STATE\' permission set in your AndroidManifest.xml"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 3

    const-string v0, "CBReachability"

    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/ay;->a(Z)V

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    if-ne v2, v1, :cond_0

    sget-object p1, Lcom/chartboost/sdk/impl/ay$b;->c:Lcom/chartboost/sdk/impl/ay$b;

    sput-object p1, Lcom/chartboost/sdk/impl/ay;->d:Lcom/chartboost/sdk/impl/ay$b;

    const-string p1, "NETWORK TYPE: TYPE_WIFI"

    :goto_0
    invoke-static {v0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getType()I

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/chartboost/sdk/impl/ay$b;->d:Lcom/chartboost/sdk/impl/ay$b;

    sput-object p1, Lcom/chartboost/sdk/impl/ay;->d:Lcom/chartboost/sdk/impl/ay$b;

    const-string p1, "NETWORK TYPE: TYPE_MOBILE"

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ay;->a(Z)V

    sget-object p1, Lcom/chartboost/sdk/impl/ay$b;->b:Lcom/chartboost/sdk/impl/ay$b;

    sput-object p1, Lcom/chartboost/sdk/impl/ay;->d:Lcom/chartboost/sdk/impl/ay$b;

    const-string p1, "NETWORK TYPE: NO Network"
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object p1, Lcom/chartboost/sdk/impl/ay$b;->a:Lcom/chartboost/sdk/impl/ay$b;

    sput-object p1, Lcom/chartboost/sdk/impl/ay;->d:Lcom/chartboost/sdk/impl/ay$b;

    const-string p1, "Chartboost SDK requires \'android.permission.ACCESS_NETWORK_STATE\' permission set in your AndroidManifest.xml"

    invoke-static {v0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ay;->a:Z

    return-void
.end method

.method public b()I
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ay;->d:Lcom/chartboost/sdk/impl/ay$b;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay$b;->a()I

    move-result v0

    return v0
.end method

.method public b(Landroid/content/Context;)Landroid/content/Intent;
    .locals 3

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->b:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ay;->b(Z)V

    const-string v0, "CBReachability"

    const-string v1, "Network broadcast successfully registered"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Lcom/chartboost/sdk/impl/ay$a;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ay;->b:Z

    return-void
.end method

.method public c(Landroid/content/Context;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ay;->e:Lcom/chartboost/sdk/impl/ay$a;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ay;->b(Z)V

    const-string p1, "CBReachability"

    const-string v0, "Network broadcast successfully unregistered"

    invoke-static {p1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->a:Z

    return v0
.end method

.method public notifyObservers()V
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ay;->a:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ay;->setChanged()V

    invoke-super {p0, p0}, Ljava/util/Observable;->notifyObservers(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
