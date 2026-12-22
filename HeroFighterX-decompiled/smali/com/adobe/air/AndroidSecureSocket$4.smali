.class Lcom/adobe/air/AndroidSecureSocket$4;
.super Ljava/lang/Object;
.source "AndroidSecureSocket.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/AndroidSecureSocket;->closeSocket()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/AndroidSecureSocket;


# direct methods
.method constructor <init>(Lcom/adobe/air/AndroidSecureSocket;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 237
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 241
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V

    .line 242
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$102(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$socketState;)Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 243
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$002(Lcom/adobe/air/AndroidSecureSocket;Ljavax/net/ssl/SSLSocket;)Ljavax/net/ssl/SSLSocket;

    .line 244
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$402(Lcom/adobe/air/AndroidSecureSocket;Ljava/lang/String;)Ljava/lang/String;

    .line 245
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/adobe/air/AndroidSecureSocket;->access$502(Lcom/adobe/air/AndroidSecureSocket;I)I

    .line 246
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iput-object v1, v0, Lcom/adobe/air/AndroidSecureSocket;->certPath:Ljava/security/cert/CertPath;

    .line 247
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$4;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iput-object v1, v0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
