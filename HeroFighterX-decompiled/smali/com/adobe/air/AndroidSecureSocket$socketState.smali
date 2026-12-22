.class final enum Lcom/adobe/air/AndroidSecureSocket$socketState;
.super Ljava/lang/Enum;
.source "AndroidSecureSocket.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adobe/air/AndroidSecureSocket;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "socketState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/adobe/air/AndroidSecureSocket$socketState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/adobe/air/AndroidSecureSocket$socketState;

.field public static final enum kCertificateCheck:Lcom/adobe/air/AndroidSecureSocket$socketState;

.field public static final enum kConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

.field public static final enum kConnecting:Lcom/adobe/air/AndroidSecureSocket$socketState;

.field public static final enum kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

.field public static final enum kNumStates:Lcom/adobe/air/AndroidSecureSocket$socketState;

.field public static final enum kResolving:Lcom/adobe/air/AndroidSecureSocket$socketState;


# direct methods
.method private static synthetic $values()[Lcom/adobe/air/AndroidSecureSocket$socketState;
    .locals 3

    const/4 v0, 0x6

    .line 49
    new-array v0, v0, [Lcom/adobe/air/AndroidSecureSocket$socketState;

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kResolving:Lcom/adobe/air/AndroidSecureSocket$socketState;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnecting:Lcom/adobe/air/AndroidSecureSocket$socketState;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kCertificateCheck:Lcom/adobe/air/AndroidSecureSocket$socketState;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNumStates:Lcom/adobe/air/AndroidSecureSocket$socketState;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 50
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    const-string v1, "kNotConnected"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$socketState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNotConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 51
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    const-string v1, "kResolving"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$socketState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kResolving:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 52
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    const-string v1, "kConnecting"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$socketState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnecting:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 53
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    const-string v1, "kConnected"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$socketState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kConnected:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 54
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    const-string v1, "kCertificateCheck"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$socketState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kCertificateCheck:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 55
    new-instance v0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    const-string v1, "kNumStates"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/adobe/air/AndroidSecureSocket$socketState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->kNumStates:Lcom/adobe/air/AndroidSecureSocket$socketState;

    .line 49
    invoke-static {}, Lcom/adobe/air/AndroidSecureSocket$socketState;->$values()[Lcom/adobe/air/AndroidSecureSocket$socketState;

    move-result-object v0

    sput-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->$VALUES:[Lcom/adobe/air/AndroidSecureSocket$socketState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 49
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/adobe/air/AndroidSecureSocket$socketState;
    .locals 1

    .line 49
    const-class v0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/adobe/air/AndroidSecureSocket$socketState;

    return-object p0
.end method

.method public static values()[Lcom/adobe/air/AndroidSecureSocket$socketState;
    .locals 1

    .line 49
    sget-object v0, Lcom/adobe/air/AndroidSecureSocket$socketState;->$VALUES:[Lcom/adobe/air/AndroidSecureSocket$socketState;

    invoke-virtual {v0}, [Lcom/adobe/air/AndroidSecureSocket$socketState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/adobe/air/AndroidSecureSocket$socketState;

    return-object v0
.end method
