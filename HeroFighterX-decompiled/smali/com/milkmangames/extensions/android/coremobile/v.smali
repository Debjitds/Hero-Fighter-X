.class final Lcom/milkmangames/extensions/android/coremobile/v;
.super Lcom/milkmangames/extensions/android/coremobile/ag;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/v;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0, p1}, Lcom/milkmangames/extensions/android/coremobile/ag;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    return-void
.end method


# virtual methods
.method protected final a([Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/v;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Lcom/adobe/fre/FREObject;->getAsBool()Z

    move-result p1

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Z)V

    const/4 p1, 0x0

    return-object p1
.end method
