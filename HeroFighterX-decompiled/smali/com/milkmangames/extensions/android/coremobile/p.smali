.class final Lcom/milkmangames/extensions/android/coremobile/p;
.super Lcom/milkmangames/extensions/android/coremobile/ag;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/p;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0, p1}, Lcom/milkmangames/extensions/android/coremobile/ag;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    return-void
.end method


# virtual methods
.method protected final a([Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 0

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/p;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->i(Lcom/milkmangames/extensions/android/coremobile/c;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/adobe/fre/FREObject;->newObject(Ljava/lang/String;)Lcom/adobe/fre/FREObject;

    move-result-object p1

    return-object p1
.end method
