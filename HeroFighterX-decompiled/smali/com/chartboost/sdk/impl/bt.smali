.class public Lcom/chartboost/sdk/impl/bt;
.super Lcom/chartboost/sdk/impl/cg;


# static fields
.field static final a:Ljava/util/logging/Logger;

.field static final b:Z

.field public static final c:Ljava/nio/ByteOrder;

.field static final d:I

.field static final e:Lcom/chartboost/sdk/impl/cy;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "com.mongodb"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/bt;->a:Ljava/util/logging/Logger;

    const-string v1, "DEBUG.MONGO"

    invoke-static {v1}, Ljava/lang/Boolean;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/chartboost/sdk/impl/bt;->b:Z

    invoke-virtual {v0}, Ljava/util/logging/Logger;->getLevel()Ljava/util/logging/Level;

    move-result-object v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    sget-object v1, Ljava/util/logging/Level;->ALL:Ljava/util/logging/Level;

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    :goto_0
    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->setLevel(Ljava/util/logging/Level;)V

    :cond_1
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    sput-object v0, Lcom/chartboost/sdk/impl/bt;->c:Ljava/nio/ByteOrder;

    const-string v0, "MONGO.POOLSIZE"

    const-string v1, "10"

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/chartboost/sdk/impl/bt;->d:I

    new-instance v0, Lcom/chartboost/sdk/impl/cy;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1, v1}, Lcom/chartboost/sdk/impl/cy;-><init>(III)V

    sput-object v0, Lcom/chartboost/sdk/impl/bt;->e:Lcom/chartboost/sdk/impl/cy;

    return-void
.end method
