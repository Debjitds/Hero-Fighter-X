.class public Lcom/jirbo/adcolony/AdColonyVideoAd;
.super Lcom/jirbo/adcolony/AdColonyInterstitialAd;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyInterstitialAd;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/AdColonyVideoAd;->withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyVideoAd;

    move-result-object p1

    return-object p1
.end method

.method public withListener(Lcom/jirbo/adcolony/AdColonyAdListener;)Lcom/jirbo/adcolony/AdColonyVideoAd;
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyVideoAd;->v:Lcom/jirbo/adcolony/AdColonyAdListener;

    return-object p0
.end method
