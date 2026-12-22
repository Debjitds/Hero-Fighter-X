.class final Lcom/milkmangames/extensions/android/coremobile/ae;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/ah;

.field final synthetic b:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/ah;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/ae;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    iput-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/ae;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "On Click"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/ae;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p2, v1, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {v0, p2}, Lcom/milkmangames/extensions/android/coremobile/ah;->a(Z)V

    iget-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/ae;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    iget-object p2, p2, Lcom/milkmangames/extensions/android/coremobile/ah;->a:Landroid/widget/EditText;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/ae;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-virtual {p2}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p2

    const-string v0, "input_method"

    invoke-virtual {p2, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/inputmethod/InputMethodManager;

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/ae;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    iget-object v0, v0, Lcom/milkmangames/extensions/android/coremobile/ah;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p2, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
