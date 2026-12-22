.class public Lcom/chartboost/plugin/air/JSONTools;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/plugin/air/JSONTools$JsonKV;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs JSON([Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    :try_start_0
    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/chartboost/plugin/air/JSONTools$JsonKV;->access$000(Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Ljava/lang/String;

    move-result-object v2

    aget-object v3, p0, v1

    invoke-static {v3}, Lcom/chartboost/plugin/air/JSONTools$JsonKV;->access$100(Lcom/chartboost/plugin/air/JSONTools$JsonKV;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static KV(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/plugin/air/JSONTools$JsonKV;
    .locals 1

    new-instance v0, Lcom/chartboost/plugin/air/JSONTools$JsonKV;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/plugin/air/JSONTools$JsonKV;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method
