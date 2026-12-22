.class final Lcom/milkmangames/extensions/android/coremobile/d;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:Landroid/app/NotificationManager;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/NotificationManager;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/d;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/d;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/milkmangames/extensions/android/coremobile/d;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/milkmangames/extensions/android/coremobile/d;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/milkmangames/extensions/android/coremobile/d;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/milkmangames/extensions/android/coremobile/d;->f:Ljava/lang/String;

    iput-object p7, p0, Lcom/milkmangames/extensions/android/coremobile/d;->g:Landroid/app/NotificationManager;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/d;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/coremobile/d;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/milkmangames/extensions/android/coremobile/d;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/milkmangames/extensions/android/coremobile/d;->d:Ljava/lang/String;

    iget-object v4, p0, Lcom/milkmangames/extensions/android/coremobile/d;->e:Ljava/lang/String;

    iget-object v5, p0, Lcom/milkmangames/extensions/android/coremobile/d;->f:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/d;->g:Landroid/app/NotificationManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    const/4 p1, 0x0

    return-object p1
.end method
