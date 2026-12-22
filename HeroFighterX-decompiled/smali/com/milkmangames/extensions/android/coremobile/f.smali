.class final Lcom/milkmangames/extensions/android/coremobile/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/ah;

.field final synthetic b:Landroid/app/AlertDialog;

.field final synthetic c:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/ah;Landroid/app/AlertDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/f;->c:Lcom/milkmangames/extensions/android/coremobile/c;

    iput-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/f;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    iput-object p3, p0, Lcom/milkmangames/extensions/android/coremobile/f;->b:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    sget-object p1, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string p2, "Editor action finish"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/f;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/milkmangames/extensions/android/coremobile/ah;->a(Z)V

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/f;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    iget-object p1, p1, Lcom/milkmangames/extensions/android/coremobile/ah;->a:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/f;->c:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-virtual {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const-string p3, "input_method"

    invoke-virtual {p1, p3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object p3, p0, Lcom/milkmangames/extensions/android/coremobile/f;->a:Lcom/milkmangames/extensions/android/coremobile/ah;

    iget-object p3, p3, Lcom/milkmangames/extensions/android/coremobile/ah;->a:Landroid/widget/EditText;

    invoke-virtual {p3}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p3

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/f;->b:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return p2
.end method
