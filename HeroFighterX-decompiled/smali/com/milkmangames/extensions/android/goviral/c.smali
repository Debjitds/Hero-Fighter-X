.class final Lcom/milkmangames/extensions/android/goviral/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/Request$Callback;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/milkmangames/extensions/android/goviral/b;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/goviral/b;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/goviral/c;->b:Lcom/milkmangames/extensions/android/goviral/b;

    iput-object p2, p0, Lcom/milkmangames/extensions/android/goviral/c;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Lcom/facebook/Response;)V
    .locals 10

    invoke-virtual {p1}, Lcom/facebook/Response;->getError()Lcom/facebook/FacebookRequestError;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/milkmangames/extensions/android/goviral/c;->b:Lcom/milkmangames/extensions/android/goviral/b;

    iget-object v5, p0, Lcom/milkmangames/extensions/android/goviral/c;->a:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->shouldNotifyUser()Z

    move-result v6

    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->getCategory()Lcom/facebook/FacebookRequestError$Category;

    move-result-object p1

    invoke-static {p1}, Lcom/milkmangames/extensions/android/goviral/b;->a(Lcom/facebook/FacebookRequestError$Category;)I

    move-result v7

    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->shouldNotifyUser()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Lcom/facebook/FacebookRequestError;->getErrorUserMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    move-object v8, p1

    const-string v4, "me/staging_resources"

    const-string v9, ""

    const/4 v2, 0x2

    const-string v3, "Could not get write permissions"

    invoke-virtual/range {v1 .. v9}, Lcom/milkmangames/extensions/android/goviral/b;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/facebook/Response;->getGraphObject()Lcom/facebook/model/GraphObject;

    move-result-object v0

    invoke-virtual {p1}, Lcom/facebook/Response;->getGraphObjectList()Lcom/facebook/model/GraphObjectList;

    move-result-object v1

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/facebook/model/GraphObject;->getInnerJSONObject()Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    invoke-interface {v1}, Lcom/facebook/model/GraphObjectList;->getInnerJSONArray()Lorg/json/JSONArray;

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/milkmangames/extensions/android/goviral/c;->b:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-virtual {p1}, Lcom/facebook/Response;->getRawResponse()Ljava/lang/String;

    move-result-object p1

    const-string v1, "me/staging_resources"

    iget-object v2, p0, Lcom/milkmangames/extensions/android/goviral/c;->a:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Lcom/milkmangames/extensions/android/goviral/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
