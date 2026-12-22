.class final Lcom/milkmangames/extensions/android/coremobile/aj;
.super Ljava/lang/Object;


# instance fields
.field public a:Lcom/milkmangames/extensions/android/coremobile/c;

.field public final b:Ljava/lang/String;

.field public c:I

.field public final d:[Ljava/lang/String;

.field final synthetic e:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method public constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/c;[Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->e:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    iput-object p5, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->b:Ljava/lang/String;

    iput p4, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->c:I

    iput-object p3, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->d:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->d:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_0

    aget-object v3, v3, v2

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "items"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "selectedIndex"

    iget v2, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->c:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "requestID"

    iget-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->e:Lcom/milkmangames/extensions/android/coremobile/c;

    if-eqz p1, :cond_1

    const-string p1, "PICKER_CANCELED"

    goto :goto_2

    :cond_1
    const-string p1, "PICKER_SELECTED"

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, p1, v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/aj;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/milkmangames/extensions/android/coremobile/c;->b:Landroid/app/AlertDialog;

    return-void
.end method
