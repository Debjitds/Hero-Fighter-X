.class final Lcom/google/android/gms/wallet/Wallet$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/Api$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/wallet/Wallet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/Api$b<",
        "Lcom/google/android/gms/internal/iu;",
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

    invoke-virtual/range {p0 .. p5}, Lcom/google/android/gms/wallet/Wallet$1;->h(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/internal/iu;

    move-result-object p1

    return-object p1
.end method

.method public getPriority()I
    .locals 1

    const v0, 0x7fffffff

    return v0
.end method

.method public h(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/internal/iu;
    .locals 9

    instance-of v0, p1, Landroid/app/Activity;

    const-string v1, "An Activity must be used for Wallet APIs"

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/eg;->b(ZLjava/lang/Object;)V

    move-object v3, p1

    check-cast v3, Landroid/app/Activity;

    if-eqz p3, :cond_1

    instance-of p1, p3, Lcom/google/android/gms/wallet/Wallet$WalletOptions;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    const-string v0, "WalletOptions must be used for Wallet APIs"

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/eg;->b(ZLjava/lang/Object;)V

    if-eqz p3, :cond_2

    check-cast p3, Lcom/google/android/gms/wallet/Wallet$WalletOptions;

    goto :goto_2

    :cond_2
    new-instance p3, Lcom/google/android/gms/wallet/Wallet$WalletOptions;

    const/4 p1, 0x0

    invoke-direct {p3, p1}, Lcom/google/android/gms/wallet/Wallet$WalletOptions;-><init>(Lcom/google/android/gms/wallet/Wallet$1;)V

    :goto_2
    new-instance v2, Lcom/google/android/gms/internal/iu;

    iget v6, p3, Lcom/google/android/gms/wallet/Wallet$WalletOptions;->environment:I

    invoke-virtual {p2}, Lcom/google/android/gms/internal/dt;->getAccountName()Ljava/lang/String;

    move-result-object v7

    iget v8, p3, Lcom/google/android/gms/wallet/Wallet$WalletOptions;->theme:I

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v2 .. v8}, Lcom/google/android/gms/internal/iu;-><init>(Landroid/app/Activity;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;ILjava/lang/String;I)V

    return-object v2
.end method
