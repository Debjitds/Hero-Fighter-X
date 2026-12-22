.class public final Lcom/google/android/gms/internal/r;
.super Lcom/google/android/gms/internal/ac$a;

# interfaces
.implements Lcom/google/android/gms/internal/al;
.implements Lcom/google/android/gms/internal/av;
.implements Lcom/google/android/gms/internal/bn;
.implements Lcom/google/android/gms/internal/bq;
.implements Lcom/google/android/gms/internal/bu$a;
.implements Lcom/google/android/gms/internal/q;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/r$a;
    }
.end annotation


# instance fields
.field private final ed:Lcom/google/android/gms/internal/bb;

.field private final ee:Lcom/google/android/gms/internal/r$a;

.field private final ef:Lcom/google/android/gms/internal/s;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/x;Ljava/lang/String;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/cu;)V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/ac$a;-><init>()V

    new-instance v0, Lcom/google/android/gms/internal/r$a;

    invoke-direct {v0, p1, p2, p3, p5}, Lcom/google/android/gms/internal/r$a;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/x;Ljava/lang/String;Lcom/google/android/gms/internal/cu;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iput-object p4, p0, Lcom/google/android/gms/internal/r;->ed:Lcom/google/android/gms/internal/bb;

    new-instance p2, Lcom/google/android/gms/internal/s;

    invoke-direct {p2, p0}, Lcom/google/android/gms/internal/s;-><init>(Lcom/google/android/gms/internal/r;)V

    iput-object p2, p0, Lcom/google/android/gms/internal/r;->ef:Lcom/google/android/gms/internal/s;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Use AdRequest.Builder.addTestDevice(\""

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/google/android/gms/internal/cs;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\") to get test ads on this device."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/google/android/gms/internal/co;->i(Landroid/content/Context;)V

    return-void
.end method

.method private I()V
    .locals 2

    const-string v0, "Ad closing."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ab;->onAdClosed()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Could not call AdListener.onAdClosed()."

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private J()V
    .locals 2

    const-string v0, "Ad leaving application."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ab;->onAdLeftApplication()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Could not call AdListener.onAdLeftApplication()."

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private K()V
    .locals 2

    const-string v0, "Ad opening."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ab;->onAdOpened()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Could not call AdListener.onAdOpened()."

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private L()V
    .locals 2

    const-string v0, "Ad finished loading."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ab;->onAdLoaded()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Could not call AdListener.onAdLoaded()."

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private M()Z
    .locals 5

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v1, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.permission.INTERNET"

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/co;->a(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    const-string v3, "Missing internet permission in AndroidManifest.xml."

    const-string v4, "Missing internet permission in AndroidManifest.xml. You must have the following declaration: <uses-permission android:name=\"android.permission.INTERNET\" />"

    invoke-static {v0, v2, v3, v4}, Lcom/google/android/gms/internal/cs;->a(Landroid/view/ViewGroup;Lcom/google/android/gms/internal/x;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    invoke-static {v2}, Lcom/google/android/gms/internal/co;->h(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    const-string v3, "Missing AdActivity with android:configChanges in AndroidManifest.xml."

    const-string v4, "Missing AdActivity with android:configChanges in AndroidManifest.xml. You must have the following declaration within the <application> element: <activity android:name=\"com.google.android.gms.ads.AdActivity\" android:configChanges=\"keyboard|keyboardHidden|orientation|screenLayout|uiMode|screenSize|smallestScreenSize\" />"

    invoke-static {v0, v2, v3, v4}, Lcom/google/android/gms/internal/cs;->a(Landroid/view/ViewGroup;Lcom/google/android/gms/internal/x;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    :cond_3
    if-nez v0, :cond_4

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v2, v2, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v2, v1}, Landroid/widget/ViewSwitcher;->setVisibility(I)V

    :cond_4
    return v0
.end method

.method private N()V
    .locals 7

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-nez v0, :cond_0

    const-string v0, "Ad state was null when trying to ping click URLs."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "Pinging click URLs."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->fK:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v1, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    iget-object v1, v1, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v2, v2, Lcom/google/android/gms/internal/cj;->fK:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/co;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-object v0, v0, Lcom/google/android/gms/internal/au;->fK:Ljava/util/List;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    iget-object v2, v0, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v3, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v4, v0, Lcom/google/android/gms/internal/r$a;->adUnitId:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-object v6, v0, Lcom/google/android/gms/internal/au;->fK:Ljava/util/List;

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/az;->a(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/internal/cj;Ljava/lang/String;ZLjava/util/List;)V

    :cond_2
    return-void
.end method

.method private O()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->destroy()V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    :cond_0
    return-void
.end method

.method private a(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to load ad: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ab;->onAdFailedToLoad(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "Could not call AdListener.onAdFailedToLoad()."

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private b(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v1, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v1, p1, v0}, Landroid/widget/ViewSwitcher;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private b(Z)V
    .locals 13

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-nez v0, :cond_0

    const-string p1, "Ad state was null when trying to ping impression URLs."

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "Pinging Impression URLs."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->fL:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v1, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    iget-object v1, v1, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v2, v2, Lcom/google/android/gms/internal/cj;->fL:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/co;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-object v0, v0, Lcom/google/android/gms/internal/au;->fL:Ljava/util/List;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    iget-object v2, v0, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v3, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v4, v0, Lcom/google/android/gms/internal/r$a;->adUnitId:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-object v6, v0, Lcom/google/android/gms/internal/au;->fL:Ljava/util/List;

    move v5, p1

    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/az;->a(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/internal/cj;Ljava/lang/String;ZLjava/util/List;)V

    goto :goto_0

    :cond_2
    move v5, p1

    :goto_0
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->gb:Lcom/google/android/gms/internal/at;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->gb:Lcom/google/android/gms/internal/at;

    iget-object p1, p1, Lcom/google/android/gms/internal/at;->fG:Ljava/util/List;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v7, p1, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    iget-object v8, p1, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v9, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v10, p1, Lcom/google/android/gms/internal/r$a;->adUnitId:Ljava/lang/String;

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->gb:Lcom/google/android/gms/internal/at;

    iget-object v12, p1, Lcom/google/android/gms/internal/at;->fG:Ljava/util/List;

    move v11, v5

    invoke-static/range {v7 .. v12}, Lcom/google/android/gms/internal/az;->a(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/internal/cj;Ljava/lang/String;ZLjava/util/List;)V

    :cond_3
    return-void
.end method

.method private b(Lcom/google/android/gms/internal/cj;)Z
    .locals 4

    iget-boolean v0, p1, Lcom/google/android/gms/internal/cj;->hy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->gc:Lcom/google/android/gms/internal/bc;

    invoke-interface {p1}, Lcom/google/android/gms/internal/bc;->getView()Lcom/google/android/gms/dynamic/b;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/dynamic/c;->b(Lcom/google/android/gms/dynamic/b;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->getNextView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v2, v0}, Landroid/widget/ViewSwitcher;->removeView(Landroid/view/View;)V

    :cond_0
    :try_start_1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/r;->b(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string v0, "Could not add mediation view to view hierarchy."

    :goto_0
    invoke-static {v0, p1}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1

    :catch_0
    move-exception p1

    const-string v0, "Could not get View from mediation adapter."

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->it:Lcom/google/android/gms/internal/x;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    iget-object v2, p1, Lcom/google/android/gms/internal/cj;->it:Lcom/google/android/gms/internal/x;

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/x;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->removeAllViews()V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    iget-object v2, p1, Lcom/google/android/gms/internal/cj;->it:Lcom/google/android/gms/internal/x;

    iget v2, v2, Lcom/google/android/gms/internal/x;->widthPixels:I

    invoke-virtual {v0, v2}, Landroid/widget/ViewSwitcher;->setMinimumWidth(I)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    iget-object v2, p1, Lcom/google/android/gms/internal/cj;->it:Lcom/google/android/gms/internal/x;

    iget v2, v2, Lcom/google/android/gms/internal/x;->heightPixels:I

    invoke-virtual {v0, v2}, Landroid/widget/ViewSwitcher;->setMinimumHeight(I)V

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/r;->b(Landroid/view/View;)V

    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {p1}, Landroid/widget/ViewSwitcher;->getChildCount()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_3

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {p1}, Landroid/widget/ViewSwitcher;->showNext()V

    :cond_3
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {p1}, Landroid/widget/ViewSwitcher;->getNextView()Landroid/view/View;

    move-result-object p1

    instance-of v2, p1, Lcom/google/android/gms/internal/cw;

    if-eqz v2, :cond_4

    check-cast p1, Lcom/google/android/gms/internal/cw;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v3, v3, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    invoke-virtual {p1, v2, v3}, Lcom/google/android/gms/internal/cw;->a(Landroid/content/Context;Lcom/google/android/gms/internal/x;)V

    goto :goto_2

    :cond_4
    if-eqz p1, :cond_5

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v2, p1}, Landroid/widget/ViewSwitcher;->removeView(Landroid/view/View;)V

    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->gc:Lcom/google/android/gms/internal/bc;

    if-eqz p1, :cond_6

    :try_start_2
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->gc:Lcom/google/android/gms/internal/bc;

    invoke-interface {p1}, Lcom/google/android/gms/internal/bc;->destroy()V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    const-string p1, "Could not destroy previous mediation adapter."

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    :cond_6
    :goto_3
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {p1, v1}, Landroid/widget/ViewSwitcher;->setVisibility(I)V

    return v0
.end method

.method private c(Lcom/google/android/gms/internal/v;)Lcom/google/android/gms/internal/bz$a;
    .locals 11

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v2

    goto :goto_0

    :catch_0
    nop

    move-object v7, v0

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v2, v2, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v2}, Landroid/widget/ViewSwitcher;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v2, v0}, Landroid/widget/ViewSwitcher;->getLocationOnScreen([I)V

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    iget-object v4, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v4, v4, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget-object v5, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v5, v5, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v5}, Landroid/widget/ViewSwitcher;->getWidth()I

    move-result v5

    iget-object v8, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v8, v8, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v8}, Landroid/widget/ViewSwitcher;->getHeight()I

    move-result v8

    iget-object v9, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v9, v9, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v9}, Landroid/widget/ViewSwitcher;->isShown()Z

    move-result v9

    if-eqz v9, :cond_0

    add-int v9, v2, v5

    if-lez v9, :cond_0

    add-int v9, v0, v8

    if-lez v9, :cond_0

    iget v9, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    if-gt v2, v9, :cond_0

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    if-gt v0, v4, :cond_0

    const/4 v1, 0x1

    :cond_0
    new-instance v3, Landroid/os/Bundle;

    const/4 v4, 0x5

    invoke-direct {v3, v4}, Landroid/os/Bundle;-><init>(I)V

    const-string v4, "x"

    invoke-virtual {v3, v4, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "y"

    invoke-virtual {v3, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "width"

    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "height"

    invoke-virtual {v3, v0, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "visible"

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    move-object v2, v3

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    new-instance v1, Lcom/google/android/gms/internal/bz$a;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v4, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v5, v0, Lcom/google/android/gms/internal/r$a;->adUnitId:Ljava/lang/String;

    invoke-static {}, Lcom/google/android/gms/internal/ck;->ar()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/google/android/gms/internal/ck;->iu:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v10, v0, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    move-object v3, p1

    invoke-direct/range {v1 .. v10}, Lcom/google/android/gms/internal/bz$a;-><init>(Landroid/os/Bundle;Lcom/google/android/gms/internal/v;Lcom/google/android/gms/internal/x;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageInfo;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/cu;)V

    return-object v1
.end method


# virtual methods
.method public A()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->O()V

    :cond_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->I()V

    return-void
.end method

.method public B()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/r;->b(Z)V

    :cond_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->K()V

    return-void
.end method

.method public C()V
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/r;->w()V

    return-void
.end method

.method public D()V
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/r;->A()V

    return-void
.end method

.method public E()V
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/r;->z()V

    return-void
.end method

.method public F()V
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/r;->B()V

    return-void
.end method

.method public G()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mediation adapter "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v1, v1, Lcom/google/android/gms/internal/cj;->gd:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " refreshed, but mediation adapters should never refresh."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/r;->b(Z)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->L()V

    return-void
.end method

.method public H()V
    .locals 3

    const-string v0, "recordManualImpression must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-nez v0, :cond_0

    const-string v0, "Ad state was null when trying to ping manual tracking URLs."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "Pinging manual tracking URLs."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->hA:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v1, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    iget-object v1, v1, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v2, v2, Lcom/google/android/gms/internal/cj;->hA:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/co;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method public a(Lcom/google/android/gms/internal/ab;)V
    .locals 1

    const-string v0, "setAdListener must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iput-object p1, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    return-void
.end method

.method public a(Lcom/google/android/gms/internal/ae;)V
    .locals 1

    const-string v0, "setAppEventListener must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iput-object p1, v0, Lcom/google/android/gms/internal/r$a;->eo:Lcom/google/android/gms/internal/ae;

    return-void
.end method

.method public a(Lcom/google/android/gms/internal/cj;)V
    .locals 9

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/google/android/gms/internal/r$a;->el:Lcom/google/android/gms/internal/cm;

    iget v0, p1, Lcom/google/android/gms/internal/cj;->errorCode:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    return-void

    :cond_0
    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->hr:Lcom/google/android/gms/internal/v;

    iget-object v0, v0, Lcom/google/android/gms/internal/v;->extras:Landroid/os/Bundle;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->hr:Lcom/google/android/gms/internal/v;

    iget-object v0, v0, Lcom/google/android/gms/internal/v;->extras:Landroid/os/Bundle;

    const-string v3, "_noRefresh"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v3, v3, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v3, v3, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v3, :cond_2

    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-static {v0}, Lcom/google/android/gms/internal/co;->a(Landroid/webkit/WebView;)V

    goto :goto_2

    :cond_2
    if-nez v0, :cond_5

    iget-wide v3, p1, Lcom/google/android/gms/internal/cj;->fO:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ef:Lcom/google/android/gms/internal/s;

    iget-object v3, p1, Lcom/google/android/gms/internal/cj;->hr:Lcom/google/android/gms/internal/v;

    iget-wide v4, p1, Lcom/google/android/gms/internal/cj;->fO:J

    :goto_1
    invoke-virtual {v0, v3, v4, v5}, Lcom/google/android/gms/internal/s;->a(Lcom/google/android/gms/internal/v;J)V

    goto :goto_2

    :cond_3
    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-wide v3, v0, Lcom/google/android/gms/internal/au;->fO:J

    cmp-long v0, v3, v5

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ef:Lcom/google/android/gms/internal/s;

    iget-object v3, p1, Lcom/google/android/gms/internal/cj;->hr:Lcom/google/android/gms/internal/v;

    iget-object v4, p1, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-wide v4, v4, Lcom/google/android/gms/internal/au;->fO:J

    goto :goto_1

    :cond_4
    iget-boolean v0, p1, Lcom/google/android/gms/internal/cj;->hy:Z

    if-nez v0, :cond_5

    iget v0, p1, Lcom/google/android/gms/internal/cj;->errorCode:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_5

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ef:Lcom/google/android/gms/internal/s;

    iget-object v3, p1, Lcom/google/android/gms/internal/cj;->hr:Lcom/google/android/gms/internal/v;

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/s;->d(Lcom/google/android/gms/internal/v;)V

    :cond_5
    :goto_2
    iget v0, p1, Lcom/google/android/gms/internal/cj;->errorCode:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_6

    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-object v0, v0, Lcom/google/android/gms/internal/au;->fM:Ljava/util/List;

    if-eqz v0, :cond_6

    const-string v0, "Pinging no fill URLs."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v3, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    iget-object v4, v0, Lcom/google/android/gms/internal/cu;->iJ:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v6, v0, Lcom/google/android/gms/internal/r$a;->adUnitId:Ljava/lang/String;

    iget-object v0, p1, Lcom/google/android/gms/internal/cj;->is:Lcom/google/android/gms/internal/au;

    iget-object v8, v0, Lcom/google/android/gms/internal/au;->fM:Ljava/util/List;

    const/4 v7, 0x0

    move-object v5, p1

    invoke-static/range {v3 .. v8}, Lcom/google/android/gms/internal/az;->a(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/internal/cj;Ljava/lang/String;ZLjava/util/List;)V

    goto :goto_3

    :cond_6
    move-object v5, p1

    :goto_3
    iget p1, v5, Lcom/google/android/gms/internal/cj;->errorCode:I

    const/4 v0, -0x2

    if-eq p1, v0, :cond_7

    iget p1, v5, Lcom/google/android/gms/internal/cj;->errorCode:I

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/r;->a(I)V

    return-void

    :cond_7
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean p1, p1, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez p1, :cond_8

    invoke-direct {p0, v5}, Lcom/google/android/gms/internal/r;->b(Lcom/google/android/gms/internal/cj;)Z

    move-result p1

    if-nez p1, :cond_8

    invoke-direct {p0, v2}, Lcom/google/android/gms/internal/r;->a(I)V

    return-void

    :cond_8
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->ge:Lcom/google/android/gms/internal/aw;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, p1, Lcom/google/android/gms/internal/cj;->ge:Lcom/google/android/gms/internal/aw;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/aw;->a(Lcom/google/android/gms/internal/av;)V

    :cond_9
    iget-object p1, v5, Lcom/google/android/gms/internal/cj;->ge:Lcom/google/android/gms/internal/aw;

    if-eqz p1, :cond_a

    iget-object p1, v5, Lcom/google/android/gms/internal/cj;->ge:Lcom/google/android/gms/internal/aw;

    invoke-virtual {p1, p0}, Lcom/google/android/gms/internal/aw;->a(Lcom/google/android/gms/internal/av;)V

    :cond_a
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iput-object v5, p1, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object p1, v5, Lcom/google/android/gms/internal/cj;->it:Lcom/google/android/gms/internal/x;

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v5, Lcom/google/android/gms/internal/cj;->it:Lcom/google/android/gms/internal/x;

    iput-object v0, p1, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    :cond_b
    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean p1, p1, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez p1, :cond_c

    invoke-direct {p0, v2}, Lcom/google/android/gms/internal/r;->b(Z)V

    :cond_c
    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->L()V

    return-void
.end method

.method public a(Lcom/google/android/gms/internal/x;)V
    .locals 2

    const-string v0, "setAdSize must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iput-object p1, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cw;->a(Lcom/google/android/gms/internal/x;)V

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    iget-object v1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v1, v1, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v1}, Landroid/widget/ViewSwitcher;->getNextView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ViewSwitcher;->removeView(Landroid/view/View;)V

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    iget v1, p1, Lcom/google/android/gms/internal/x;->widthPixels:I

    invoke-virtual {v0, v1}, Landroid/widget/ViewSwitcher;->setMinimumWidth(I)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    iget p1, p1, Lcom/google/android/gms/internal/x;->heightPixels:I

    invoke-virtual {v0, p1}, Landroid/widget/ViewSwitcher;->setMinimumHeight(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object p1, p1, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {p1}, Landroid/widget/ViewSwitcher;->requestLayout()V

    return-void
.end method

.method public a(Lcom/google/android/gms/internal/v;)Z
    .locals 13

    const-string v0, "loadAd must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->el:Lcom/google/android/gms/internal/cm;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const-string v0, "An ad request is already in progress. Aborting."

    :goto_0
    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return v2

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_1

    const-string v0, "An interstitial is already loading. Aborting."

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->M()Z

    move-result v0

    if-nez v0, :cond_2

    return v2

    :cond_2
    const-string v0, "Starting ad request."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ef:Lcom/google/android/gms/internal/s;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/s;->cancel()V

    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/r;->c(Lcom/google/android/gms/internal/v;)Lcom/google/android/gms/internal/bz$a;

    move-result-object v6

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v7, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v8, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v11, v0, Lcom/google/android/gms/internal/r$a;->ei:Lcom/google/android/gms/internal/h;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v12, v0, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lcom/google/android/gms/internal/cw;->a(Landroid/content/Context;Lcom/google/android/gms/internal/x;ZZLcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/cu;)Lcom/google/android/gms/internal/cw;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/android/gms/internal/cw;->aC()Lcom/google/android/gms/internal/cx;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v5, 0x1

    :goto_1
    move-object v3, p0

    move-object v4, p0

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/cx;->a(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/al;Lcom/google/android/gms/internal/bq;Z)V

    move-object v3, v7

    goto :goto_4

    :cond_3
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->getNextView()Landroid/view/View;

    move-result-object v0

    instance-of v2, v0, Lcom/google/android/gms/internal/cw;

    if-eqz v2, :cond_5

    check-cast v0, Lcom/google/android/gms/internal/cw;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v3, v3, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    invoke-virtual {v0, v2, v3}, Lcom/google/android/gms/internal/cw;->a(Landroid/content/Context;Lcom/google/android/gms/internal/x;)V

    :cond_4
    :goto_2
    move-object v7, v0

    goto :goto_3

    :cond_5
    if-eqz v0, :cond_6

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v2, v0}, Landroid/widget/ViewSwitcher;->removeView(Landroid/view/View;)V

    :cond_6
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v7, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v8, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v11, v0, Lcom/google/android/gms/internal/r$a;->ei:Lcom/google/android/gms/internal/h;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v12, v0, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lcom/google/android/gms/internal/cw;->a(Landroid/content/Context;Lcom/google/android/gms/internal/x;ZZLcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/cu;)Lcom/google/android/gms/internal/cw;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-object v2, v2, Lcom/google/android/gms/internal/x;->eH:[Lcom/google/android/gms/internal/x;

    if-nez v2, :cond_4

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/r;->b(Landroid/view/View;)V

    goto :goto_2

    :goto_3
    invoke-virtual {v7}, Lcom/google/android/gms/internal/cw;->aC()Lcom/google/android/gms/internal/cx;

    move-result-object v0

    const/4 v5, 0x0

    move-object v2, p0

    goto :goto_1

    :goto_4
    iget-object v7, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v7, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    iget-object v2, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v2, v2, Lcom/google/android/gms/internal/r$a;->ei:Lcom/google/android/gms/internal/h;

    iget-object v4, p0, Lcom/google/android/gms/internal/r;->ed:Lcom/google/android/gms/internal/bb;

    move-object v5, p0

    move-object v1, v6

    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/bu;->a(Landroid/content/Context;Lcom/google/android/gms/internal/bz$a;Lcom/google/android/gms/internal/h;Lcom/google/android/gms/internal/cw;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/bu$a;)Lcom/google/android/gms/internal/cm;

    move-result-object v0

    iput-object v0, v7, Lcom/google/android/gms/internal/r$a;->el:Lcom/google/android/gms/internal/cm;

    const/4 v0, 0x1

    return v0
.end method

.method public b(Lcom/google/android/gms/internal/v;)V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/co;->at()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/r;->a(Lcom/google/android/gms/internal/v;)Z

    return-void

    :cond_0
    const-string v0, "Ad is not visible. Not refreshing ad."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ef:Lcom/google/android/gms/internal/s;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/s;->d(Lcom/google/android/gms/internal/v;)V

    return-void
.end method

.method public destroy()V
    .locals 2

    const-string v0, "destroy must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/google/android/gms/internal/r$a;->ek:Lcom/google/android/gms/internal/ab;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iput-object v1, v0, Lcom/google/android/gms/internal/r$a;->eo:Lcom/google/android/gms/internal/ae;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ef:Lcom/google/android/gms/internal/s;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/s;->cancel()V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/r;->stopLoading()V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->removeAllViews()V

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->destroy()V

    :cond_1
    return-void
.end method

.method public isReady()Z
    .locals 1

    const-string v0, "isLoaded must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->el:Lcom/google/android/gms/internal/cm;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onAppEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eo:Lcom/google/android/gms/internal/ae;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eo:Lcom/google/android/gms/internal/ae;

    invoke-interface {v0, p1, p2}, Lcom/google/android/gms/internal/ae;->onAppEvent(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "Could not call the AppEventListener."

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public pause()V
    .locals 1

    const-string v0, "pause must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-static {v0}, Lcom/google/android/gms/internal/co;->a(Landroid/webkit/WebView;)V

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1

    const-string v0, "resume must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-static {v0}, Lcom/google/android/gms/internal/co;->b(Landroid/webkit/WebView;)V

    :cond_0
    return-void
.end method

.method public showInterstitial()V
    .locals 9

    const-string v0, "showInterstitial must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-nez v0, :cond_0

    const-string v0, "Cannot call showInterstitial on a banner ad."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-nez v0, :cond_1

    const-string v0, "The interstitial has not loaded."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->aF()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "The interstitial is already showing."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->v(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cw;->l(Z)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/cj;->hy:Z

    if-eqz v0, :cond_3

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gc:Lcom/google/android/gms/internal/bc;

    invoke-interface {v0}, Lcom/google/android/gms/internal/bc;->showInterstitial()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Could not show interstitial."

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->O()V

    return-void

    :cond_3
    new-instance v2, Lcom/google/android/gms/internal/bm;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v6, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget v7, v0, Lcom/google/android/gms/internal/cj;->orientation:I

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v8, v0, Lcom/google/android/gms/internal/r$a;->ej:Lcom/google/android/gms/internal/cu;

    move-object v4, p0

    move-object v5, p0

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/google/android/gms/internal/bm;-><init>(Lcom/google/android/gms/internal/q;Lcom/google/android/gms/internal/bn;Lcom/google/android/gms/internal/bq;Lcom/google/android/gms/internal/cw;ILcom/google/android/gms/internal/cu;)V

    iget-object v0, v3, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eh:Landroid/content/Context;

    invoke-static {v0, v2}, Lcom/google/android/gms/internal/bk;->a(Landroid/content/Context;Lcom/google/android/gms/internal/bm;)V

    return-void
.end method

.method public stopLoading()V
    .locals 2

    const-string v0, "stopLoading must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    iget-object v0, v0, Lcom/google/android/gms/internal/cj;->gJ:Lcom/google/android/gms/internal/cw;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cw;->stopLoading()V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/google/android/gms/internal/r$a;->en:Lcom/google/android/gms/internal/cj;

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->el:Lcom/google/android/gms/internal/cm;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->el:Lcom/google/android/gms/internal/cm;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cm;->cancel()V

    :cond_1
    return-void
.end method

.method public w()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->N()V

    return-void
.end method

.method public x()Lcom/google/android/gms/dynamic/b;
    .locals 1

    const-string v0, "getAdFrame must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->eg:Landroid/widget/ViewSwitcher;

    invoke-static {v0}, Lcom/google/android/gms/dynamic/c;->h(Ljava/lang/Object;)Lcom/google/android/gms/dynamic/b;

    move-result-object v0

    return-object v0
.end method

.method public y()Lcom/google/android/gms/internal/x;
    .locals 1

    const-string v0, "getAdSize must be called on the main UI thread."

    invoke-static {v0}, Lcom/google/android/gms/internal/eg;->N(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/r;->ee:Lcom/google/android/gms/internal/r$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/r$a;->em:Lcom/google/android/gms/internal/x;

    return-object v0
.end method

.method public z()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/r;->J()V

    return-void
.end method
