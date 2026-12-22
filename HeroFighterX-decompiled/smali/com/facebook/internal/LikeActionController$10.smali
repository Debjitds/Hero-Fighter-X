.class Lcom/facebook/internal/LikeActionController$10;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/RequestBatch$Callback;


# instance fields
.field final synthetic this$0:Lcom/facebook/internal/LikeActionController;

.field final synthetic val$completionHandler:Lcom/facebook/internal/LikeActionController$RequestCompletionCallback;

.field final synthetic val$objectIdRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectIdRequestWrapper;

.field final synthetic val$pageIdRequest:Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;


# direct methods
.method constructor <init>(Lcom/facebook/internal/LikeActionController;Lcom/facebook/internal/LikeActionController$GetOGObjectIdRequestWrapper;Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;Lcom/facebook/internal/LikeActionController$RequestCompletionCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    iput-object p2, p0, Lcom/facebook/internal/LikeActionController$10;->val$objectIdRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectIdRequestWrapper;

    iput-object p3, p0, Lcom/facebook/internal/LikeActionController$10;->val$pageIdRequest:Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;

    iput-object p4, p0, Lcom/facebook/internal/LikeActionController$10;->val$completionHandler:Lcom/facebook/internal/LikeActionController$RequestCompletionCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatchCompleted(Lcom/facebook/RequestBatch;)V
    .locals 4

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    iget-object v0, p0, Lcom/facebook/internal/LikeActionController$10;->val$objectIdRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectIdRequestWrapper;

    iget-object v0, v0, Lcom/facebook/internal/LikeActionController$GetOGObjectIdRequestWrapper;->verifiedObjectId:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/facebook/internal/LikeActionController;->access$1902(Lcom/facebook/internal/LikeActionController;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    invoke-static {p1}, Lcom/facebook/internal/LikeActionController;->access$1900(Lcom/facebook/internal/LikeActionController;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/facebook/internal/Utility;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    iget-object v0, p0, Lcom/facebook/internal/LikeActionController$10;->val$pageIdRequest:Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;

    iget-object v0, v0, Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;->verifiedObjectId:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/facebook/internal/LikeActionController;->access$1902(Lcom/facebook/internal/LikeActionController;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    iget-object v0, p0, Lcom/facebook/internal/LikeActionController$10;->val$pageIdRequest:Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;

    iget-boolean v0, v0, Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;->objectIsPage:Z

    invoke-static {p1, v0}, Lcom/facebook/internal/LikeActionController;->access$2502(Lcom/facebook/internal/LikeActionController;Z)Z

    :cond_0
    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    invoke-static {p1}, Lcom/facebook/internal/LikeActionController;->access$1900(Lcom/facebook/internal/LikeActionController;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/facebook/internal/Utility;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/facebook/LoggingBehavior;->DEVELOPER_ERRORS:Lcom/facebook/LoggingBehavior;

    invoke-static {}, Lcom/facebook/internal/LikeActionController;->access$1500()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    invoke-static {v1}, Lcom/facebook/internal/LikeActionController;->access$2400(Lcom/facebook/internal/LikeActionController;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "Unable to verify the FB id for \'%s\'. Verify that it is a valid FB object or page"

    invoke-static {p1, v0, v1, v2}, Lcom/facebook/internal/Logger;->log(Lcom/facebook/LoggingBehavior;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->this$0:Lcom/facebook/internal/LikeActionController;

    iget-object v0, p0, Lcom/facebook/internal/LikeActionController$10;->val$pageIdRequest:Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;

    iget-object v0, v0, Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;->error:Lcom/facebook/FacebookRequestError;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/facebook/internal/LikeActionController$10;->val$pageIdRequest:Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;

    iget-object v0, v0, Lcom/facebook/internal/LikeActionController$GetPageIdRequestWrapper;->error:Lcom/facebook/FacebookRequestError;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/facebook/internal/LikeActionController$10;->val$objectIdRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectIdRequestWrapper;

    iget-object v0, v0, Lcom/facebook/internal/LikeActionController$GetOGObjectIdRequestWrapper;->error:Lcom/facebook/FacebookRequestError;

    :goto_0
    const-string v1, "get_verified_id"

    invoke-static {p1, v1, v0}, Lcom/facebook/internal/LikeActionController;->access$2600(Lcom/facebook/internal/LikeActionController;Ljava/lang/String;Lcom/facebook/FacebookRequestError;)V

    :cond_2
    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$10;->val$completionHandler:Lcom/facebook/internal/LikeActionController$RequestCompletionCallback;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/facebook/internal/LikeActionController$RequestCompletionCallback;->onComplete()V

    :cond_3
    return-void
.end method
