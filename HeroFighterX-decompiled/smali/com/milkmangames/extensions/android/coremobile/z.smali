.class final Lcom/milkmangames/extensions/android/coremobile/z;
.super Lcom/milkmangames/extensions/android/coremobile/ag;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/z;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0, p1}, Lcom/milkmangames/extensions/android/coremobile/ag;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    return-void
.end method


# virtual methods
.method protected final a([Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 2

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/z;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {p1}, Lcom/adobe/fre/FREObject;->getAsString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Lcom/adobe/fre/FREObject;->newObject(Z)Lcom/adobe/fre/FREObject;

    move-result-object p1

    return-object p1
.end method
