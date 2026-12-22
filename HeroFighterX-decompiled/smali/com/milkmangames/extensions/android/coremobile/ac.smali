.class final Lcom/milkmangames/extensions/android/coremobile/ac;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/aj;

.field final synthetic b:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/aj;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ac;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    iput-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/ac;->a:Lcom/milkmangames/extensions/android/coremobile/aj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ac;->a:Lcom/milkmangames/extensions/android/coremobile/aj;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/milkmangames/extensions/android/coremobile/aj;->a(Z)V

    return-void
.end method
