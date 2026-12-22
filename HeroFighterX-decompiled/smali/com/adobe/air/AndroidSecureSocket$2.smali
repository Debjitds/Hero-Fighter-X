.class Lcom/adobe/air/AndroidSecureSocket$2;
.super Ljava/lang/Object;
.source "AndroidSecureSocket.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/AndroidSecureSocket;->receiveDataFromServer([B)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/AndroidSecureSocket;

.field final synthetic val$readInData:[B


# direct methods
.method constructor <init>(Lcom/adobe/air/AndroidSecureSocket;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket$2;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iput-object p2, p0, Lcom/adobe/air/AndroidSecureSocket$2;->val$readInData:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 178
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$2;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljavax/net/ssl/SSLSocket;->setSoTimeout(I)V

    .line 179
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$2;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    iget-object v2, p0, Lcom/adobe/air/AndroidSecureSocket$2;->val$readInData:[B

    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$302(Lcom/adobe/air/AndroidSecureSocket;I)I

    .line 181
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$2;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$300(Lcom/adobe/air/AndroidSecureSocket;)I

    move-result v0

    if-gez v0, :cond_0

    .line 182
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$2;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$102(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$socketState;)Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 183
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$2;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$302(Lcom/adobe/air/AndroidSecureSocket;I)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
