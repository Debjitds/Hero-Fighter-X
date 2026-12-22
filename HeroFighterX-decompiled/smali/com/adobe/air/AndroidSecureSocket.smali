.class public Lcom/adobe/air/AndroidSecureSocket;
.super Ljava/lang/Object;
.source "AndroidSecureSocket.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adobe/air/AndroidSecureSocket$certErr_action;,
        Lcom/adobe/air/AndroidSecureSocket$socketState;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AndroidSecureSocket"

.field private static final USER_ACTION_TRUST_NONE:Ljava/lang/String; = "none"

.field private static final USER_ACTION_TRUST_SESSION:Ljava/lang/String; = "session"


# instance fields
.field certPath:Ljava/security/cert/CertPath;

.field certificates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Ljava/security/cert/Certificate;",
            ">;"
        }
    .end annotation
.end field

.field private ipHost:Ljava/lang/String;

.field private ipPort:I

.field private mCertErrAction:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

.field private mSocket:Ljavax/net/ssl/SSLSocket;

.field private mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

.field private readByteLength:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    const/4 v0, 0x0

    .line 160
    iput v0, p0, Lcom/adobe/air/AndroidSecureSocket;->readByteLength:I

    return-void
.end method

.method static synthetic access$000(Lcom/adobe/air/AndroidSecureSocket;)Ljavax/net/ssl/SSLSocket;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    return-object p0
.end method

.method static synthetic access$002(Lcom/adobe/air/AndroidSecureSocket;Ljavax/net/ssl/SSLSocket;)Ljavax/net/ssl/SSLSocket;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    return-object p1
.end method

.method static synthetic access$102(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$socketState;)Lcom/adobe/air/AndroidSecureSocket$socketState;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    return-object p1
.end method

.method static synthetic access$200(Lcom/adobe/air/AndroidSecureSocket;)Lcom/adobe/air/AndroidSecureSocket$certErr_action;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/adobe/air/AndroidSecureSocket;->mCertErrAction:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    return-object p0
.end method

.method static synthetic access$202(Lcom/adobe/air/AndroidSecureSocket;Lcom/adobe/air/AndroidSecureSocket$certErr_action;)Lcom/adobe/air/AndroidSecureSocket$certErr_action;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mCertErrAction:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    return-object p1
.end method

