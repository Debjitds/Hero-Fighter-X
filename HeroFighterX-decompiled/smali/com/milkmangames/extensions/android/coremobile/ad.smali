.class final Lcom/milkmangames/extensions/android/coremobile/ad;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Z

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->g:Lcom/milkmangames/extensions/android/coremobile/c;

    iput-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->d:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->e:Z

    iput-object p7, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 5

    sget-object p1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v0, "On Cancel"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->b:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->b:Ljava/lang/String;

    move-object v2, v1

    :goto_0
    :try_start_0
    const-string v3, "title"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->c:Ljava/lang/String;

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "message"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->d:Ljava/lang/String;

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "selected"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "cancelLabel"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "otherLabel"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "input"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "isSecret"

    iget-boolean v2, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->e:Z

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "user"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "pass"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "requestID"

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->f:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "JSON Process exception."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/ad;->g:Lcom/milkmangames/extensions/android/coremobile/c;

    const-string v1, "ALERT_DISMISSED"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
