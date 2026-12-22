.class public Lcom/google/android/gms/internal/du;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final gs:Landroid/app/Activity;

.field private final mIntent:Landroid/content/Intent;

.field private final oZ:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/content/Intent;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/du;->gs:Landroid/app/Activity;

    iput-object p2, p0, Lcom/google/android/gms/internal/du;->mIntent:Landroid/content/Intent;

    iput p3, p0, Lcom/google/android/gms/internal/du;->oZ:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    :try_start_0
    iget-object p2, p0, Lcom/google/android/gms/internal/du;->mIntent:Landroid/content/Intent;

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/du;->gs:Landroid/app/Activity;

    iget v1, p0, Lcom/google/android/gms/internal/du;->oZ:I

    invoke-virtual {v0, p2, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string p1, "SettingsRedirect"

    const-string p2, "Can\'t redirect to app settings for Google Play services"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
