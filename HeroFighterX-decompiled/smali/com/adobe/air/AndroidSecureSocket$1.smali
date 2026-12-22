.class Lcom/adobe/air/AndroidSecureSocket$1;
.super Ljava/lang/Object;
.source "AndroidSecureSocket.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/adobe/air/AndroidSecureSocket;->createSSLSocket(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/adobe/air/AndroidSecureSocket;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$port:I


# direct methods
.method constructor <init>(Lcom/adobe/air/AndroidSecureSocket;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iput-object p2, p0, Lcom/adobe/air/AndroidSecureSocket$1;->val$host:Ljava/lang/String;

    iput p3, p0, Lcom/adobe/air/AndroidSecureSocket$1;->val$port:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 111
    :try_start_0
    invoke-static {}, Ljavax/net/ssl/SSLSocketFactory;->getDefault()Ljavax/net/SocketFactory;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocketFactory;

    .line 112
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iget-object v2, p0, Lcom/adobe/air/AndroidSecureSocket$1;->val$host:Ljava/lang/String;

    iget v3, p0, Lcom/adobe/air/AndroidSecureSocket$1;->val$port:I

    invoke-virtual {v0, v2, v3}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/lang/String;I)Ljava/net/Socket;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    invoke-static {v1, v0}, Lcom/adobe/air/AndroidSecureSocket;->access$002(Lcom/adobe/air/AndroidSecureSocket;Ljavax/net/ssl/SSLSocket;)Ljavax/net/ssl/SSLSocket;

    .line 114
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 116
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$102(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$socketState;)Lcom/adobe/air/AndroidSecureSocket$socketState;
    :try_end_0
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 152
    :catch_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$102(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$socketState;)Lcom/adobe/air/AndroidSecureSocket$socketState;

    goto/16 :goto_2

    :catch_1
    move-exception v0

    .line 119
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/adobe/air/AndroidSecureSocket;->access$002(Lcom/adobe/air/AndroidSecureSocket;Ljavax/net/ssl/SSLSocket;)Ljavax/net/ssl/SSLSocket;

    .line 120
    invoke-virtual {v0}, Ljavax/net/ssl/SSLHandshakeException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    check-cast v0, Ljava/security/cert/CertPathValidatorException;

    .line 121
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-virtual {v0}, Ljava/security/cert/CertPathValidatorException;->getCertPath()Ljava/security/cert/CertPath;

    move-result-object v0

    iput-object v0, v1, Lcom/adobe/air/AndroidSecureSocket;->certPath:Ljava/security/cert/CertPath;

    .line 122
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iget-object v1, v0, Lcom/adobe/air/AndroidSecureSocket;->certPath:Ljava/security/cert/CertPath;

    invoke-virtual {v1}, Ljava/security/cert/CertPath;->getCertificates()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    .line 125
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kWaiting:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$202(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$certErr_action;)Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    .line 126
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kCertificateCheck:Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-static {v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->access$102(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$socketState;)Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 128
    :goto_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v0}, Lcom/adobe/air/AndroidSecureSocket;->access$200(Lcom/adobe/air/AndroidSecureSocket;)Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    move-result-object v0

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kWaiting:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    if-ne v0, v1, :cond_0

    const-wide/16 v0, 0x6

    .line 130
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    :catch_2
    nop

    goto :goto_0

    .line 134
    :cond_0
    sget-object v0, Lcom/adobe/air/AndroidSecureSocket$5;->$SwitchMap$com$adobe$air$AndroidSecureSocket$certErr_action:[I

    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-static {v1}, Lcom/adobe/air/AndroidSecureSocket;->access$200(Lcom/adobe/air/AndroidSecureSocket;)Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    move-result-object v1

    invoke-virtual {v1}, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const-string v2, "none"

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 144
    :try_start_2
    new-instance v0, Lcom/adobe/air/SSLSecurityDialog;

    invoke-direct {v0}, Lcom/adobe/air/SSLSecurityDialog;-><init>()V

    .line 145
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket$1;->val$host:Ljava/lang/String;

    iget-object v3, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    iget-object v3, v3, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/security/cert/Certificate;

    invoke-virtual {v3}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/adobe/air/SSLSecurityDialog;->show(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_1

    .line 141
    :cond_1
    const-string v2, "session"

    .line 149
    :catch_3
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket$1;->this$0:Lcom/adobe/air/AndroidSecureSocket;

    invoke-virtual {v0, v2}, Lcom/adobe/air/AndroidSecureSocket;->setShowDialogStatus(Ljava/lang/String;)V

    :goto_2
    return-void
.end method
