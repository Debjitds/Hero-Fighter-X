.class final Lcom/google/android/gms/internal/iu$a;
.super Lcom/google/android/gms/internal/it$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/iu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation


# instance fields
.field final synthetic Hl:Lcom/google/android/gms/internal/iu;

.field private final oZ:I


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/iu;I)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/iu$a;->Hl:Lcom/google/android/gms/internal/iu;

    invoke-direct {p0}, Lcom/google/android/gms/internal/it$a;-><init>()V

    iput p2, p0, Lcom/google/android/gms/internal/iu$a;->oZ:I

    return-void
.end method


# virtual methods
.method public a(ILcom/google/android/gms/wallet/FullWallet;Landroid/os/Bundle;)V
    .locals 3

    if-eqz p3, :cond_0

    const-string v0, "com.google.android.gms.wallet.EXTRA_PENDING_INTENT"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Landroid/app/PendingIntent;

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v0, p1, p3}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result p3

    const-string v1, "WalletClientImpl"

    if-eqz p3, :cond_1

    :try_start_0
    iget-object p1, p0, Lcom/google/android/gms/internal/iu$a;->Hl:Lcom/google/android/gms/internal/iu;

    invoke-static {p1}, Lcom/google/android/gms/internal/iu;->b(Lcom/google/android/gms/internal/iu;)Landroid/app/Activity;

    move-result-object p1

    iget p2, p0, Lcom/google/android/gms/internal/iu$a;->oZ:I

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/common/ConnectionResult;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "Exception starting pending intent"

    :goto_1
    invoke-static {v1, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result p3

    if-eqz p3, :cond_2

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p3, "com.google.android.gms.wallet.EXTRA_FULL_WALLET"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p2, -0x1

    goto :goto_3

    :cond_2
    const/16 p2, 0x198

    if-ne p1, p2, :cond_3

    const/4 p2, 0x0

    goto :goto_2

    :cond_3
    const/4 p2, 0x1

    :goto_2
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.google.android.gms.wallet.EXTRA_ERROR_CODE"

    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-object p1, p3

    :goto_3
    iget-object p3, p0, Lcom/google/android/gms/internal/iu$a;->Hl:Lcom/google/android/gms/internal/iu;

    invoke-static {p3}, Lcom/google/android/gms/internal/iu;->b(Lcom/google/android/gms/internal/iu;)Landroid/app/Activity;

    move-result-object p3

    iget v0, p0, Lcom/google/android/gms/internal/iu$a;->oZ:I

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p3, v0, p1, v2}, Landroid/app/Activity;->createPendingResult(ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    if-nez p1, :cond_4

    const-string p1, "Null pending result returned for onFullWalletLoaded"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    :try_start_1
    invoke-virtual {p1, p2}, Landroid/app/PendingIntent;->send(I)V
    :try_end_1
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception p1

    const-string p2, "Exception setting pending result"

    goto :goto_1

    :goto_4
    return-void
.end method

.method public a(ILcom/google/android/gms/wallet/MaskedWallet;Landroid/os/Bundle;)V
    .locals 3

    if-eqz p3, :cond_0

    const-string v0, "com.google.android.gms.wallet.EXTRA_PENDING_INTENT"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Landroid/app/PendingIntent;

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v0, p1, p3}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result p3

    const-string v1, "WalletClientImpl"

    if-eqz p3, :cond_1

    :try_start_0
    iget-object p1, p0, Lcom/google/android/gms/internal/iu$a;->Hl:Lcom/google/android/gms/internal/iu;

    invoke-static {p1}, Lcom/google/android/gms/internal/iu;->b(Lcom/google/android/gms/internal/iu;)Landroid/app/Activity;

    move-result-object p1

    iget p2, p0, Lcom/google/android/gms/internal/iu$a;->oZ:I

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/common/ConnectionResult;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "Exception starting pending intent"

    :goto_1
    invoke-static {v1, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result p3

    if-eqz p3, :cond_2

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p3, "com.google.android.gms.wallet.EXTRA_MASKED_WALLET"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p2, -0x1

    goto :goto_3

    :cond_2
    const/16 p2, 0x198

    if-ne p1, p2, :cond_3

    const/4 p2, 0x0

    goto :goto_2

    :cond_3
    const/4 p2, 0x1

    :goto_2
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.google.android.gms.wallet.EXTRA_ERROR_CODE"

    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-object p1, p3

    :goto_3
    iget-object p3, p0, Lcom/google/android/gms/internal/iu$a;->Hl:Lcom/google/android/gms/internal/iu;

    invoke-static {p3}, Lcom/google/android/gms/internal/iu;->b(Lcom/google/android/gms/internal/iu;)Landroid/app/Activity;

    move-result-object p3

    iget v0, p0, Lcom/google/android/gms/internal/iu$a;->oZ:I

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p3, v0, p1, v2}, Landroid/app/Activity;->createPendingResult(ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    if-nez p1, :cond_4

    const-string p1, "Null pending result returned for onMaskedWalletLoaded"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    :try_start_1
    invoke-virtual {p1, p2}, Landroid/app/PendingIntent;->send(I)V
    :try_end_1
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception p1

    const-string p2, "Exception setting pending result"

    goto :goto_1

    :goto_4
    return-void
.end method

.method public a(IZLandroid/os/Bundle;)V
    .locals 1

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p3, "com.google.android.gm.wallet.EXTRA_IS_USER_PREAUTHORIZED"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object p2, p0, Lcom/google/android/gms/internal/iu$a;->Hl:Lcom/google/android/gms/internal/iu;

    invoke-static {p2}, Lcom/google/android/gms/internal/iu;->b(Lcom/google/android/gms/internal/iu;)Landroid/app/Activity;

    move-result-object p2

    iget p3, p0, Lcom/google/android/gms/internal/iu$a;->oZ:I

    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p2, p3, p1, v0}, Landroid/app/Activity;->createPendingResult(ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    const-string p2, "WalletClientImpl"

    if-nez p1, :cond_0

    const-string p1, "Null pending result returned for onPreAuthorizationDetermined"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 p3, -0x1

    :try_start_0
    invoke-virtual {p1, p3}, Landroid/app/PendingIntent;->send(I)V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p3, "Exception setting pending result"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
