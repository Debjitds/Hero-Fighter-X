.class final enum Lcom/adobe/air/AndroidSecureSocket$certErr_action;
.super Ljava/lang/Enum;
.source "AndroidSecureSocket.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adobe/air/AndroidSecureSocket;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "certErr_action"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/adobe/air/AndroidSecureSocket$certErr_action;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/adobe/air/AndroidSecureSocket$certErr_action;

.field public static final enum kAskUser:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

.field public static final enum kClose:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

.field public static final enum kProceed:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

.field public static final enum kWaiting:Lcom/adobe/air/AndroidSecureSocket$certErr_action;


# direct methods
.method private static synthetic $values()[Lcom/adobe/air/AndroidSecureSocket$certErr_action;
    .locals 3

    const/4 v0, 0x4

    .line 58
    new-array v0, v0, [Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kAskUser:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kClose:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kProceed:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kWaiting:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 59
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const-string v1, "kAskUser"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$certErr_action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kAskUser:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    .line 60
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const-string v1, "kClose"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$certErr_action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kClose:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    .line 61
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const-string v1, "kProceed"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$certErr_action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kProceed:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    .line 62
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    const-string v1, "kWaiting"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$certErr_action;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->kWaiting:Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    .line 58
    invoke-static {}, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->$values()[Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    move-result-object v0

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->$VALUES:[Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/adobe/air/AndroidSecureSocket$certErr_action;
    .locals 1

    .line 58
    const-class v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    return-object p0
.end method

.method public static values()[Lcom/adobe/air/AndroidSecureSocket$certErr_action;
    .locals 1

    .line 58
    sget-object v0, Lcom/adobe/air/AndroidSecureSocket$certErr_action;->$VALUES:[Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    invoke-virtual {v0}, [Lcom/adobe/air/AndroidSecureSocket$certErr_action;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/adobe/air/AndroidSecureSocket$certErr_action;

    return-object v0
.end method
