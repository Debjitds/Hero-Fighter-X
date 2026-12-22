.class final Lcom/milkmangames/extensions/android/goviral/k;
.super Lcom/milkmangames/extensions/android/goviral/b$d;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/goviral/b;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/goviral/b;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/goviral/k;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-direct {p0, p1}, Lcom/milkmangames/extensions/android/goviral/b$d;-><init>(Lcom/milkmangames/extensions/android/goviral/b;)V

    return-void
.end method


# virtual methods
.method protected final a([Lcom/adobe/fre/FREObject;)Lcom/adobe/fre/FREObject;
    .locals 9

    const/4 v0, 0x0

    aget-object v0, p1, v0

    check-cast v0, Lcom/adobe/fre/FREArray;

    const/4 v1, 0x1

    aget-object v1, p1, v1

    check-cast v1, Lcom/adobe/fre/FREArray;

    const/4 v2, 0x2

    aget-object v2, p1, v2

    invoke-virtual {v2}, Lcom/adobe/fre/FREObject;->getAsString()Ljava/lang/String;

    move-result-object v4

    const/4 v2, 0x3

    aget-object v2, p1, v2

    invoke-virtual {v2}, Lcom/adobe/fre/FREObject;->getAsString()Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x4

    aget-object v2, p1, v2

    move-object v7, v2

    check-cast v7, Lcom/adobe/fre/FREBitmapData;

    const/4 v2, 0x5

    aget-object p1, p1, v2

    invoke-virtual {p1}, Lcom/adobe/fre/FREObject;->getAsString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v1}, Lcom/milkmangames/extensions/android/goviral/b;->a(Lcom/adobe/fre/FREArray;Lcom/adobe/fre/FREArray;)Landroid/os/Bundle;

    move-result-object v6

    iget-object v3, p0, Lcom/milkmangames/extensions/android/goviral/k;->a:Lcom/milkmangames/extensions/android/goviral/b;

    invoke-static/range {v3 .. v8}, Lcom/milkmangames/extensions/android/goviral/b;->a(Lcom/milkmangames/extensions/android/goviral/b;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/adobe/fre/FREBitmapData;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method
