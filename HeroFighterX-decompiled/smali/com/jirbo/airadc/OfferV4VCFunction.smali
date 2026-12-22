.class Lcom/jirbo/airadc/OfferV4VCFunction;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/adobe/fre/FREFunction;


# static fields
.field public static final KEY:Ljava/lang/String; = "offer_v4vc_function"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lcom/adobe/fre/FREContext;[Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 3

    check-cast p1, Lcom/jirbo/airadc/AirADCContext;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "OfferV4VC"

    const-string v1, "AdColonyANE"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-boolean v0, p1, Lcom/jirbo/airadc/AirADCContext;->configured:Z

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v2}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;

    move-result-object p1

    return-object p1

    :cond_0
    aget-object v0, p2, v2

    invoke-virtual {v0}, Lcom/adobe/fre/FREObject;->getAsBool()Z

    move-result v0

    const/4 v2, 0x1

    aget-object p2, p2, v2

    invoke-virtual {p2}, Lcom/adobe/fre/FREObject;->getAsString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    new-instance v2, Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-direct {v2, p2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withConfirmationDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object p2

    invoke-virtual {p2, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withResultsDialog(Z)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object p2

    iget-object v0, p1, Lcom/jirbo/airadc/AirADCContext;->listener:Lcom/jirbo/airadc/ADCListener;

    invoke-virtual {p2, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object p2

    :goto_0
    invoke-virtual {p2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->show()V

    goto :goto_1

    :cond_1
    new-instance p2, Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-direct {p2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;-><init>()V

    invoke-virtual {p2}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withConfirmationDialog()Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object p2

    invoke-virtual {p2, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withResultsDialog(Z)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object p2

    iget-object v0, p1, Lcom/jirbo/airadc/AirADCContext;->listener:Lcom/jirbo/airadc/ADCListener;

    invoke-virtual {p2, v0}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyV4VCAd;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method
