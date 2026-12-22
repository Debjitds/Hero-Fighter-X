.class Lcom/adobe/air/AndroidSecureSocket$3;
.super Ljava/lang/Object;
.source "AndroidSecureSocket.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/AndroidSecureSocket;->sendDatatoServer([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/AndroidSecureSocket;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/adobe/air/AndroidSecureSocket;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 210
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket$3;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iput-object p2, p0, Lcom/adobe/air/AndroidSecureSocket$3;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 217
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$3;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket$3;->val$data:[B

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 218
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$3;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
