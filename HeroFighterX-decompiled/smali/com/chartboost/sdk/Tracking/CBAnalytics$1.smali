.class final Lcom/chartboost/sdk/Tracking/CBAnalytics$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/az$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/Tracking/CBAnalytics;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Lcom/chartboost/sdk/Tracking/CBAnalytics$CBIAPType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/chartboost/sdk/Tracking/CBAnalytics$CBIAPType;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/chartboost/sdk/Tracking/CBAnalytics$CBIAPType;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Tracking/CBAnalytics$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/chartboost/sdk/Tracking/CBAnalytics$1;->b:Lcom/chartboost/sdk/Tracking/CBAnalytics$CBIAPType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;)V
    .locals 0

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Model/CBError;)V
    .locals 1

    iget-object p3, p0, Lcom/chartboost/sdk/Tracking/CBAnalytics$1;->a:Ljava/lang/String;

    const-string v0, "iap"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    if-eqz p1, :cond_0

    const-string p3, "status"

    invoke-virtual {p1, p3}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result p1

    const/16 p3, 0x190

    if-ne p1, p3, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/Tracking/CBAnalytics$1;->b:Lcom/chartboost/sdk/Tracking/CBAnalytics$CBIAPType;

    sget-object p3, Lcom/chartboost/sdk/Tracking/CBAnalytics$CBIAPType;->GOOGLE_PLAY:Lcom/chartboost/sdk/Tracking/CBAnalytics$CBIAPType;

    if-ne p1, p3, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/chartboost/sdk/Tracking/CBAnalytics$1;->a:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " 400 response from server!!"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "CBPostInstallTracker"

    invoke-static {p3, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chartboost/sdk/impl/ba;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/ba;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ba;->j()Lcom/chartboost/sdk/Libraries/h;

    move-result-object p3

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ba;->i()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    if-eqz p3, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {p3, v0}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/io/File;)V

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
