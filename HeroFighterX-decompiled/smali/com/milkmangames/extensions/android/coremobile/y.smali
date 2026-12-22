.class final Lcom/milkmangames/extensions/android/coremobile/y;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/aj;

.field final synthetic b:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;Lcom/milkmangames/extensions/android/coremobile/aj;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/y;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    iput-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/y;->a:Lcom/milkmangames/extensions/android/coremobile/aj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/y;->a:Lcom/milkmangames/extensions/android/coremobile/aj;

    iput p2, p1, Lcom/milkmangames/extensions/android/coremobile/aj;->c:I

    return-void
.end method
