.class final Lcom/google/android/gms/games/Games$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Api$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/games/Games;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/Api$b<",
        "Lcom/google/android/gms/internal/fl;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic b(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/common/api/Api$a;
    .locals 0

    invoke-virtual/range {p0 .. p5}, Lcom/google/android/gms/games/Games$1;->e(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/internal/fl;

    move-result-object p1

    return-object p1
.end method

.method public e(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/internal/fl;
    .locals 15

    move-object/from16 v0, p3

    new-instance v1, Lcom/google/android/gms/games/Games$GamesOptions;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/google/android/gms/games/Games$GamesOptions;-><init>(Lcom/google/android/gms/games/Games$1;)V

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/google/android/gms/games/Games$GamesOptions;

    const-string v2, "Must provide valid GamesOptions!"

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/eg;->b(ZLjava/lang/Object;)V

    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/games/Games$GamesOptions;

    :cond_0
    new-instance v2, Lcom/google/android/gms/internal/fl;

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/gms/internal/dt;->bJ()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/gms/internal/dt;->bF()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/gms/internal/dt;->bI()[Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/gms/internal/dt;->bG()I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/gms/internal/dt;->bK()Landroid/view/View;

    move-result-object v10

    iget-boolean v11, v1, Lcom/google/android/gms/games/Games$GamesOptions;->ta:Z

    iget-boolean v12, v1, Lcom/google/android/gms/games/Games$GamesOptions;->tb:Z

    iget v13, v1, Lcom/google/android/gms/games/Games$GamesOptions;->tc:I

    iget v14, v1, Lcom/google/android/gms/games/Games$GamesOptions;->td:I

    move-object/from16 v3, p1

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v2 .. v14}, Lcom/google/android/gms/internal/fl;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;[Ljava/lang/String;ILandroid/view/View;ZZII)V

    return-object v2
.end method

.method public getPriority()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
