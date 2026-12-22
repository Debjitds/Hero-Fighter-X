.class final Lcom/milkmangames/extensions/android/coremobile/ah;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/widget/EditText;

.field public final b:Landroid/widget/EditText;

.field public final c:I

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Z

.field final synthetic j:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method public constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->j:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    if-nez p9, :cond_0

    move-object p9, p1

    :cond_0
    iput-object p9, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->a:Landroid/widget/EditText;

    if-nez p10, :cond_1

    move-object p10, p1

    :cond_1
    iput-object p10, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->b:Landroid/widget/EditText;

    iput p2, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->c:I

    iput-object p3, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->d:Ljava/lang/String;

    iput-object p4, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->e:Ljava/lang/String;

    iput-object p5, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->g:Ljava/lang/String;

    iput-object p6, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->f:Ljava/lang/String;

    iput-object p7, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->h:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->i:Z

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 8

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget v1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->c:I

    const/4 v2, 0x1

    const-string v3, ""

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->a:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v2, v3

    :goto_0
    move-object v4, v2

    goto :goto_1

    :cond_0
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->a:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->b:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    move-object v2, v1

    move-object v1, v3

    goto :goto_1

    :cond_1
    move-object v1, v3

    move-object v2, v1

    goto :goto_0

    :goto_1
    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->e:Ljava/lang/String;

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->e:Ljava/lang/String;

    iget-object v3, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->d:Ljava/lang/String;

    move-object v5, v3

    goto :goto_3

    :cond_2
    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->d:Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->e:Ljava/lang/String;

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->e:Ljava/lang/String;

    iget-object v3, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->d:Ljava/lang/String;

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->e:Ljava/lang/String;

    :goto_2
    move-object v5, v3

    move-object v3, p1

    :goto_3
    :try_start_0
    const-string v6, "title"

    iget-object v7, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->g:Ljava/lang/String;

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "message"

    iget-object v7, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->f:Ljava/lang/String;

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "selected"

    invoke-virtual {v0, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "cancelLabel"

    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "otherLabel"

    invoke-virtual {v0, p1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "input"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "isSecret"

    iget-boolean v1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->i:Z

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p1, "user"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "pass"

    invoke-virtual {v0, p1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "requestID"

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->h:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    sget-object p1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "JSON Process exception."

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ah;->j:Lcom/milkmangames/extensions/android/coremobile/c;

    const-string v1, "ALERT_DISMISSED"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
