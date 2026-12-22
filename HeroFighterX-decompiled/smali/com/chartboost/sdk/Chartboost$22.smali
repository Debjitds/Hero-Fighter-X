.class final Lcom/chartboost/sdk/Chartboost$22;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/Chartboost;->setShouldPrefetchVideoContent(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation


# instance fields
.field final synthetic a:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/sdk/Chartboost$22;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost$22;->a:Z

    invoke-static {v0}, Lcom/chartboost/sdk/b;->h(Z)V

    iget-boolean v0, p0, Lcom/chartboost/sdk/Chartboost$22;->a:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->b()V

    return-void

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->d()V

    return-void
.end method
