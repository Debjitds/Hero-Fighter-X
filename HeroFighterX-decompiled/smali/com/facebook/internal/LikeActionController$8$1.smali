.class Lcom/facebook/internal/LikeActionController$8$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/RequestBatch$Callback;


# instance fields
.field final synthetic this$1:Lcom/facebook/internal/LikeActionController$8;

.field final synthetic val$engagementRequest:Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;

.field final synthetic val$objectLikesRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;


# direct methods
.method constructor <init>(Lcom/facebook/internal/LikeActionController$8;Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;)V
    .locals 0

    iput-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->this$1:Lcom/facebook/internal/LikeActionController$8;

    iput-object p2, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$objectLikesRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;

    iput-object p3, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$engagementRequest:Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatchCompleted(Lcom/facebook/RequestBatch;)V
    .locals 7

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$objectLikesRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;

    iget-object p1, p1, Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;->error:Lcom/facebook/FacebookRequestError;

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$engagementRequest:Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;

    iget-object p1, p1, Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;->error:Lcom/facebook/FacebookRequestError;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->this$1:Lcom/facebook/internal/LikeActionController$8;

    iget-object v0, p1, Lcom/facebook/internal/LikeActionController$8;->this$0:Lcom/facebook/internal/LikeActionController;

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$objectLikesRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;

    iget-boolean v1, p1, Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;->objectIsLiked:Z

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$engagementRequest:Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;

    iget-object v2, p1, Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;->likeCountStringWithLike:Ljava/lang/String;

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$engagementRequest:Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;

    iget-object v3, p1, Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;->likeCountStringWithoutLike:Ljava/lang/String;

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$engagementRequest:Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;

    iget-object v4, p1, Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;->socialSentenceStringWithLike:Ljava/lang/String;

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$engagementRequest:Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;

    iget-object v5, p1, Lcom/facebook/internal/LikeActionController$GetEngagementRequestWrapper;->socialSentenceStringWithoutLike:Ljava/lang/String;

    iget-object p1, p0, Lcom/facebook/internal/LikeActionController$8$1;->val$objectLikesRequest:Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;

    iget-object v6, p1, Lcom/facebook/internal/LikeActionController$GetOGObjectLikesRequestWrapper;->unlikeToken:Ljava/lang/String;

    invoke-static/range {v0 .. v6}, Lcom/facebook/internal/LikeActionController;->access$1400(Lcom/facebook/internal/LikeActionController;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    sget-object p1, Lcom/facebook/LoggingBehavior;->REQUESTS:Lcom/facebook/LoggingBehavior;

    invoke-static {}, Lcom/facebook/internal/LikeActionController;->access$1500()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/facebook/internal/LikeActionController$8$1;->this$1:Lcom/facebook/internal/LikeActionController$8;

    iget-object v1, v1, Lcom/facebook/internal/LikeActionController$8;->this$0:Lcom/facebook/internal/LikeActionController;

    invoke-static {v1}, Lcom/facebook/internal/LikeActionController;->access$2400(Lcom/facebook/internal/LikeActionController;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "Unable to refresh like state for id: \'%s\'"

    invoke-static {p1, v0, v1, v2}, Lcom/facebook/internal/Logger;->log(Lcom/facebook/LoggingBehavior;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
