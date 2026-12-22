.class public final Lcom/milkmangames/extensions/android/coremobile/c;
.super Lcom/adobe/fre/FREContext;

# interfaces
.implements Landroid/hardware/SensorEventListener;


# static fields
.field public static a:Ljava/lang/String; = "[CoreMobileEx]"

.field private static c:Z = false

.field private static d:Z = false

.field private static e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/milkmangames/extensions/android/coremobile/ai;",
            ">;"
        }
    .end annotation
.end field

.field private static f:Landroid/app/Activity;

.field private static g:Lcom/milkmangames/extensions/android/coremobile/c;


# instance fields
.field b:Landroid/app/AlertDialog;

.field private h:Landroid/content/BroadcastReceiver;

.field private i:Z

.field private j:Z

.field private k:Landroid/hardware/Sensor;

.field private l:Landroid/hardware/Sensor;

.field private m:Landroid/hardware/Sensor;

.field private n:Landroid/hardware/SensorManager;

.field private o:[F

.field private p:[F

.field private q:[F

.field private r:[F

.field private s:[F

.field private t:[F

.field private u:[F

.field private v:[F

.field private w:F

.field private x:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->e:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/adobe/fre/FREContext;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->o:[F

    const/16 v1, 0x9

    new-array v2, v1, [F

    iput-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    new-array v2, v0, [F

    iput-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    const/4 v2, 0x4

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    new-array v2, v0, [F

    iput-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->s:[F

    new-array v2, v0, [F

    iput-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->t:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->u:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->v:[F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->x:Z

    sput-boolean v0, Lcom/milkmangames/extensions/android/coremobile/c;->d:Z

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "set fg"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sput-object p0, Lcom/milkmangames/extensions/android/coremobile/c;->g:Lcom/milkmangames/extensions/android/coremobile/c;

    return-void
.end method

.method static synthetic a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/a;

    invoke-direct {v1, p1}, Lcom/milkmangames/extensions/android/coremobile/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/a;->a(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    sget-object p1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "An error occurred locating local bitmap uri "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_3
    :goto_0
    :try_start_1
    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p1

    sget-object v1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "An error occurred parsing the url "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-object v0
.end method

.method private static a(Landroid/content/Intent;)Lorg/json/JSONObject;
    .locals 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "Failed parsing extras"

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    sget-object v5, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    :cond_0
    :try_start_1
    const-string p0, "extras"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    sget-object v1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-object v0
.end method

.method private a(I)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Lcom/milkmangames/extensions/android/CMLocalNotificationReceiver;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const/high16 v2, 0x8000000

    invoke-static {v1, p1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    invoke-virtual {v1, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Canceled "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 21

    const-string v1, "thenEverySeconds"

    const-string v2, "bigPictureUri"

    const-string v3, "soundUri"

    const-string v0, "cmexlnlist"

    const/4 v4, 0x0

    move-object/from16 v5, p0

    invoke-virtual {v5, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v6, "intlist"

    const-string v7, "[]"

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    :goto_1
    if-ge v4, v7, :cond_4

    const/4 v8, 0x0

    :try_start_1
    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    move-object v0, v8

    :goto_2
    if-eqz v0, :cond_3

    :try_start_2
    const-string v9, "code"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string v10, "timeSeconds"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    const-string v12, "title"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "message"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "extraData"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_0

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    goto :goto_3

    :cond_0
    move-object v15, v8

    :goto_3
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_1
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v16
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-wide/from16 v18, v16

    move-object/from16 v16, v6

    move/from16 v17, v7

    move v6, v9

    move-object/from16 v20, v15

    move-object v15, v8

    move-wide v7, v10

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object/from16 v14, v20

    move-wide/from16 v9, v18

    :try_start_3
    invoke-static/range {v5 .. v15}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Context;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_2
    move-object/from16 v16, v6

    move/from16 v17, v7

    move v6, v9

    move-object v9, v12

    move-object v12, v15

    move-object/from16 v18, v13

    move-object v13, v8

    move-wide v7, v10

    move-object/from16 v10, v18

    move-object v11, v14

    invoke-static/range {v5 .. v13}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :catch_2
    move-object/from16 v16, v6

    move/from16 v17, v7

    :catch_3
    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v5, "Could not parse a pending boot intent."

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_3
    move-object/from16 v16, v6

    move/from16 v17, v7

    :goto_4
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, p0

    move-object/from16 v6, v16

    move/from16 v7, v17

    goto/16 :goto_1

    :cond_4
    return-void
.end method

.method private static a(Landroid/content/Context;I)V
    .locals 10

    const-string v0, "cmexlnlist"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "lnlist"

    const-string v2, "[]"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    :goto_1
    const/4 v7, -0x1

    if-ge v6, v5, :cond_1

    :try_start_1
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v8
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v8

    invoke-virtual {v8}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v8, -0x1

    :goto_2
    if-eq v8, p1, :cond_0

    if-eq v8, v7, :cond_0

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    const-string v4, "intlist"

    invoke-interface {p0, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :try_start_2
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v2

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    :goto_4
    if-ge v1, v6, :cond_4

    :try_start_3
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_4

    if-eqz v8, :cond_2

    :try_start_4
    const-string v9, "code"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_7

    :catch_3
    move-exception v9

    goto :goto_6

    :cond_2
    :goto_5
    const/4 v9, -0x1

    goto :goto_7

    :catch_4
    move-exception v9

    const/4 v8, 0x0

    :goto_6
    invoke-virtual {v9}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_5

    :goto_7
    if-eq p1, v7, :cond_3

    if-eq v9, p1, :cond_3

    if-eq v9, v7, :cond_3

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_4
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static a(Landroid/content/Context;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    new-instance v9, Landroid/content/Intent;

    const-class v10, Lcom/milkmangames/extensions/android/CMLocalNotificationReceiver;

    invoke-direct {v9, v0, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v10, "message"

    invoke-virtual {v9, v10, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v11, "title"

    invoke-virtual {v9, v11, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v12, "extraData"

    invoke-virtual {v9, v12, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v13, "requestCode"

    invoke-virtual {v9, v13, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v13, "thenEverySeconds"

    invoke-virtual {v9, v13, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v14, "soundUri"

    move-object/from16 v15, p9

    invoke-virtual {v9, v14, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v14, "bigPictureUri"

    move-object/from16 v15, p10

    invoke-virtual {v9, v14, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v14, 0x8000000

    invoke-static {v0, v1, v9, v14}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v21

    const-string v9, "alarm"

    invoke-virtual {v0, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    move-object v15, v9

    check-cast v15, Landroid/app/AlarmManager;

    const-wide/16 v16, 0x3e8

    move-wide/from16 v19, v16

    mul-long v17, v2, v19

    mul-long v19, v19, v4

    const/16 v16, 0x0

    invoke-virtual/range {v15 .. v21}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V

    const-string v9, "cmexlnlist"

    const/4 v14, 0x0

    invoke-virtual {v0, v9, v14}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v14, "intlist"

    const-string v0, "[]"

    invoke-interface {v9, v14, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 p0, v14

    const-string v14, "lnlist"

    invoke-interface {v9, v14, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 p9, v9

    :try_start_0
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v15}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v15, v0

    :goto_1
    move-object/from16 p10, v14

    goto :goto_2

    :catch_1
    move-exception v0

    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1

    :goto_2
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    :try_start_2
    invoke-virtual {v14, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v14, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v14, v12, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "code"

    invoke-virtual {v14, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "timeSeconds"

    invoke-virtual {v14, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v14, v13, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    sget-object v2, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v3, "Failed setting intent mem."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    invoke-virtual {v15, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v9, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    invoke-interface/range {p9 .. p9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v9}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p10

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {v15}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static a(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    new-instance v9, Landroid/content/Intent;

    const-class v10, Lcom/milkmangames/extensions/android/CMLocalNotificationReceiver;

    invoke-direct {v9, v0, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v10, "message"

    invoke-virtual {v9, v10, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v11, "title"

    invoke-virtual {v9, v11, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v12, "extraData"

    invoke-virtual {v9, v12, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v13, "requestCode"

    invoke-virtual {v9, v13, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v13, "soundUri"

    invoke-virtual {v9, v13, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v14, "bigPictureUri"

    invoke-virtual {v9, v14, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v15, 0x8000000

    invoke-static {v0, v1, v9, v15}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    const-string v15, "alarm"

    invoke-virtual {v0, v15}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/app/AlarmManager;

    const-wide/16 v16, 0x3e8

    mul-long v7, v2, v16

    move-object/from16 v16, v14

    const/4 v14, 0x0

    invoke-virtual {v15, v14, v7, v8, v9}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    const-string v7, "cmexlnlist"

    invoke-virtual {v0, v7, v14}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v8, "intlist"

    const-string v0, "[]"

    invoke-interface {v7, v8, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v14, "lnlist"

    invoke-interface {v7, v14, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v9}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v9, v0

    :goto_1
    move-object/from16 p0, v7

    goto :goto_2

    :catch_1
    move-exception v0

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1

    :goto_2
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    :try_start_2
    invoke-virtual {v7, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v7, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v7, v12, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "code"

    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "timeSeconds"

    invoke-virtual {v7, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-object/from16 v2, p7

    invoke-virtual {v7, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v2, p8

    move-object/from16 v3, v16

    invoke-virtual {v7, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    sget-object v2, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v3, "Failed setting intent mem."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    invoke-virtual {v9, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {v15, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    invoke-interface/range {p0 .. p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v15}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v14, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {v9}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v8, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "onm."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Intent;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "requestCode"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "thenEverySeconds"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0, v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Context;I)V

    :cond_1
    sget-boolean v0, Lcom/milkmangames/extensions/android/coremobile/c;->d:Z

    if-eqz v0, :cond_3

    sget-object p0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string p1, "fg"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Lcom/milkmangames/extensions/android/coremobile/c;->g:Lcom/milkmangames/extensions/android/coremobile/c;

    if-eqz p0, :cond_2

    const-string p1, "LOCAL_NOTIFICATION_RECEIVED"

    invoke-direct {p0, p1, v3}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-object p0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string p1, "exit"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3
    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "bg"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/app/NotificationManager;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "message"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    sget-object v1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v5, "Message parse failed."

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "soundUri"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    const-string v5, ""

    const/4 v6, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    move-object v0, v6

    :cond_5
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v7, "bigPictureUri"

    invoke-virtual {v1, v7}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    :cond_6
    move-object v7, p1

    goto :goto_3

    :cond_7
    :goto_2
    move-object v7, v6

    :goto_3
    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/d;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v6, v0

    invoke-direct/range {v1 .. v8}, Lcom/milkmangames/extensions/android/coremobile/d;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/NotificationManager;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Void;

    invoke-virtual {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/d;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    sget-object p0, Lcom/milkmangames/extensions/android/coremobile/c;->e:Ljava/util/ArrayList;

    new-instance p1, Lcom/milkmangames/extensions/android/coremobile/ai;

    const-string v0, "LOCAL_NOTIFICATION_SELECTED"

    invoke-direct {p1, v0, v3}, Lcom/milkmangames/extensions/android/coremobile/ai;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;D)V
    .locals 4

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p0

    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Vibrator;

    if-nez p0, :cond_0

    sget-object p0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string p1, "No Vibrator available."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "v="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double p1, p1, v2

    double-to-long p1, p1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2}, Landroid/os/Vibrator;->vibrate(J)V

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;I)V
    .locals 1

    const v0, 0x1da8c4

    add-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(I)V

    sget-object p0, Lcom/milkmangames/extensions/android/coremobile/c;->f:Landroid/app/Activity;

    invoke-static {p0, p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p0

    const v0, 0x1da8c4

    add-int/2addr p1, v0

    invoke-static/range {p0 .. p10}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Context;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p0

    const v0, 0x1da8c4

    add-int/2addr p1, v0

    invoke-static/range {p0 .. p8}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Context;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
    .locals 13

    move/from16 v2, p7

    move/from16 v0, p9

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v5, :cond_0

    const-string v6, "layout.inputalert"

    :goto_0
    invoke-virtual {p0, v6}, Lcom/milkmangames/extensions/android/coremobile/c;->getResourceId(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v1, v6, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_0
    if-ne v2, v3, :cond_1

    const-string v6, "layout.credalert"

    goto :goto_0

    :cond_1
    move-object v1, v4

    :goto_1
    new-instance v11, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v6

    const/4 v7, 0x4

    invoke-direct {v11, v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    if-eqz v1, :cond_8

    invoke-virtual {v11, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v6, "id.userInput"

    invoke-virtual {p0, v6}, Lcom/milkmangames/extensions/android/coremobile/c;->getResourceId(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    const/4 v7, 0x6

    if-ne v2, v5, :cond_3

    invoke-static/range {p3 .. p3}, Lcom/milkmangames/extensions/android/coremobile/c;->d(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    move-object/from16 v1, p3

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_2
    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setImeOptions(I)V

    move-object v1, v4

    move-object v4, v6

    goto :goto_2

    :cond_3
    if-ne v2, v3, :cond_4

    const-string v4, "id.passInput"

    invoke-virtual {p0, v4}, Lcom/milkmangames/extensions/android/coremobile/c;->getResourceId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const-string v4, "Login"

    invoke-virtual {v6, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v4, "Password"

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v4, 0x5

    invoke-virtual {v6, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setImeOptions(I)V

    move-object v4, v1

    goto :goto_2

    :cond_4
    move-object v1, v4

    :goto_2
    if-nez v0, :cond_5

    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setInputType(I)V

    :cond_5
    if-ne v0, v5, :cond_6

    const/16 v5, 0x21

    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setInputType(I)V

    :cond_6
    if-ne v0, v3, :cond_7

    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setInputType(I)V

    :cond_7
    move-object v10, v1

    move-object v12, v4

    move-object v9, v6

    goto :goto_3

    :cond_8
    move-object v9, v4

    move-object v10, v9

    move-object v12, v10

    :goto_3
    invoke-virtual {v11, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v11, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/milkmangames/extensions/android/coremobile/ah;

    move-object v1, p0

    move-object v5, p1

    move-object v6, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move/from16 v8, p6

    move-object/from16 v7, p8

    invoke-direct/range {v0 .. v10}, Lcom/milkmangames/extensions/android/coremobile/ah;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/EditText;Landroid/widget/EditText;)V

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/ad;

    move-object v2, p0

    move-object/from16 v4, p4

    move-object/from16 v3, p5

    move/from16 v7, p6

    move-object/from16 v8, p8

    invoke-direct/range {v1 .. v8}, Lcom/milkmangames/extensions/android/coremobile/ad;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    move-object p1, v1

    new-instance p2, Lcom/milkmangames/extensions/android/coremobile/ae;

    invoke-direct {p2, p0, v0}, Lcom/milkmangames/extensions/android/coremobile/ae;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/ah;)V

    invoke-virtual {v11, p1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-object/from16 v3, p4

    invoke-virtual {v11, v3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-static/range {p5 .. p5}, Lcom/milkmangames/extensions/android/coremobile/c;->d(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_9

    move-object/from16 v3, p5

    invoke-virtual {v11, v3, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_9
    invoke-virtual {v11}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    if-eqz v9, :cond_a

    new-instance p2, Lcom/milkmangames/extensions/android/coremobile/af;

    invoke-direct {p2, p0, p1}, Lcom/milkmangames/extensions/android/coremobile/af;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Landroid/app/AlertDialog;)V

    invoke-virtual {v9, p2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    :cond_a
    new-instance p2, Lcom/milkmangames/extensions/android/coremobile/e;

    invoke-direct {p2, p0}, Lcom/milkmangames/extensions/android/coremobile/e;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    if-eqz v12, :cond_b

    new-instance p2, Lcom/milkmangames/extensions/android/coremobile/f;

    invoke-direct {p2, p0, v0, p1}, Lcom/milkmangames/extensions/android/coremobile/f;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/ah;Landroid/app/AlertDialog;)V

    invoke-virtual {v12, p2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    :cond_b
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;[Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v3, Lcom/milkmangames/extensions/android/coremobile/aj;

    move-object v5, p0

    move-object v4, p0

    move-object v6, p1

    move v7, p2

    move-object v8, p5

    invoke-direct/range {v3 .. v8}, Lcom/milkmangames/extensions/android/coremobile/aj;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/c;[Ljava/lang/String;ILjava/lang/String;)V

    new-instance p0, Lcom/milkmangames/extensions/android/coremobile/y;

    invoke-direct {p0, v4, v3}, Lcom/milkmangames/extensions/android/coremobile/y;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/aj;)V

    new-instance p1, Lcom/milkmangames/extensions/android/coremobile/aa;

    invoke-direct {p1, v4, v3}, Lcom/milkmangames/extensions/android/coremobile/aa;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/aj;)V

    new-instance p2, Lcom/milkmangames/extensions/android/coremobile/ab;

    invoke-direct {p2, v4, v3}, Lcom/milkmangames/extensions/android/coremobile/ab;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/aj;)V

    new-instance p5, Lcom/milkmangames/extensions/android/coremobile/ac;

    invoke-direct {p5, v4, v3}, Lcom/milkmangames/extensions/android/coremobile/ac;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/aj;)V

    invoke-virtual {v0, v6, v7, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p3, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p4, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p5}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    iput-object p0, v4, Lcom/milkmangames/extensions/android/coremobile/c;->b:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "event:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2}, Lcom/milkmangames/extensions/android/coremobile/c;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;)Z
    .locals 0

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->e()Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000

    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/coremobile/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->i:Z

    return p1
.end method

.method static synthetic a(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->d(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/milkmangames/extensions/android/coremobile/c;->d:Z

    return p0
.end method

.method private static a([F[F)[F
    .locals 27

    const/4 v0, 0x0

    aget v1, p0, v0

    aget v2, p1, v0

    mul-float v3, v1, v2

    const/4 v4, 0x1

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p1, v6

    mul-float v8, v5, v7

    add-float/2addr v3, v8

    const/4 v8, 0x2

    aget v9, p0, v8

    const/4 v10, 0x6

    aget v11, p1, v10

    mul-float v12, v9, v11

    add-float/2addr v3, v12

    aget v12, p1, v4

    mul-float v13, v1, v12

    const/4 v14, 0x4

    aget v15, p1, v14

    mul-float v16, v5, v15

    add-float v13, v13, v16

    const/16 v16, 0x7

    aget v17, p1, v16

    mul-float v18, v9, v17

    add-float v13, v13, v18

    aget v18, p1, v8

    mul-float v1, v1, v18

    const/16 v19, 0x5

    aget v20, p1, v19

    mul-float v5, v5, v20

    add-float/2addr v1, v5

    const/16 v5, 0x8

    aget v21, p1, v5

    mul-float v9, v9, v21

    add-float/2addr v1, v9

    aget v9, p0, v6

    mul-float v22, v9, v2

    aget v23, p0, v14

    mul-float v24, v23, v7

    add-float v22, v22, v24

    aget v24, p0, v19

    mul-float v25, v24, v11

    add-float v22, v22, v25

    mul-float v25, v9, v12

    mul-float v26, v23, v15

    add-float v25, v25, v26

    mul-float v26, v24, v17

    add-float v25, v25, v26

    mul-float v9, v9, v18

    mul-float v23, v23, v20

    add-float v9, v9, v23

    mul-float v24, v24, v21

    add-float v9, v9, v24

    aget v23, p0, v10

    mul-float v2, v2, v23

    aget v24, p0, v16

    mul-float v7, v7, v24

    add-float/2addr v2, v7

    aget v7, p0, v5

    mul-float v11, v11, v7

    add-float/2addr v2, v11

    mul-float v12, v12, v23

    mul-float v15, v15, v24

    add-float/2addr v12, v15

    mul-float v17, v17, v7

    add-float v12, v12, v17

    mul-float v23, v23, v18

    mul-float v24, v24, v20

    add-float v23, v23, v24

    mul-float v7, v7, v21

    add-float v23, v23, v7

    const/16 v7, 0x9

    new-array v7, v7, [F

    aput v3, v7, v0

    aput v13, v7, v4

    aput v1, v7, v8

    aput v22, v7, v6

    aput v25, v7, v14

    aput v9, v7, v19

    aput v2, v7, v10

    aput v12, v7, v16

    aput v23, v7, v5

    return-object v7
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;
    .locals 6

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v1, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.milkmangames.resource.R$drawable"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object v3, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v4, "No embedded icon res."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v3, v2

    :goto_0
    if-eqz v3, :cond_0

    :try_start_1
    const-string v1, "ic_stat_notification"

    invoke-virtual {v3, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    iget v3, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    sget-object v4, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v5, "Notify status icon resource not valid."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    move v1, v3

    :cond_0
    :goto_1
    new-instance v3, Lc/m/x/a/cm/e;

    invoke-direct {v3, p0}, Lc/m/x/a/cm/e;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Lc/m/x/a/cm/e;->a(I)Lc/m/x/a/cm/e;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-static {v4, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Lc/m/x/a/cm/e;->a(Landroid/graphics/Bitmap;)Lc/m/x/a/cm/e;

    move-result-object v0

    invoke-virtual {v0}, Lc/m/x/a/cm/e;->c()Lc/m/x/a/cm/e;

    move-result-object v0

    invoke-virtual {v0, p3}, Lc/m/x/a/cm/e;->a(Ljava/lang/CharSequence;)Lc/m/x/a/cm/e;

    move-result-object p3

    invoke-virtual {p3, p2}, Lc/m/x/a/cm/e;->c(Ljava/lang/CharSequence;)Lc/m/x/a/cm/e;

    move-result-object p3

    invoke-virtual {p3, p2}, Lc/m/x/a/cm/e;->b(Ljava/lang/CharSequence;)Lc/m/x/a/cm/e;

    move-result-object p3

    new-instance v0, Lc/m/x/a/cm/d;

    invoke-direct {v0}, Lc/m/x/a/cm/d;-><init>()V

    invoke-virtual {v0, p2}, Lc/m/x/a/cm/d;->b(Ljava/lang/CharSequence;)Lc/m/x/a/cm/d;

    move-result-object v0

    invoke-virtual {v0, p2}, Lc/m/x/a/cm/d;->a(Ljava/lang/CharSequence;)Lc/m/x/a/cm/d;

    move-result-object v0

    invoke-virtual {p3, v0}, Lc/m/x/a/cm/e;->a(Lc/m/x/a/cm/l;)Lc/m/x/a/cm/e;

    invoke-static {p5, p0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_1

    new-instance p5, Lc/m/x/a/cm/c;

    invoke-direct {p5}, Lc/m/x/a/cm/c;-><init>()V

    invoke-virtual {p5, p3}, Lc/m/x/a/cm/c;->a(Landroid/graphics/Bitmap;)Lc/m/x/a/cm/c;

    move-result-object p3

    invoke-virtual {p3, p2}, Lc/m/x/a/cm/c;->a(Ljava/lang/CharSequence;)Lc/m/x/a/cm/c;

    move-result-object p2

    invoke-virtual {v3, p2}, Lc/m/x/a/cm/e;->a(Lc/m/x/a/cm/l;)Lc/m/x/a/cm/e;

    :cond_1
    if-eqz p4, :cond_2

    const-string p2, ""

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    new-instance p2, Lcom/milkmangames/extensions/android/coremobile/a;

    invoke-direct {p2, p0}, Lcom/milkmangames/extensions/android/coremobile/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p4}, Lcom/milkmangames/extensions/android/coremobile/a;->a(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 p3, 0x6

    :try_start_2
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object p2

    invoke-virtual {p2}, Landroid/media/Ringtone;->play()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    sget-object p2, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string p4, "invalid sound file"

    invoke-static {p2, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_2
    const/4 p3, 0x7

    :goto_2
    invoke-virtual {v3, p3}, Lc/m/x/a/cm/e;->b(I)Lc/m/x/a/cm/e;

    invoke-virtual {v3}, Lc/m/x/a/cm/e;->b()Lc/m/x/a/cm/e;

    invoke-virtual {v3}, Lc/m/x/a/cm/e;->a()Lc/m/x/a/cm/e;

    invoke-virtual {v3}, Lc/m/x/a/cm/e;->c()Lc/m/x/a/cm/e;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p4

    invoke-virtual {p4, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p2

    :try_start_3
    new-instance p4, Landroid/content/Intent;

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    invoke-direct {p4, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "cmLocal"

    invoke-virtual {p4, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    const/high16 p1, 0x24000000

    invoke-virtual {p4, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 p1, 0x0

    invoke-static {p0, p1, p4, p1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v3, p0}, Lc/m/x/a/cm/e;->a(Landroid/app/PendingIntent;)Lc/m/x/a/cm/e;

    invoke-virtual {v3}, Lc/m/x/a/cm/e;->d()Landroid/app/Notification;

    move-result-object v2

    iget p0, v2, Landroid/app/Notification;->flags:I

    or-int/lit8 p0, p0, 0x1e

    iput p0, v2, Landroid/app/Notification;->flags:I

    iget p0, v2, Landroid/app/Notification;->flags:I

    and-int/lit8 p0, p0, -0x5

    iput p0, v2, Landroid/app/Notification;->flags:I

    iget p0, v2, Landroid/app/Notification;->flags:I

    and-int/lit8 p0, p0, -0x3

    iput p0, v2, Landroid/app/Notification;->flags:I

    iget p0, v2, Landroid/app/Notification;->defaults:I

    or-int/2addr p0, p3

    iput p0, v2, Landroid/app/Notification;->defaults:I

    goto :goto_3

    :catch_3
    move-exception p0

    sget-object p1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string p2, "Failed to locate the air main intent."

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    return-object v2
.end method

.method private b()V
    .locals 3

    const-string v0, "Begin sensor registration..."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->k:Landroid/hardware/Sensor;

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->l:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->m:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    const-string v0, "Sensors registered."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/milkmangames/extensions/android/coremobile/c;Z)V
    .locals 1

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->e()Z

    move-result v0

    iput-boolean v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->i:Z

    if-eqz p1, :cond_0

    new-instance p1, Lcom/milkmangames/extensions/android/coremobile/n;

    invoke-direct {p1, p0}, Lcom/milkmangames/extensions/android/coremobile/n;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->h:Landroid/content/BroadcastReceiver;

    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object p0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p0, p1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void

    :cond_0
    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->h:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->h:Landroid/content/BroadcastReceiver;

    :cond_1
    return-void
.end method

.method static synthetic b(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Z)V
    .locals 0

    sput-boolean p0, Lcom/milkmangames/extensions/android/coremobile/c;->c:Z

    return-void
.end method

.method static synthetic b(Lcom/milkmangames/extensions/android/coremobile/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->i:Z

    return p0
.end method

.method private c()V
    .locals 2

    const-string v0, "Begin sensor unregistration..."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->k:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->l:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->m:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    const-string v0, "Sensors unregistered."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/milkmangames/extensions/android/coremobile/c;Z)V
    .locals 6

    const-string v0, "Init Gyro Sensors."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->f()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->j:Z

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    const/4 v2, 0x2

    const/4 v3, 0x0

    aput v3, v0, v2

    aput v3, v0, p1

    aput v3, v0, v1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    const/4 v4, 0x3

    aput v3, v0, v4

    aput v3, v0, v2

    aput v3, v0, p1

    aput v3, v0, v1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v0, v1

    aput v3, v0, p1

    aput v3, v0, v2

    aput v3, v0, v4

    const/4 p1, 0x4

    aput v5, v0, p1

    const/4 p1, 0x5

    aput v3, v0, p1

    const/4 p1, 0x6

    aput v3, v0, p1

    const/4 p1, 0x7

    aput v3, v0, p1

    const/16 p1, 0x8

    aput v5, v0, p1

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->b()V

    return-void

    :cond_0
    const-string p0, "Gyro could not initialize; sensors unavailable."

    invoke-static {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    return-void

    :cond_1
    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->j:Z

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->c()V

    goto :goto_0

    :cond_2
    const-string p1, "Gyro not unregistered - sensors unavailable."

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->l:Landroid/hardware/Sensor;

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->m:Landroid/hardware/Sensor;

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->k:Landroid/hardware/Sensor;

    return-void
.end method

.method private static c(Ljava/lang/String;)V
    .locals 3

    sget-boolean v0, Lcom/milkmangames/extensions/android/coremobile/c;->c:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[V]"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic c(Lcom/milkmangames/extensions/android/coremobile/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->j:Z

    return p0
.end method

.method private d()Ljava/lang/String;
    .locals 10

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->k:Landroid/hardware/Sensor;

    const-string v1, "{}"

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "roll"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    float-to-double v6, v4

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "pitch"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    const/4 v6, 0x1

    aget v4, v4, v6

    neg-float v4, v4

    float-to-double v7, v4

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "yaw"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    const/4 v7, 0x0

    aget v4, v4, v7

    neg-float v4, v4

    float-to-double v8, v4

    invoke-virtual {v2, v3, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "qw"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    aget v4, v4, v7

    float-to-double v7, v4

    invoke-virtual {v2, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "qx"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    aget v4, v4, v6

    float-to-double v6, v4

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "qy"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    aget v4, v4, v5

    float-to-double v4, v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "qz"

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    float-to-double v4, v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v3, "attitude"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v2, "Failed parsing attitude."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method static synthetic d(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->c()V

    return-void
.end method

.method private static d(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic e(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->b()V

    return-void
.end method

.method private e()Z
    .locals 2

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method static synthetic f(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 7

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "init cm"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sput-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->f:Landroid/app/Activity;

    new-instance v0, Lc/m/x/a/cm/n;

    invoke-direct {v0, p0}, Lc/m/x/a/cm/n;-><init>(Lcom/adobe/fre/FREContext;)V

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/g;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/g;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    invoke-virtual {v0, v1}, Lc/m/x/a/cm/n;->a(Lc/m/x/a/cm/q;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->j:Z

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    const/4 v2, 0x2

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v4, 0x1

    aput v3, v1, v4

    aput v3, v1, v0

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    const/4 v5, 0x3

    aput v3, v1, v5

    aput v3, v1, v2

    aput v3, v1, v4

    aput v3, v1, v0

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    const/high16 v6, 0x3f800000    # 1.0f

    aput v6, v1, v0

    aput v3, v1, v4

    aput v3, v1, v2

    aput v3, v1, v5

    const/4 v0, 0x4

    aput v6, v1, v0

    const/4 v0, 0x5

    aput v3, v1, v0

    const/4 v0, 0x6

    aput v3, v1, v0

    const/4 v0, 0x7

    aput v3, v1, v0

    const/16 v0, 0x8

    aput v6, v1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gyro orientation initialized: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "], quat: ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "], matrix: ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "dispatch queue."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->a()V

    return-void
.end method

.method private f()Z
    .locals 4

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    :cond_0
    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->k:Landroid/hardware/Sensor;

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->l:Landroid/hardware/Sensor;

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->n:Landroid/hardware/SensorManager;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->m:Landroid/hardware/Sensor;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "gyro="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->k:Landroid/hardware/Sensor;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",acc="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->l:Landroid/hardware/Sensor;

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",mag="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/c;->m:Landroid/hardware/Sensor;

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->k:Landroid/hardware/Sensor;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->l:Landroid/hardware/Sensor;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->m:Landroid/hardware/Sensor;

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    return v1

    :cond_5
    :goto_3
    return v3
.end method

.method static synthetic g(Lcom/milkmangames/extensions/android/coremobile/c;)I
    .locals 1

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p0

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x2

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic h(Lcom/milkmangames/extensions/android/coremobile/c;)Z
    .locals 2

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->f()Z

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Did init gyro successfully? "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    return p0
.end method

.method static synthetic i(Lcom/milkmangames/extensions/android/coremobile/c;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->d()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic j(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 8

    invoke-virtual {p0}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "cmexlnlist"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "lnlist"

    const-string v3, "[]"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :try_start_0
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v4

    :goto_1
    if-ge v2, v4, :cond_1

    const/4 v6, -0x1

    :try_start_1
    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v7

    invoke-virtual {v7}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v7, -0x1

    :goto_2
    if-eq v7, v6, :cond_0

    invoke-direct {p0, v7}, Lcom/milkmangames/extensions/android/coremobile/c;->a(I)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "intlist"

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static synthetic k(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iget-object p0, p0, Lcom/milkmangames/extensions/android/coremobile/c;->b:Landroid/app/AlertDialog;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected final a()V
    .locals 3

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/milkmangames/extensions/android/coremobile/ai;

    iget-object v2, v1, Lcom/milkmangames/extensions/android/coremobile/ai;->a:Ljava/lang/String;

    iget-object v1, v1, Lcom/milkmangames/extensions/android/coremobile/ai;->b:Ljava/lang/String;

    invoke-virtual {p0, v2, v1}, Lcom/milkmangames/extensions/android/coremobile/c;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final dispose()V
    .locals 0

    return-void
.end method

.method public final getFunctions()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/adobe/fre/FREFunction;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/h;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/h;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiInitCoreMobile"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/i;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/i;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiVibrate"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/j;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/j;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiIsNetworkReachable"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/k;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/k;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiSetReachabilityListenerEnabled"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/l;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/l;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiGetNetworkType"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/m;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/m;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiIsDeviceMotionAvailable"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/o;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/o;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiSetDeviceMotionEnabled"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/p;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/p;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiGetDeviceMotionData"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/q;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/q;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiShowModalDialog"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/r;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/r;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiScheduleLocalNotification"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/s;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/s;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiScheduleRepeatingLocalNotification"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/t;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/t;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiCancelLocalNotification"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/u;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/u;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiCancelAllLocalNotifications"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/v;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/v;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiSetVerboseLogEnabled"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/w;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/w;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiShowPicker"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/x;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/x;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiCancelPicker"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/milkmangames/extensions/android/coremobile/z;

    invoke-direct {v1, p0}, Lcom/milkmangames/extensions/android/coremobile/z;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    const-string v2, "ffiCanOpenUrl"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Sensor accuracy has changed for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v2}, Landroid/hardware/Sensor;->getType()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v4, :cond_6

    const/4 v6, 0x2

    if-eq v2, v6, :cond_5

    const/4 v7, 0x4

    if-eq v2, v7, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v2, "Sesnsor updated: gyroscope."

    invoke-static {v2}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    const-string v2, "Normalizing gyro data..."

    invoke-static {v2}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->u:[F

    if-nez v2, :cond_1

    const-string v1, "Normalization canceled: mag orientation not yet available."

    invoke-static {v1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-boolean v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->x:Z

    const/16 v8, 0x9

    if-eqz v2, :cond_2

    const-string v2, "Setting inital state for gyroscope rotation matrices."

    invoke-static {v2}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->u:[F

    aget v10, v2, v4

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    aget v11, v2, v4

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v11, v11

    aget v12, v2, v6

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    aget v13, v2, v6

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v13, v13

    aget v14, v2, v5

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    aget v2, v2, v5

    const/4 v15, 0x2

    const/16 v16, 0x4

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v2, v6

    neg-float v6, v10

    neg-float v7, v12

    const/16 v17, 0x1

    neg-float v4, v14

    const/16 v18, 0x0

    new-array v9, v8, [F

    const/high16 v19, 0x3f800000    # 1.0f

    aput v19, v9, v5

    aput v18, v9, v17

    aput v18, v9, v15

    aput v18, v9, v3

    aput v11, v9, v16

    const/16 v20, 0x5

    aput v10, v9, v20

    const/4 v10, 0x6

    aput v18, v9, v10

    const/16 v21, 0x7

    aput v6, v9, v21

    const/16 v6, 0x8

    aput v11, v9, v6

    new-array v11, v8, [F

    aput v13, v11, v5

    aput v18, v11, v17

    aput v12, v11, v15

    aput v18, v11, v3

    aput v19, v11, v16

    aput v18, v11, v20

    aput v7, v11, v10

    aput v18, v11, v21

    aput v13, v11, v6

    invoke-static {v9, v11}, Lcom/milkmangames/extensions/android/coremobile/c;->a([F[F)[F

    move-result-object v7

    new-array v9, v8, [F

    aput v2, v9, v5

    aput v14, v9, v17

    aput v18, v9, v15

    aput v4, v9, v3

    aput v2, v9, v16

    aput v18, v9, v20

    aput v18, v9, v10

    aput v18, v9, v21

    aput v19, v9, v6

    invoke-static {v9, v7}, Lcom/milkmangames/extensions/android/coremobile/c;->a([F[F)[F

    move-result-object v2

    new-array v4, v3, [F

    invoke-static {v2, v4}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    iget-object v4, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    invoke-static {v4, v2}, Lcom/milkmangames/extensions/android/coremobile/c;->a([F[F)[F

    move-result-object v2

    iput-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    iput-boolean v5, v0, Lcom/milkmangames/extensions/android/coremobile/c;->x:Z

    goto :goto_0

    :cond_2
    const/4 v15, 0x2

    const/16 v17, 0x1

    const/16 v18, 0x0

    :goto_0
    const/4 v2, 0x4

    new-array v2, v2, [F

    iget v4, v0, Lcom/milkmangames/extensions/android/coremobile/c;->w:F

    cmpl-float v4, v4, v18

    if-eqz v4, :cond_4

    iget-wide v6, v1, Landroid/hardware/SensorEvent;->timestamp:J

    long-to-float v4, v6

    iget v6, v0, Lcom/milkmangames/extensions/android/coremobile/c;->w:F

    iget-object v7, v1, Landroid/hardware/SensorEvent;->values:[F

    iget-object v9, v0, Lcom/milkmangames/extensions/android/coremobile/c;->o:[F

    invoke-static {v7, v5, v9, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-string v7, "Calculating gyro data to rotation vector..."

    invoke-static {v7}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v7, v0, Lcom/milkmangames/extensions/android/coremobile/c;->o:[F

    sub-float/2addr v4, v6

    const v6, 0x3089705f    # 1.0E-9f

    mul-float v4, v4, v6

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v4, v9

    new-array v9, v3, [F

    aget v10, v7, v5

    mul-float v10, v10, v10

    aget v11, v7, v17

    mul-float v11, v11, v11

    add-float/2addr v10, v11

    aget v11, v7, v15

    mul-float v11, v11, v11

    add-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    cmpl-float v6, v10, v6

    if-lez v6, :cond_3

    aget v6, v7, v5

    div-float/2addr v6, v10

    aput v6, v9, v5

    aget v6, v7, v17

    div-float/2addr v6, v10

    aput v6, v9, v17

    aget v6, v7, v15

    div-float/2addr v6, v10

    aput v6, v9, v15

    :cond_3
    mul-float v4, v4, v10

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v4, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    aget v7, v9, v5

    mul-float v7, v7, v4

    aput v7, v2, v5

    aget v7, v9, v17

    mul-float v7, v7, v4

    aput v7, v2, v17

    aget v7, v9, v15

    mul-float v4, v4, v7

    aput v4, v2, v15

    aput v6, v2, v3

    const-string v4, "The rotation data vector has been updated."

    invoke-static {v4}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    :cond_4
    iget-wide v6, v1, Landroid/hardware/SensorEvent;->timestamp:J

    long-to-float v1, v6

    iput v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->w:F

    new-array v1, v8, [F

    invoke-static {v1, v2}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    const-string v2, "Rotation vector converted to matrix."

    invoke-static {v2}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    invoke-static {v2, v1}, Lcom/milkmangames/extensions/android/coremobile/c;->a([F[F)[F

    move-result-object v1

    iput-object v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->q:[F

    invoke-static {v1, v2}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    const-string v1, "Checking for Samsung Quat bug..."

    invoke-static {v1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Checking gyroQuat["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "], gyromatrix["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    invoke-static {v1, v2}, Landroid/hardware/SensorManager;->getQuaternionFromVector([F[F)V

    const-string v1, "Updated quaternion reading."

    invoke-static {v1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    nop

    const-string v1, "Samsung matrix length exception, recalculating vector..."

    invoke-static {v1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    array-length v1, v1

    if-le v1, v3, :cond_7

    const-string v1, "Resetting to vector length 3..."

    invoke-static {v1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->p:[F

    aget v2, v1, v5

    aget v4, v1, v17

    aget v1, v1, v15

    new-array v3, v3, [F

    aput v2, v3, v5

    aput v4, v3, v17

    aput v1, v3, v15

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Calculate quat with new vector gyroQuat["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "], newVector[3]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->r:[F

    invoke-static {v1, v3}, Landroid/hardware/SensorManager;->getQuaternionFromVector([F[F)V

    goto :goto_1

    :cond_5
    const-string v2, "Sensor upadted: magnetic"

    invoke-static {v2}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v1, v1, Landroid/hardware/SensorEvent;->values:[F

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->s:[F

    invoke-static {v1, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_6
    const-string v2, "Sensor updated: Accelerometer."

    invoke-static {v2}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Ljava/lang/String;)V

    iget-object v1, v1, Landroid/hardware/SensorEvent;->values:[F

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->t:[F

    invoke-static {v1, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->v:[F

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->t:[F

    iget-object v3, v0, Lcom/milkmangames/extensions/android/coremobile/c;->s:[F

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/milkmangames/extensions/android/coremobile/c;->v:[F

    iget-object v2, v0, Lcom/milkmangames/extensions/android/coremobile/c;->u:[F

    invoke-static {v1, v2}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    :cond_7
    :goto_1
    return-void
.end method
