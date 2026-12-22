.class final Lcom/milkmangames/extensions/android/coremobile/i;
.super Lcom/milkmangames/extensions/android/coremobile/ag;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/i;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0, p1}, Lcom/milkmangames/extensions/android/coremobile/ag;-><init>(Lcom/milkmangames/extensions/android/coremobile/c;)V

    return-void
.end method


# virtual methods
.method protected final a([Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 3

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/i;->b:Lcom/milkmangames/extensions/android/coremobile/c;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {p1}, Lcom/adobe/fre/FREObject;->getAsDouble()D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;D)V

    const/4 p1, 0x0

    return-object p1
.end method