.method static synthetic access$300(Lcom/adobe/air/AndroidSecureSocket;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/adobe/air/AndroidSecureSocket;->readByteLength:I

    return p0
.end method

.method static synthetic access$302(Lcom/adobe/air/AndroidSecureSocket;I)I
    .locals 0

    .line 40
    iput p1, p0, Lcom/adobe/air/AndroidSecureSocket;->readByteLength:I

    return p1
.end method

.method static synthetic access$402(Lcom/adobe/air/AndroidSecureSocket;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->ipHost:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Lcom/adobe/air/AndroidSecureSocket;I)I
    .locals 0

    .line 40
    iput p1, p0, Lcom/adobe/air/AndroidSecureSocket;->ipPort:I

    return p1
.end method

.method private getSectionFromName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 573
    const-string v0, "(?:^|,[\\r\\n\\t\\f\\v ]?)(?:(?<name>[A-Z]+)=(?<val>\\\"(?:[^\\\"]|\\\"\\\")+\\\"|[^,]+))+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 574
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 575
    :cond_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 577
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 578
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 579
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public closeSocket()V
    .locals 2

    .line 231
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/adobe/air/AndroidSecureSocket$4;

    invoke-direct {v1, p0}, Lcom/adobe/air/AndroidSecureSocket$4;-><init>(Lcom/adobe/air/AndroidSecureSocket;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 260
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public createBadSslSocket(Ljava/security/cert/Certificate;Ljava/lang/String;I)V
    .locals 4

    .line 267
    const-string v0, "X509"

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 268
    const-string p1, "X.509"

    invoke-static {p1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object p1

    .line 269
    invoke-virtual {p1, v1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 270
    const-string v1, "alias"

    .line 271
    invoke-static {}, Ljava/security/KeyStore;->getDefaultType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v2

    const/4 v3, 0x0

    .line 272
    invoke-virtual {v2, v3}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 273
    invoke-virtual {v2, v1, p1}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    .line 274
    invoke-static {v0}, Ljavax/net/ssl/KeyManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/KeyManagerFactory;

    move-result-object p1

    .line 275
    invoke-virtual {p1, v2, v3}, Ljavax/net/ssl/KeyManagerFactory;->init(Ljava/security/KeyStore;[C)V

    .line 276
    invoke-virtual {p1}, Ljavax/net/ssl/KeyManagerFactory;->getKeyManagers()[Ljavax/net/ssl/KeyManager;

    move-result-object p1

    .line 278
    invoke-static {v0}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v0

    .line 279
    invoke-virtual {v0, v2}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 280
    invoke-virtual {v0}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v0

    .line 283
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 285
    :try_start_1
    invoke-virtual {v1, p1, v0, v3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
    :try_end_1
    .catch Ljava/security/KeyManagementException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 291
    :try_start_2
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/lang/String;I)Ljava/net/Socket;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/SSLSocket;

    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    .line 292
    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 293
    sget-object p1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    return-void

    :catch_0
    move-exception p1

    .line 288
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 296
    :catch_1
    sget-object p1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    return-void
.end method

.method public createSSLSocket(Ljava/lang/String;I)V
    .locals 2

    .line 101
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->ipHost:Ljava/lang/String;

    .line 102
    iput p2, p0, Lcom/adobe/air/AndroidSecureSocket;->ipPort:I

    .line 104
    sget-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnecting:Lcom/adobe/air/AndroidSecureSocket$socketState;

    iput-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 106
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/adobe/air/AndroidSecureSocket$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/adobe/air/AndroidSecureSocket$1;-><init>(Lcom/adobe/air/AndroidSecureSocket;Ljava/lang/String;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 157
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getSocketState()I
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-virtual {v0}, Lcom/adobe/air/AndroidSecureSocket$socketState;->ordinal()I

    move-result v0

    return v0
.end method

.method public hasDN(Z)Z
    .locals 2

    const/4 v0, 0x0

    .line 316
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 317
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerDN()Ljava/security/Principal;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_1
    return v0
.end method

.method public hasServerCertificate()Z
    .locals 3

    .line 301
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    if-nez v0, :cond_0

    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object v0

    invoke-interface {v0}, Ljavax/net/ssl/SSLSession;->getPeerCertificates()[Ljava/security/cert/Certificate;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 306
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not get SSL certificate information: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdobeAIR"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public receiveDataFromServer([B)I
    .locals 2

    const/4 v0, 0x0

    .line 164
    iput v0, p0, Lcom/adobe/air/AndroidSecureSocket;->readByteLength:I

    .line 165
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    if-eqz v0, :cond_1

    .line 167
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    sget-object p1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 169
    iget p1, p0, Lcom/adobe/air/AndroidSecureSocket;->readByteLength:I

    return p1

    .line 172
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/adobe/air/AndroidSecureSocket$2;

    invoke-direct {v1, p0, p1}, Lcom/adobe/air/AndroidSecureSocket$2;-><init>(Lcom/adobe/air/AndroidSecureSocket;[B)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 191
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 193
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 199
    :catch_0
    :cond_1
    iget p1, p0, Lcom/adobe/air/AndroidSecureSocket;->readByteLength:I

    return p1
.end method

.method public sendDatatoServer([B)V
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    if-eqz v0, :cond_1

    .line 205
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 206
    sget-object p1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    return-void

    .line 210
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/adobe/air/AndroidSecureSocket$3;

    invoke-direct {v1, p0, p1}, Lcom/adobe/air/AndroidSecureSocket$3;-><init>(Lcom/adobe/air/AndroidSecureSocket;[B)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 225
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method public serverCertAlgo()[B
    .locals 2

    .line 361
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 362
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getSigAlgParams()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public serverCertAlgoOID(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 350
    :try_start_0
    iget-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 351
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSigAlgOID()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public serverCertCN(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 470
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 472
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    goto :goto_0

    .line 473
    :cond_0
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    .line 474
    :goto_0
    const-string v1, "RFC1779"

    invoke-virtual {p1, v1}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 475
    const-string p1, "CN"

    invoke-direct {p0, v0, p1}, Lcom/adobe/air/AndroidSecureSocket;->getSectionFromName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public serverCertCountry(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 545
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 547
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    goto :goto_0

    .line 548
    :cond_0
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    .line 549
    :goto_0
    const-string v1, "RFC1779"

    invoke-virtual {p1, v1}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 550
    const-string p1, "C"

    invoke-direct {p0, v0, p1}, Lcom/adobe/air/AndroidSecureSocket;->getSectionFromName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public serverCertDN(Z)Ljava/lang/String;
    .locals 2

    .line 560
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 562
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    goto :goto_0

    .line 563
    :cond_0
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    .line 564
    :goto_0
    const-string v0, "RFC1779"

    invoke-virtual {p1, v0}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public serverCertEncoded()[B
    .locals 2

    .line 459
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 460
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public serverCertIssuer()[B
    .locals 4

    const/4 v0, 0x0

    .line 431
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 432
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerUniqueID()[Z

    move-result-object v1

    .line 433
    array-length v3, v1

    new-array v0, v3, [B

    .line 434
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 435
    aget-boolean v3, v1, v2

    int-to-byte v3, v3

    aput-byte v3, v0, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public serverCertLoc(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 515
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 517
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    goto :goto_0

    .line 518
    :cond_0
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    .line 519
    :goto_0
    const-string v1, "RFC1779"

    invoke-virtual {p1, v1}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 520
    const-string p1, "L"

    invoke-direct {p0, v0, p1}, Lcom/adobe/air/AndroidSecureSocket;->getSectionFromName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public serverCertNotAfter()[I
    .locals 5

    const/4 v0, 0x0

    .line 390
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 391
    const-string v3, "GMT+0"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v3

    .line 392
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v1, 0x6

    .line 393
    new-array v0, v1, [I

    const/4 v1, 0x1

    .line 394
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/lit16 v4, v4, -0x76c

    aput v4, v0, v2

    const/4 v2, 0x2

    .line 395
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aput v4, v0, v1

    const/4 v1, 0x5

    .line 396
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aput v4, v0, v2

    const/16 v2, 0xb

    .line 397
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v4, 0x3

    aput v2, v0, v4

    const/16 v2, 0xc

    .line 398
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v4, 0x4

    aput v2, v0, v4

    const/16 v2, 0xd

    .line 399
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method public serverCertNotBefore()[I
    .locals 5

    const/4 v0, 0x0

    .line 372
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 373
    const-string v3, "GMT+0"

    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v3

    .line 374
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getNotBefore()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v1, 0x6

    .line 375
    new-array v0, v1, [I

    const/4 v1, 0x1

    .line 376
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/lit16 v4, v4, -0x76c

    aput v4, v0, v2

    const/4 v2, 0x2

    .line 377
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aput v4, v0, v1

    const/4 v1, 0x5

    .line 378
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    aput v4, v0, v2

    const/16 v2, 0xb

    .line 379
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v4, 0x3

    aput v2, v0, v4

    const/16 v2, 0xc

    .line 380
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v4, 0x4

    aput v2, v0, v4

    const/16 v2, 0xd

    .line 381
    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method public serverCertOU(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 500
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 502
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    goto :goto_0

    .line 503
    :cond_0
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    .line 504
    :goto_0
    const-string v1, "RFC1779"

    invoke-virtual {p1, v1}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 505
    const-string p1, "OU"

    invoke-direct {p0, v0, p1}, Lcom/adobe/air/AndroidSecureSocket;->getSectionFromName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public serverCertOrg(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 485
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 487
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    goto :goto_0

    .line 488
    :cond_0
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    .line 489
    :goto_0
    const-string v1, "RFC1779"

    invoke-virtual {p1, v1}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 490
    const-string p1, "O"

    invoke-direct {p0, v0, p1}, Lcom/adobe/air/AndroidSecureSocket;->getSectionFromName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public serverCertPKOID(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 409
    :try_start_0
    iget-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 410
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p1

    invoke-interface {p1}, Ljava/security/PublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public serverCertPubKey()[B
    .locals 2

    .line 420
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 421
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0

    invoke-interface {v0}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public serverCertSerial()[B
    .locals 2

    .line 339
    :try_start_0
    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 340
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public serverCertState(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 530
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    if-eqz p1, :cond_0

    .line 532
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    goto :goto_0

    .line 533
    :cond_0
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getIssuerX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    .line 534
    :goto_0
    const-string v1, "RFC1779"

    invoke-virtual {p1, v1}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 535
    const-string p1, "ST"

    invoke-direct {p0, v0, p1}, Lcom/adobe/air/AndroidSecureSocket;->getSectionFromName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public serverCertSubject()[B
    .locals 4

    const/4 v0, 0x0

    .line 445
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 446
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSubjectUniqueID()[Z

    move-result-object v1

    .line 447
    array-length v3, v1

    new-array v0, v3, [B

    .line 448
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 449
    aget-boolean v3, v1, v2

    int-to-byte v3, v3

    aput-byte v3, v0, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public serverCertVersion()I
    .locals 2

    const/4 v0, 0x0

    .line 328
    :try_start_0
    iget-object v1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 329
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getVersion()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public setCertErrAction(I)V
    .locals 1

    .line 83
    sget-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnecting:Lcom/adobe/air/AndroidSecureSocket$socketState;

    iput-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 84
    invoke-static {}, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->values()[Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    move-result-object v0

    aget-object p1, v0, p1

    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mCertErrAction:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    return-void
.end method

.method public setShowDialogStatus(Ljava/lang/String;)V
    .locals 2

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 90
    const-string v0, "session"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    iget-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->certificates:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/security/cert/Certificate;

    iget-object v0, p0, Lcom/adobe/air/AndroidSecureSocket;->ipHost:Ljava/lang/String;

    iget v1, p0, Lcom/adobe/air/AndroidSecureSocket;->ipPort:I

    invoke-virtual {p0, p1, v0, v1}, Lcom/adobe/air/AndroidSecureSocket;->createBadSslSocket(Ljava/security/cert/Certificate;Ljava/lang/String;I)V

    return-void

    .line 92
    :cond_0
    const-string v0, "none"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 93
    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mSocket:Ljavax/net/ssl/SSLSocket;

    .line 94
    sget-object p1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    iput-object p1, p0, Lcom/adobe/air/AndroidSecureSocket;->mState:Lcom/adobe/air/AndroidSecureSocket$socketState;

    :cond_1
    return-void
.end method
