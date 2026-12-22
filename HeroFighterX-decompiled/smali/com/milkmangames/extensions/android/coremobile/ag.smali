.class abstract Lcom/milkmangames/extensions/android/coremobile/ag;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/adobe/fre/FREFunction;


# instance fields
.field protected b:Lcom/milkmangames/extensions/android/coremobile/c;

.field final synthetic c:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method public constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ag;->c:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ag;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    return-void
.end method


# virtual methods
.method protected abstract a([Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
.end method

.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 1

    :try_start_0
    invoke-virtual {p0, p2}, Lcom/milkmangames/extensions/android/coremobile/ag;->a([Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    sget-object p2, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v0, "Call failed"

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p2, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method
