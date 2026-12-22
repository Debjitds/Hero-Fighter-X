.class public Lcom/harman/services/AIRRuntimeCheck;
.super Ljava/lang/Object;
.source "AIRRuntimeCheck.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AIRRuntimeCheck"

.field private static _appDescriptor:Lorg/w3c/dom/Document; = null

.field private static _bShowingSplash:Ljava/lang/Boolean; = null

.field private static _startupChecksDone:Z = false

.field private static m_disableSensorAccess:Z = false

.field private static m_displayCutoutMode:Ljava/lang/String; = null

.field private static m_entryPoints:Lcom/adobe/air/Entrypoints; = null

.field private static m_hasDoneSplash:Z = false

.field private static m_orientationAnimation:Ljava/lang/String;

.field private static m_preventBuildModelAccess:Z

.field private static m_requestedJNIFontVersion:I

.field private static m_requestedSAFVersion:I

.field private static m_runInAsyncMode:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    .line 110
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/harman/services/AIRRuntimeCheck;->_bShowingSplash:Ljava/lang/Boolean;

    const/16 v1, 0x1f

    .line 332
    sput v1, Lcom/harman/services/AIRRuntimeCheck;->m_requestedJNIFontVersion:I

    const/16 v1, 0x1e

    .line 359
    sput v1, Lcom/harman/services/AIRRuntimeCheck;->m_requestedSAFVersion:I

    .line 385
    sput-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_preventBuildModelAccess:Z

    .line 416
    sput-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_disableSensorAccess:Z

    .line 451
    sput-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_runInAsyncMode:Z

    const/4 v1, 0x0

    .line 476
    sput-object v1, Lcom/harman/services/AIRRuntimeCheck;->m_orientationAnimation:Ljava/lang/String;

    .line 501
    sput-object v1, Lcom/harman/services/AIRRuntimeCheck;->m_displayCutoutMode:Ljava/lang/String;

    .line 530
    sput-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->_startupChecksDone:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkBuildModelAccess()V
    .locals 2

    .line 388
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->loadAppDescriptor()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 390
    :try_start_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "preventDeviceModelAccess"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 391
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 393
    invoke-interface {v0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 394
    :cond_0
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    .line 395
    :cond_1
    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    :goto_1
    sput-boolean v1, Lcom/harman/services/AIRRuntimeCheck;->m_preventBuildModelAccess:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method private static checkDisableSensorAccess()V
    .locals 5

    .line 419
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->loadAppDescriptor()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 421
    :try_start_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "disableSensorAccess"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 422
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    .line 424
    invoke-interface {v0, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 425
    :cond_0
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    .line 426
    :cond_1
    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    :goto_1
    sput-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_disableSensorAccess:Z

    .line 429
    :cond_2
    sget-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_disableSensorAccess:Z

    if-eqz v0, :cond_3

    .line 432
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "id"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 433
    invoke-interface {v0, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    .line 434
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v1

    .line 435
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->GetAppDataDirectory()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/Local Store/.allowSensorAccess"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 436
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    sput-boolean v2, Lcom/harman/services/AIRRuntimeCheck;->m_disableSensorAccess:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method private static checkDisplayCutoutMode()V
    .locals 2

    .line 504
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->loadAppDescriptor()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 506
    :try_start_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "displayCutoutMode"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 507
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 509
    invoke-interface {v0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 510
    :cond_0
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    :goto_0
    sput-object v0, Lcom/harman/services/AIRRuntimeCheck;->m_displayCutoutMode:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static checkOrientationAnimation()V
    .locals 2

    .line 479
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->loadAppDescriptor()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 481
    :try_start_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "orientationAnimation"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 482
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 484
    invoke-interface {v0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 485
    :cond_0
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    :goto_0
    sput-object v0, Lcom/harman/services/AIRRuntimeCheck;->m_orientationAnimation:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static checkRequestedJNIFontVersion()V
    .locals 2

    .line 335
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->loadAppDescriptor()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 337
    :try_start_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "newFontRenderingFromAPI"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 338
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 340
    invoke-interface {v0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 341
    :cond_0
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 342
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/harman/services/AIRRuntimeCheck;->m_requestedJNIFontVersion:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static checkRequestedSAFVersion()V
    .locals 2

    .line 362
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->loadAppDescriptor()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 364
    :try_start_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "storageAccessFrameworkFromAPI"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 365
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 367
    invoke-interface {v0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 368
    :cond_0
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 369
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/harman/services/AIRRuntimeCheck;->m_requestedSAFVersion:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static checkRunInAsyncMode()V
    .locals 2

    .line 454
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->loadAppDescriptor()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 456
    :try_start_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const-string v1, "runtimeInBackgroundThread"

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 457
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 459
    invoke-interface {v0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 460
    :cond_0
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    .line 461
    :cond_1
    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    :goto_1
    sput-boolean v1, Lcom/harman/services/AIRRuntimeCheck;->m_runInAsyncMode:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method public static displayCutoutMode()Ljava/lang/String;
    .locals 1

    .line 519
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->m_displayCutoutMode:Ljava/lang/String;

    return-object v0
.end method

.method public static doSplashScreen(Lcom/adobe/air/Entrypoints;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 214
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Spurious runtime check for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdobeAIR"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    sget-boolean p1, Lcom/harman/services/AIRRuntimeCheck;->m_hasDoneSplash:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x1

    .line 217
    sput-boolean p1, Lcom/harman/services/AIRRuntimeCheck;->m_hasDoneSplash:Z

    .line 220
    sput-object p0, Lcom/harman/services/AIRRuntimeCheck;->m_entryPoints:Lcom/adobe/air/Entrypoints;

    .line 221
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v1

    .line 222
    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->getDefaultContext()Landroid/content/Context;

    move-result-object v2

    .line 227
    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    .line 228
    const-string v3, "META-INF/AIR/license.txt"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 229
    new-instance v4, Ljava/util/Properties;

    invoke-direct {v4}, Ljava/util/Properties;-><init>()V

    .line 230
    invoke-virtual {v4, v3}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 231
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 234
    const-string v3, "META-INF/AIR/application.xml"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 235
    new-instance v3, Ljava/util/Scanner;

    invoke-direct {v3, v2}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;)V

    .line 236
    const-string v5, "<id>.*</id>"

    invoke-virtual {v3, v5, v0}, Ljava/util/Scanner;->findWithinHorizon(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 237
    invoke-virtual {v3}, Ljava/util/Scanner;->close()V

    .line 238
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    const/4 v2, 0x4

    if-eqz v5, :cond_1

    .line 239
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x5

    invoke-virtual {v5, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 241
    :cond_1
    const-string v3, "DevID"

    invoke-virtual {v4, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 242
    const-string v6, "License"

    invoke-virtual {v4, v6}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_5

    if-eqz v4, :cond_5

    if-eqz v5, :cond_2

    .line 250
    invoke-virtual {p0, v3, v5, v4}, Lcom/adobe/air/Entrypoints;->checkSplashScreen(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    goto :goto_0

    :cond_2
    const/4 v5, 0x1

    :goto_0
    if-eqz v5, :cond_3

    .line 255
    invoke-virtual {p0, v3, p2, v4}, Lcom/adobe/air/Entrypoints;->checkSplashScreen(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    :cond_3
    if-eqz v5, :cond_4

    .line 258
    const-string v6, "air."

    invoke-virtual {p2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 260
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v3, p2, v4}, Lcom/adobe/air/Entrypoints;->checkSplashScreen(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_4
    move p1, v5

    goto :goto_1

    :catch_0
    nop

    :cond_5
    :goto_1
    if-eqz p1, :cond_6

    .line 274
    :try_start_1
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->showSplash()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    nop

    goto :goto_3

    :cond_6
    :goto_2
    move v0, p1

    :goto_3
    if-nez v0, :cond_8

    .line 286
    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->getViewSplashScreenImageView()Landroid/widget/ImageView;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 287
    invoke-virtual {p0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 288
    :cond_7
    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_8
    return v0
.end method

.method public static getBuildModel()Ljava/lang/String;
    .locals 1

    .line 408
    sget-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_preventBuildModelAccess:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 409
    :cond_0
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method private static loadAppDescriptor()Z
    .locals 4

    .line 303
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 305
    :cond_0
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v0

    .line 306
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->getDefaultContext()Landroid/content/Context;

    move-result-object v0

    .line 311
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 312
    const-string v2, "META-INF/AIR/application.xml"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 314
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v2

    .line 315
    invoke-virtual {v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    .line 316
    invoke-virtual {v2, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v2

    .line 317
    invoke-interface {v2}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-interface {v3}, Lorg/w3c/dom/Element;->normalize()V

    .line 318
    sput-object v2, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    .line 319
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 323
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failure in opening app descriptor file for initial settings - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AIR SDK"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    :goto_0
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->_appDescriptor:Lorg/w3c/dom/Document;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public static md5Sum(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 96
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 97
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 98
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 99
    invoke-static {p0}, Ljava/util/UUID;->nameUUIDFromBytes([B)Ljava/util/UUID;

    move-result-object p0

    .line 100
    invoke-virtual {p0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 105
    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method public static orientationAnimation()Ljava/lang/String;
    .locals 1

    .line 494
    sget-object v0, Lcom/harman/services/AIRRuntimeCheck;->m_orientationAnimation:Ljava/lang/String;

    return-object v0
.end method

.method public static removeSplash()V
    .locals 4

    .line 183
    const-string v0, "AIRRuntimeCheck"

    :try_start_0
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v1

    .line 184
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    if-ne v2, v3, :cond_2

    .line 196
    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->getViewSplashScreenImageView()Landroid/widget/ImageView;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 197
    invoke-virtual {v2}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 198
    :cond_0
    sget-object v2, Lcom/harman/services/AIRRuntimeCheck;->_bShowingSplash:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 201
    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->getView()Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 202
    const-string v2, "AIR - removed splash screen"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lcom/harman/services/AIRRuntimeCheck;->_bShowingSplash:Ljava/lang/Boolean;

    .line 205
    :cond_1
    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    return-void

    .line 187
    :cond_2
    invoke-virtual {v1}, Lcom/adobe/air/AndroidActivityWrapper;->getActivity()Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcom/harman/services/AIRRuntimeCheck$2;

    invoke-direct {v2}, Lcom/harman/services/AIRRuntimeCheck$2;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 207
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removeSplash ERROR: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static runtimeStartupChecks()V
    .locals 1

    .line 533
    sget-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->_startupChecksDone:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 534
    sput-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->_startupChecksDone:Z

    .line 535
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->checkRequestedJNIFontVersion()V

    .line 536
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->checkRequestedSAFVersion()V

    .line 537
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->checkBuildModelAccess()V

    .line 538
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->checkDisableSensorAccess()V

    .line 539
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->checkRunInAsyncMode()V

    .line 540
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->checkOrientationAnimation()V

    .line 541
    invoke-static {}, Lcom/harman/services/AIRRuntimeCheck;->checkDisplayCutoutMode()V

    return-void
.end method

.method public static shouldDisableClipboardAccess()Z
    .locals 1

    .line 527
    sget-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_disableSensorAccess:Z

    return v0
.end method

.method public static shouldDisableSensorAccess()Z
    .locals 1

    .line 445
    sget-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_disableSensorAccess:Z

    return v0
.end method

.method public static shouldPreventBuildModelAccess()Z
    .locals 1

    .line 404
    sget-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_preventBuildModelAccess:Z

    return v0
.end method

.method public static shouldRunInAsyncMode()Z
    .locals 1

    .line 470
    sget-boolean v0, Lcom/harman/services/AIRRuntimeCheck;->m_runInAsyncMode:Z

    return v0
.end method

.method public static shouldUseJNIFonts()Z
    .locals 2

    .line 352
    sget v0, Lcom/harman/services/AIRRuntimeCheck;->m_requestedJNIFontVersion:I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static shouldUseSAF()Z
    .locals 2

    .line 379
    sget v0, Lcom/harman/services/AIRRuntimeCheck;->m_requestedSAFVersion:I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static showBetaPopup()V
    .locals 1

    .line 82
    const-string v0, "BETA RELEASE: not for distribution"

    invoke-static {v0}, Lcom/harman/services/AIRRuntimeCheck;->showPopup(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static showExpiredPopup()V
    .locals 1

    .line 88
    const-string v0, "BETA RELEASE HAS EXPIRED. Please update to a standard release"

    invoke-static {v0}, Lcom/harman/services/AIRRuntimeCheck;->showPopup(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static showPopup(Ljava/lang/CharSequence;)V
    .locals 2

    .line 73
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->getDefaultContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    .line 75
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    const/16 v0, 0x10

    const/4 v1, 0x0

    .line 76
    invoke-virtual {p0, v0, v1, v1}, Landroid/widget/Toast;->setGravity(III)V

    .line 77
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static showSplash()V
    .locals 13

    .line 114
    const-string v0, "AIR - showing Splash Screen"

    const-string v1, "AIRRuntimeCheck"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :try_start_0
    invoke-static {}, Lcom/adobe/air/AndroidActivityWrapper;->GetAndroidActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object v0

    .line 118
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    if-ne v2, v3, :cond_4

    .line 129
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->getView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/adobe/air/AIRWindowSurfaceView;

    .line 130
    invoke-virtual {v2}, Lcom/adobe/air/AIRWindowSurfaceView;->getVisibleBoundWidth()I

    move-result v3

    .line 131
    invoke-virtual {v2}, Lcom/adobe/air/AIRWindowSurfaceView;->getVisibleBoundHeight()I

    move-result v2

    .line 132
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->getApplication()Landroid/app/Application;

    move-result-object v4

    if-ge v3, v2, :cond_0

    .line 133
    const-string v5, "splash_portrait"

    goto :goto_0

    :cond_0
    const-string v5, "splash_landscape"

    .line 135
    :goto_0
    invoke-virtual {v4}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v4}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v8, "drawable"

    .line 136
    invoke-virtual {v4}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v5, v8, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 135
    invoke-virtual {v6, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 137
    check-cast v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    .line 138
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 139
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    mul-int/lit8 v6, v8, 0x1e

    const/16 v7, 0x64

    .line 142
    div-int/lit8 v9, v6, 0x64

    mul-int/lit8 v6, v8, 0x32

    .line 143
    div-int/2addr v6, v7

    sub-int v11, v6, v9

    if-ge v3, v2, :cond_1

    const/16 v2, 0x19

    goto :goto_1

    :cond_1
    const/16 v2, 0x28

    :goto_1
    mul-int v4, v4, v2

    .line 144
    div-int/lit8 v10, v4, 0x64

    const/16 v2, 0x99

    const/4 v3, 0x0

    .line 145
    invoke-static {v3, v7, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    .line 147
    new-array v6, v11, [I

    const/4 v7, 0x0

    const/4 v12, 0x1

    .line 149
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v11, :cond_3

    .line 151
    aget v7, v6, v4

    if-ne v7, v2, :cond_2

    const/4 v2, 0x1

    .line 159
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lcom/harman/services/AIRRuntimeCheck;->_bShowingSplash:Ljava/lang/Boolean;

    .line 161
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->getViewSplashScreenImageView()Landroid/widget/ImageView;

    move-result-object v2

    .line 164
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 165
    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 166
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    return-void

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 169
    :cond_3
    const-string v2, "AIR SDK"

    const-string v4, "Invalid splash screen image used - please check your SDK"

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    const-string v2, "WARNING: Unlicensed version of AIR SDK"

    invoke-static {v2}, Lcom/harman/services/AIRRuntimeCheck;->showPopup(Ljava/lang/CharSequence;)V

    .line 171
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->finish()V

    .line 172
    sput-boolean v3, Lcom/harman/services/AIRRuntimeCheck;->m_hasDoneSplash:Z

    return-void

    .line 121
    :cond_4
    invoke-virtual {v0}, Lcom/adobe/air/AndroidActivityWrapper;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v2, Lcom/harman/services/AIRRuntimeCheck$1;

    invoke-direct {v2}, Lcom/harman/services/AIRRuntimeCheck$1;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 176
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "showSplash ERROR: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
