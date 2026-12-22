.class public final Lcom/google/android/gms/internal/ce;
.super Lcom/google/android/gms/internal/cd$a;


# static fields
.field private static final hC:Ljava/lang/Object;

.field private static hD:Lcom/google/android/gms/internal/ce;


# instance fields
.field private final hE:Lcom/google/android/gms/internal/aq;

.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ce;->hC:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/aq;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/cd$a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ce;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/internal/ce;->hE:Lcom/google/android/gms/internal/aq;

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/google/android/gms/internal/aq;Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/cb;
    .locals 4

    const-string v0, "Starting ad request from service."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/google/android/gms/internal/aq;->init()V

    new-instance v0, Lcom/google/android/gms/internal/ci;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/ci;-><init>(Landroid/content/Context;)V

    iget v1, v0, Lcom/google/android/gms/internal/ci;->ik:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const-string p0, "Device is offline."

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    new-instance p0, Lcom/google/android/gms/internal/cb;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    return-object p0

    :cond_0
    new-instance v1, Lcom/google/android/gms/internal/cg;

    iget-object v2, p2, Lcom/google/android/gms/internal/bz;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/cg;-><init>(Ljava/lang/String;)V

    iget-object v2, p2, Lcom/google/android/gms/internal/bz;->hr:Lcom/google/android/gms/internal/v;

    iget-object v2, v2, Lcom/google/android/gms/internal/v;->extras:Landroid/os/Bundle;

    if-eqz v2, :cond_1

    iget-object v2, p2, Lcom/google/android/gms/internal/bz;->hr:Lcom/google/android/gms/internal/v;

    iget-object v2, v2, Lcom/google/android/gms/internal/v;->extras:Landroid/os/Bundle;

    const-string v3, "_ad"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-static {p0, p2, v2}, Lcom/google/android/gms/internal/cf;->a(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Ljava/lang/String;)Lcom/google/android/gms/internal/cb;

    move-result-object p0

    return-object p0

    :cond_1
    const-wide/16 v2, 0xfa

    invoke-interface {p1, v2, v3}, Lcom/google/android/gms/internal/aq;->a(J)Landroid/location/Location;

    move-result-object p1

    invoke-static {p2, v0, p1}, Lcom/google/android/gms/internal/cf;->a(Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/ci;Landroid/location/Location;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    new-instance p0, Lcom/google/android/gms/internal/cb;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    return-object p0

    :cond_2
    sget-object v0, Lcom/google/android/gms/internal/cs;->iI:Landroid/os/Handler;

    new-instance v2, Lcom/google/android/gms/internal/ce$1;

    invoke-direct {v2, p0, p2, v1, p1}, Lcom/google/android/gms/internal/ce$1;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/cg;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cg;->ap()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance p0, Lcom/google/android/gms/internal/cb;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cg;->getErrorCode()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    return-object p0

    :cond_3
    iget-object p2, p2, Lcom/google/android/gms/internal/bz;->ej:Lcom/google/android/gms/internal/cu;

    iget-object p2, p2, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    invoke-static {p0, p2, p1}, Lcom/google/android/gms/internal/ce;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/cb;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/cb;
    .locals 8

    :try_start_0
    new-instance v0, Lcom/google/android/gms/internal/ch;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ch;-><init>()V

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0, p1, p2, v3}, Lcom/google/android/gms/internal/co;->a(Landroid/content/Context;Ljava/lang/String;ZLjava/net/HttpURLConnection;)V

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v5

    const/16 v6, 0xc8

    const/16 v7, 0x12c

    if-lt v4, v6, :cond_0

    if-ge v4, v7, :cond_0

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {p1}, Lcom/google/android/gms/internal/co;->a(Ljava/lang/Readable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v5, p1, v4}, Lcom/google/android/gms/internal/ce;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;I)V

    invoke-virtual {v0, p0, v5, p1}, Lcom/google/android/gms/internal/ch;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ch;->aq()Lcom/google/android/gms/internal/cb;

    move-result-object p0

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x0

    invoke-static {v1, v5, v6, v4}, Lcom/google/android/gms/internal/ce;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;I)V

    if-lt v4, v7, :cond_3

    const/16 v1, 0x190

    if-ge v4, v1, :cond_3

    const-string v1, "Location"

    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string p0, "No location header to follow redirect."

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    new-instance p0, Lcom/google/android/gms/internal/cb;

    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    goto :goto_1

    :cond_1
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v1, 0x5

    if-le v2, v1, :cond_2

    const-string p0, "Too many redirects."

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    new-instance p0, Lcom/google/android/gms/internal/cb;

    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    goto :goto_1

    :cond_2
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ch;->d(Ljava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v1, v4

    goto :goto_0

    :cond_3
    :try_start_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Received error HTTP response code: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    new-instance p0, Lcom/google/android/gms/internal/cb;

    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/cb;-><init>(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    :try_start_4
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Error while connecting to ad server: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    new-instance p0, Lcom/google/android/gms/internal/cb;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/cb;-><init>(I)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;Lcom/google/android/gms/internal/aq;)Lcom/google/android/gms/internal/ce;
    .locals 2

    sget-object v0, Lcom/google/android/gms/internal/ce;->hC:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/google/android/gms/internal/ce;->hD:Lcom/google/android/gms/internal/ce;

    if-nez v1, :cond_0

    new-instance v1, Lcom/google/android/gms/internal/ce;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/internal/ce;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/aq;)V

    sput-object v1, Lcom/google/android/gms/internal/ce;->hD:Lcom/google/android/gms/internal/ce;

    :cond_0
    sget-object p0, Lcom/google/android/gms/internal/ce;->hD:Lcom/google/android/gms/internal/ce;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->n(I)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Http Response: {\n  URL:\n    "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n  Headers:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "    "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "      "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p0, "  Body:"

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    if-eqz p2, :cond_2

    const/4 p0, 0x0

    :goto_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const v0, 0x186a0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-ge p0, p1, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit16 v0, p0, 0x3e8

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p2, p0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    move p0, v0

    goto :goto_1

    :cond_2
    const-string p0, "    null"

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "  Response Code:\n    "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\n}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ct;->u(Ljava/lang/String;)V

    :cond_4
    return-void
.end method


# virtual methods
.method public b(Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/cb;
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ce;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/google/android/gms/internal/ce;->hE:Lcom/google/android/gms/internal/aq;

    invoke-static {v0, v1, p1}, Lcom/google/android/gms/internal/ce;->a(Landroid/content/Context;Lcom/google/android/gms/internal/aq;Lcom/google/android/gms/internal/bz;)Lcom/google/android/gms/internal/cb;

    move-result-object p1

    return-object p1
.end method
