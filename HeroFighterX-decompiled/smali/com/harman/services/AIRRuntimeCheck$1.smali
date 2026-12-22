.class Lcom/harman/services/AIRRuntimeCheck$1;
.super Ljava/lang/Object;
.source "AIRRuntimeCheck.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/harman/services/AIRRuntimeCheck;->showSplash()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 124
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->showSplash()V

    return-void
.end method
