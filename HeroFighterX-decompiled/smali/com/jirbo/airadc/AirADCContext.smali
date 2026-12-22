.class public Lcom/jirbo/airadc/AirADCContext;
.super Lcom/adobe/fre/FREContext;


# static fields
.field private static final CTX_NAME:Ljava/lang/String; = "AirADCContext"


# instance fields
.field configured:Z

.field listener:Lcom/jirbo/airadc/ADCListener;

.field final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/adobe/fre/FREContext;-><init>()V

    const-string p1, "AdColonyANE"

    iput-object p1, p0, Lcom/jirbo/airadc/AirADCContext;->tag:Ljava/lang/String;

    const-string v0, "Creating ANE context"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Lcom/jirbo/airadc/ADCListener;

    invoke-direct {p1, p0}, Lcom/jirbo/airadc/ADCListener;-><init>(Lcom/jirbo/airadc/AirADCContext;)V

    iput-object p1, p0, Lcom/jirbo/airadc/AirADCContext;->listener:Lcom/jirbo/airadc/ADCListener;

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 2

    const-string v0, "AdColonyANE"

    const-string v1, "Disposing ANE context"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getFunctions()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/adobe/fre/FREFunction;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Lcom/jirbo/airadc/ConfigureFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/ConfigureFunction;-><init>()V

    const-string v2, "configure"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/IsVideoAvailableFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/IsVideoAvailableFunction;-><init>()V

    const-string v2, "is_video_available_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/IsV4VCAvailableFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/IsV4VCAvailableFunction;-><init>()V

    const-string v2, "is_v4vc_available_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/GetDeviceIDFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/GetDeviceIDFunction;-><init>()V

    const-string v2, "get_device_id_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/GetRewardAmountFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/GetRewardAmountFunction;-><init>()V

    const-string v2, "get_v4vc_amount_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/GetRewardNameFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/GetRewardNameFunction;-><init>()V

    const-string v2, "get_v4vc_name_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/ShowVideoFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/ShowVideoFunction;-><init>()V

    const-string v2, "show_video_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/ShowV4VCFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/ShowV4VCFunction;-><init>()V

    const-string v2, "show_v4vc_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/OfferV4VCFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/OfferV4VCFunction;-><init>()V

    const-string v2, "offer_v4vc_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/SetCustomIDFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/SetCustomIDFunction;-><init>()V

    const-string v2, "set_custom_id_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/GetCustomIDFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/GetCustomIDFunction;-><init>()V

    const-string v2, "get_custom_id_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/StatusForZoneFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/StatusForZoneFunction;-><init>()V

    const-string v2, "status_for_zone_function"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/jirbo/airadc/CancelVideoFunction;

    invoke-direct {v1}, Lcom/jirbo/airadc/CancelVideoFunction;-><init>()V

    const-string v2, "cancel_videofunction"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .locals 1

    const-string v0, "AdColonyANE"

    return-object v0
.end method
