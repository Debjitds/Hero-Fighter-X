.class public Lcom/jirbo/airadc/AirADC;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/adobe/fre/FREExtension;


# static fields
.field private static final EXT_NAME:Ljava/lang/String; = "AirADC"


# instance fields
.field private context:Lcom/adobe/fre/FREContext;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createContext(Ljava/lang/String;)Lcom/adobe/fre/FREContext;
    .locals 1

    iget-object p1, p0, Lcom/jirbo/airadc/AirADC;->context:Lcom/adobe/fre/FREContext;

    if-nez p1, :cond_0

    new-instance p1, Lcom/jirbo/airadc/AirADCContext;

    const-string v0, "AirADC"

    invoke-direct {p1, v0}, Lcom/jirbo/airadc/AirADCContext;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jirbo/airadc/AirADC;->context:Lcom/adobe/fre/FREContext;

    :cond_0
    iget-object p1, p0, Lcom/jirbo/airadc/AirADC;->context:Lcom/adobe/fre/FREContext;

    return-object p1
.end method

.method public dispose()V
    .locals 0

    return-void
.end method

.method public initialize()V
    .locals 0

    return-void
.end method
