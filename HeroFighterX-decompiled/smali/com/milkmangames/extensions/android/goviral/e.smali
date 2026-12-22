.class final Lcom/milkmangames/extensions/android/goviral/e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/Session$StatusCallback;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/goviral/b;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/goviral/b;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call(Lcom/facebook/Session;Lcom/facebook/SessionState;Ljava/lang/Exception;)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Auth complete, state:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/facebook/SessionState;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[GVExtension]"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "perms:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/facebook/Session;->getPermissions()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, -0x1

    const/16 v4, 0x2329

    const/4 v6, 0x1

    const-string v7, ""

    if-eqz v1, :cond_4

    sget-boolean v8, Lcom/milkmangames/extensions/android/goviral/b;->e:Z

    if-eqz v8, :cond_0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Exception on request:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v8

    instance-of v9, v1, Lcom/facebook/FacebookServiceException;

    if-eqz v9, :cond_1

    move-object v9, v1

    check-cast v9, Lcom/facebook/FacebookServiceException;

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    :goto_0
    if-eqz v9, :cond_3

    invoke-virtual {v9}, Lcom/facebook/FacebookServiceException;->getRequestError()Lcom/facebook/FacebookRequestError;

    move-result-object v2

    invoke-virtual {v2}, Lcom/facebook/FacebookRequestError;->getErrorCode()I

    move-result v2

    invoke-virtual {v9}, Lcom/facebook/FacebookServiceException;->getRequestError()Lcom/facebook/FacebookRequestError;

    move-result-object v4

    invoke-virtual {v4}, Lcom/facebook/FacebookRequestError;->getCategory()Lcom/facebook/FacebookRequestError$Category;

    move-result-object v4

    invoke-static {v4}, Lcom/milkmangames/extensions/android/goviral/b;->a(Lcom/facebook/FacebookRequestError$Category;)I

    move-result v4

    invoke-virtual {v9}, Lcom/facebook/FacebookServiceException;->getRequestError()Lcom/facebook/FacebookRequestError;

    move-result-object v10

    invoke-virtual {v10}, Lcom/facebook/FacebookRequestError;->shouldNotifyUser()Z

    move-result v10

    invoke-virtual {v9}, Lcom/facebook/FacebookServiceException;->getRequestError()Lcom/facebook/FacebookRequestError;

    move-result-object v11

    invoke-virtual {v11}, Lcom/facebook/FacebookRequestError;->shouldNotifyUser()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v9}, Lcom/facebook/FacebookServiceException;->getRequestError()Lcom/facebook/FacebookRequestError;

    move-result-object v9

    invoke-virtual {v9}, Lcom/facebook/FacebookRequestError;->getUserActionMessageId()I

    move-result v9

    :try_start_0
    iget-object v10, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    iget-object v10, v10, Lcom/milkmangames/extensions/android/goviral/b;->b:Landroid/app/Activity;

    invoke-virtual {v10, v9}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "User message:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v10, v4

    move v4, v2

    move v2, v10

    goto :goto_1

    :catch_0
    const-string v9, "Could not locate userMessage resource."

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v9, v4

    move v4, v2

    move v2, v9

    move-object v9, v7

    :goto_1
    const/4 v10, 0x1

    goto :goto_2

    :cond_2
    move v9, v4

    move v4, v2

    move v2, v9

    move-object v9, v7

    goto :goto_2

    :cond_3
    move-object v9, v7

    const/4 v10, 0x0

    :goto_2
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Exception at login:"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Exception detail:"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move/from16 v18, v2

    move-object/from16 v19, v9

    goto :goto_3

    :cond_4
    move-object v8, v7

    move-object/from16 v19, v8

    const/4 v10, 0x0

    const/16 v18, -0x1

    :goto_3
    sget-object v2, Lcom/milkmangames/extensions/android/goviral/b$1;->a:[I

    invoke-virtual/range {p2 .. p2}, Lcom/facebook/SessionState;->ordinal()I

    move-result v9

    aget v2, v2, v9

    const-string v9, "{\"permissions\":\"\",\"gvShouldNotify\":"

    const-string v11, "305"

    const-string v12, "Refreshing permissions failed."

    const-string v13, "\"}"

    const-string v14, "\",\"gvUserMessage\":\""

    const-string v15, ",\"gvErr\":\""

    move-object/from16 p2, v13

    const-string v13, ",\"gvErrCode\":"

    move-object/from16 v16, v13

    const-string v13, ",\"gvCategory\":"

    if-eq v2, v6, :cond_16

    const/4 v6, 0x2

    if-eq v2, v6, :cond_15

    const/4 v6, 0x3

    move-object/from16 v20, v13

    const-string v13, "301"

    move-object/from16 v21, v13

    const-string v13, "Requested new read permissions failed."

    move-object/from16 v22, v13

    const-string v13, "303"

    move-object/from16 v23, v13

    const-string v13, "Requested new publish permissions failed."

    const-string v5, "Pending async task has failed."

    move-object/from16 v25, v13

    const-string v13, "\",\"gvShouldNotify\":"

    move-object/from16 v26, v13

    const-string v13, "{\"permissions\":\""

    move-object/from16 v27, v13

    const-string v13, ","

    if-eq v2, v6, :cond_f

    const/4 v6, 0x4

    if-eq v2, v6, :cond_5

    goto/16 :goto_f

    :cond_5
    if-nez v1, :cond_9

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->c(Lcom/milkmangames/extensions/android/goviral/b;)Lcom/facebook/RequestAsyncTask;

    move-result-object v1

    if-eqz v1, :cond_6

    const-string v1, "Running pending publish task on token update."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->c(Lcom/milkmangames/extensions/android/goviral/b;)Lcom/facebook/RequestAsyncTask;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v1, v2}, Lcom/facebook/RequestAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->g(Lcom/milkmangames/extensions/android/goviral/b;)Lcom/facebook/RequestAsyncTask;

    :cond_6
    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->i(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    const-string v1, "Got new read permissions."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->i(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "300"

    invoke-virtual {v1, v4, v2}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->j(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    :cond_7
    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    const-string v1, "Got new publish permissions."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "302"

    invoke-virtual {v1, v4, v2}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->h(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    :cond_8
    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->a(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_18

    const-string v1, "Refreshed permissions for session."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-virtual/range {p1 .. p1}, Lcom/facebook/Session;->getPermissions()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/milkmangames/extensions/android/goviral/b;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "304"

    invoke-virtual {v1, v3, v2}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_9
    const/4 v2, 0x0

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->c(Lcom/milkmangames/extensions/android/goviral/b;)Lcom/facebook/RequestAsyncTask;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v12

    iget-object v12, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    move-object v5, v15

    invoke-static {v12}, Lcom/milkmangames/extensions/android/goviral/b;->d(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v15

    iget-object v6, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v6}, Lcom/milkmangames/extensions/android/goviral/b;->e(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v6

    const/4 v2, 0x1

    if-ne v10, v2, :cond_a

    const/16 v17, 0x1

    goto :goto_4

    :cond_a
    const/16 v17, 0x0

    :goto_4
    iget-object v2, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v2}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_b

    goto :goto_5

    :cond_b
    iget-object v2, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v2}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v7

    :goto_5
    move-object v2, v13

    const/4 v13, 0x2

    move-object/from16 v24, v14

    const-string v14, "Could not get write permissions"

    move-object/from16 v31, v26

    move-object/from16 v26, p2

    move-object/from16 p2, v11

    move-object/from16 v11, v31

    move-object/from16 v31, v22

    move-object/from16 v22, v1

    move-object v1, v5

    move-object/from16 v5, v25

    move-object/from16 v25, v31

    move-object/from16 v31, v7

    move-object v7, v2

    move-object/from16 v2, v16

    move-object/from16 v16, v6

    move-object/from16 v6, v20

    move-object/from16 v20, v31

    move-object/from16 v31, v21

    move-object/from16 v21, v9

    move-object/from16 v9, v27

    move-object/from16 v27, v24

    move-object/from16 v24, v23

    move-object/from16 v23, v31

    invoke-virtual/range {v12 .. v20}, Lcom/milkmangames/extensions/android/goviral/b;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Ljava/lang/String;)V

    move/from16 v12, v18

    move-object/from16 v13, v19

    iget-object v14, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v14}, Lcom/milkmangames/extensions/android/goviral/b;->g(Lcom/milkmangames/extensions/android/goviral/b;)Lcom/facebook/RequestAsyncTask;

    goto :goto_6

    :cond_c
    move-object/from16 v1, v26

    move-object/from16 v26, p2

    move-object/from16 p2, v11

    move-object v11, v1

    move-object v7, v13

    move-object v1, v15

    move-object/from16 v2, v16

    move-object/from16 v13, v19

    move-object/from16 v6, v20

    move-object/from16 v24, v23

    move-object/from16 v5, v25

    move-object/from16 v23, v21

    move-object/from16 v25, v22

    move-object/from16 v21, v9

    move-object/from16 v22, v12

    move/from16 v12, v18

    move-object/from16 v9, v27

    move-object/from16 v27, v14

    :goto_6
    iget-object v14, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v14}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_d

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v15, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v15}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, v27

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v19, v13

    move-object/from16 v13, v26

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v13, v24

    invoke-virtual {v5, v13, v14}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v5}, Lcom/milkmangames/extensions/android/goviral/b;->h(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    goto :goto_7

    :cond_d
    move-object/from16 v19, v13

    move-object/from16 v15, v27

    :goto_7
    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v5}, Lcom/milkmangames/extensions/android/goviral/b;->i(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_e

    move-object/from16 v13, v25

    invoke-static {v3, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v9}, Lcom/milkmangames/extensions/android/goviral/b;->i(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, v19

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, v26

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v11, v23

    invoke-virtual {v5, v11, v9}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v5}, Lcom/milkmangames/extensions/android/goviral/b;->j(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    goto :goto_8

    :cond_e
    move-object/from16 v14, v19

    move-object/from16 v7, v26

    :goto_8
    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v5}, Lcom/milkmangames/extensions/android/goviral/b;->a(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_18

    move-object/from16 v5, v22

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v9, v21

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v5, p2

    invoke-virtual {v3, v5, v1}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    :goto_9
    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->b(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    goto/16 :goto_f

    :cond_f
    move-object v12, v7

    move-object v7, v13

    move-object v1, v15

    move-object/from16 v2, v16

    move-object/from16 v6, v20

    move-object/from16 v28, v21

    move-object/from16 v13, v22

    move-object/from16 v29, v23

    move-object/from16 v30, v25

    move-object/from16 v11, v26

    move-object/from16 v9, v27

    move-object/from16 v26, p2

    move-object v15, v14

    move-object/from16 v14, v19

    if-nez p3, :cond_10

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    const-string v2, "5"

    goto/16 :goto_e

    :cond_10
    move-object/from16 v22, v13

    iget-object v13, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v13}, Lcom/milkmangames/extensions/android/goviral/b;->c(Lcom/milkmangames/extensions/android/goviral/b;)Lcom/facebook/RequestAsyncTask;

    move-result-object v13

    if-eqz v13, :cond_13

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v13, v12

    iget-object v12, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    move-object/from16 v27, v15

    invoke-static {v12}, Lcom/milkmangames/extensions/android/goviral/b;->d(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v15

    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v5}, Lcom/milkmangames/extensions/android/goviral/b;->e(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v16

    const/4 v5, 0x1

    if-ne v10, v5, :cond_11

    const/16 v17, 0x1

    goto :goto_a

    :cond_11
    const/16 v17, 0x0

    :goto_a
    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v5}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_12

    move-object/from16 v20, v13

    goto :goto_b

    :cond_12
    iget-object v5, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v5}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v20, v5

    :goto_b
    const/4 v13, 0x2

    move-object/from16 v19, v14

    const-string v14, "Could not get write permissions"

    move-object/from16 v21, v7

    move-object/from16 v7, v26

    move-object/from16 v5, v27

    invoke-virtual/range {v12 .. v20}, Lcom/milkmangames/extensions/android/goviral/b;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Ljava/lang/String;)V

    move/from16 v12, v18

    move-object/from16 v14, v19

    iget-object v13, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v13}, Lcom/milkmangames/extensions/android/goviral/b;->g(Lcom/milkmangames/extensions/android/goviral/b;)Lcom/facebook/RequestAsyncTask;

    goto :goto_c

    :cond_13
    move-object/from16 v21, v7

    move-object v5, v15

    move/from16 v12, v18

    move-object/from16 v7, v26

    :goto_c
    iget-object v13, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v13}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_14

    move-object/from16 v13, v30

    invoke-static {v3, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v13, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v27, v9

    iget-object v9, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v9}, Lcom/milkmangames/extensions/android/goviral/b;->f(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v15, v29

    invoke-virtual {v13, v15, v9}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v9}, Lcom/milkmangames/extensions/android/goviral/b;->h(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    goto :goto_d

    :cond_14
    move-object/from16 v27, v9

    :goto_d
    iget-object v9, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v9}, Lcom/milkmangames/extensions/android/goviral/b;->i(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_18

    move-object/from16 v13, v22

    invoke-static {v3, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    new-instance v9, Ljava/lang/StringBuilder;

    move-object/from16 v13, v27

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v13, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v13}, Lcom/milkmangames/extensions/android/goviral/b;->i(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v15, v21

    invoke-virtual {v13, v15}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v11, v28

    invoke-virtual {v3, v11, v1}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->j(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    goto/16 :goto_f

    :cond_15
    move-object/from16 v7, p2

    move-object v6, v13

    move-object v5, v14

    move-object v1, v15

    move-object/from16 v2, v16

    move/from16 v12, v18

    move-object/from16 v14, v19

    const-string v9, "Closed session, clearing token (failed)"

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v3

    invoke-virtual {v3}, Lcom/facebook/Session;->closeAndClearTokenInformation()V

    iget-object v3, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "{\"gvShouldNotify\":"

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "8"

    invoke-virtual {v3, v2, v1}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f

    :cond_16
    move-object v6, v13

    move-object v5, v14

    move-object v1, v15

    move-object/from16 v2, v16

    move-object/from16 v14, v19

    move-object/from16 v16, v7

    move-object v15, v12

    move/from16 v12, v18

    move-object/from16 v7, p2

    const-string v13, "Closed session- not \'failed\'"

    invoke-static {v3, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v13

    invoke-virtual {v13}, Lcom/facebook/Session;->closeAndClearTokenInformation()V

    iget-object v13, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v13}, Lcom/milkmangames/extensions/android/goviral/b;->a(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_17

    invoke-static {v3, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v11, v1}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static {v1}, Lcom/milkmangames/extensions/android/goviral/b;->b(Lcom/milkmangames/extensions/android/goviral/b;)Ljava/lang/String;

    :cond_17
    iget-object v1, v0, Lcom/milkmangames/extensions/android/goviral/e;->a:Lcom/milkmangames/extensions/android/goviral/b;

    const-string v2, "6"

    move-object/from16 v12, v16

    :goto_e
    invoke-virtual {v1, v2, v12}, Lcom/milkmangames/extensions/android/goviral/b;->dispatchStatusEventAsync(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    :goto_f
    return-void
.end method
