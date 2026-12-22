.class Lcom/adobe/air/ApplicationFileManager$1;
.super Ljava/lang/Object;
.source "ApplicationFileManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/ApplicationFileManager;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/ApplicationFileManager;


# direct methods
.method constructor <init>(Lcom/adobe/air/ApplicationFileManager;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/adobe/air/ApplicationFileManager$1;->this$0:Lcom/adobe/air/ApplicationFileManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/adobe/air/ApplicationFileManager$1;->this$0:Lcom/adobe/air/ApplicationFileManager;

    invoke-static {v0}, Lcom/adobe/air/ApplicationFileManager;->access$000(Lcom/adobe/air/ApplicationFileManager;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/adobe/air/ApplicationFileManager;->procZipContents(Ljava/io/File;)V

    return-void
.end method
