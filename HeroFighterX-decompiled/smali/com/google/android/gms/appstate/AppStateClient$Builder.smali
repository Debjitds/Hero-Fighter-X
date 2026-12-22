.class public final Lcom/google/android/gms/appstate/AppStateClient$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/appstate/AppStateClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final jC:[Ljava/lang/String;


# instance fields
.field private jD:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

.field private jE:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

.field private jF:[Ljava/lang/String;

.field private jG:Ljava/lang/String;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "https://www.googleapis.com/auth/appstate"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jC:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jD:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iput-object p3, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jE:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    sget-object p1, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jC:[Ljava/lang/String;

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jF:[Ljava/lang/String;

    const-string p1, "<<default account>>"

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public create()Lcom/google/android/gms/appstate/AppStateClient;
    .locals 7

    new-instance v0, Lcom/google/android/gms/appstate/AppStateClient;

    iget-object v1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jD:Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;

    iget-object v3, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jE:Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;

    iget-object v4, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jG:Ljava/lang/String;

    iget-object v5, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jF:[Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/appstate/AppStateClient;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;Ljava/lang/String;[Ljava/lang/String;Lcom/google/android/gms/appstate/AppStateClient$1;)V

    return-object v0
.end method

.method public setAccountName(Ljava/lang/String;)Lcom/google/android/gms/appstate/AppStateClient$Builder;
    .locals 0

    invoke-static {p1}, Lcom/google/android/gms/internal/eg;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jG:Ljava/lang/String;

    return-object p0
.end method

.method public varargs setScopes([Ljava/lang/String;)Lcom/google/android/gms/appstate/AppStateClient$Builder;
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/appstate/AppStateClient$Builder;->jF:[Ljava/lang/String;

    return-object p0
.end method
