.class public final enum Lcom/jirbo/adcolony/AdColonyIAPEngagement;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jirbo/adcolony/AdColonyIAPEngagement;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTOMATIC:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

.field public static final enum END_CARD:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

.field public static final enum NONE:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

.field public static final enum OVERLAY:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

.field private static final synthetic a:[Lcom/jirbo/adcolony/AdColonyIAPEngagement;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jirbo/adcolony/AdColonyIAPEngagement;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->NONE:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    new-instance v1, Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const-string v3, "AUTOMATIC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/jirbo/adcolony/AdColonyIAPEngagement;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->AUTOMATIC:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    new-instance v3, Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const-string v5, "OVERLAY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/jirbo/adcolony/AdColonyIAPEngagement;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->OVERLAY:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    new-instance v5, Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const-string v7, "END_CARD"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/jirbo/adcolony/AdColonyIAPEngagement;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->END_CARD:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->a:[Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jirbo/adcolony/AdColonyIAPEngagement;
    .locals 1

    const-class v0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    return-object p0
.end method

.method public static values()[Lcom/jirbo/adcolony/AdColonyIAPEngagement;
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->a:[Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    invoke-virtual {v0}, [Lcom/jirbo/adcolony/AdColonyIAPEngagement;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    return-object v0
.end method
