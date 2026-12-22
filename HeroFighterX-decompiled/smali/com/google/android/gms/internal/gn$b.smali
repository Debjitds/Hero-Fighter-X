.class final Lcom/google/android/gms/internal/gn$b;
.super Lcom/google/android/gms/internal/gk$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/gn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation


# instance fields
.field private ya:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

.field private yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

.field private yc:Lcom/google/android/gms/internal/gn;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;Lcom/google/android/gms/internal/gn;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/gk$a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->ya:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    iput-object p2, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;Lcom/google/android/gms/internal/gn;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/gk$a;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->ya:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object p2, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    return-void
.end method


# virtual methods
.method public onAddGeofencesResult(I[Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    if-nez v0, :cond_0

    const-string p1, "LocationClientImpl"

    const-string p2, "onAddGeofenceResult called multiple times"

    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v1, Lcom/google/android/gms/internal/gn$a;

    iget-object v2, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lcom/google/android/gms/internal/gn$b;->ya:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/google/android/gms/internal/gn$a;-><init>(Lcom/google/android/gms/internal/gn;Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;I[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/gn;->a(Lcom/google/android/gms/internal/dw$b;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->ya:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    return-void
.end method

.method public onRemoveGeofencesByPendingIntentResult(ILandroid/app/PendingIntent;)V
    .locals 7

    iget-object v0, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    if-nez v0, :cond_0

    const-string p1, "LocationClientImpl"

    const-string p2, "onRemoveGeofencesByPendingIntentResult called multiple times"

    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v1, Lcom/google/android/gms/internal/gn$d;

    iget-object v2, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/google/android/gms/internal/gn$b;->yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/gn$d;-><init>(Lcom/google/android/gms/internal/gn;ILcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;ILandroid/app/PendingIntent;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/gn;->a(Lcom/google/android/gms/internal/dw$b;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->ya:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    return-void
.end method

.method public onRemoveGeofencesByRequestIdsResult(I[Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    if-nez v0, :cond_0

    const-string p1, "LocationClientImpl"

    const-string p2, "onRemoveGeofencesByRequestIdsResult called multiple times"

    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    new-instance v1, Lcom/google/android/gms/internal/gn$d;

    iget-object v2, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/google/android/gms/internal/gn$b;->yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/gn$d;-><init>(Lcom/google/android/gms/internal/gn;ILcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;I[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/gn;->a(Lcom/google/android/gms/internal/dw$b;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yc:Lcom/google/android/gms/internal/gn;

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->ya:Lcom/google/android/gms/location/LocationClient$OnAddGeofencesResultListener;

    iput-object p1, p0, Lcom/google/android/gms/internal/gn$b;->yb:Lcom/google/android/gms/location/LocationClient$OnRemoveGeofencesResultListener;

    return-void
.end method
