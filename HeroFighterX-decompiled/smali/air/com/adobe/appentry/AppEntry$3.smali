.class Lair/com/adobe/appentry/AppEntry$3;
.super Ljava/lang/Object;
.source "AppEntry.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lair/com/adobe/appentry/AppEntry;->launchAIRService()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lair/com/adobe/appentry/AppEntry;


# direct methods
.method constructor <init>(Lair/com/adobe/appentry/AppEntry;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lair/com/adobe/appentry/AppEntry$3;->this$0:Lair/com/adobe/appentry/AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 258
    iget-object p1, p0, Lair/com/adobe/appentry/AppEntry$3;->this$0:Lair/com/adobe/appentry/AppEntry;

    invoke-virtual {p1, p0}, Lair/com/adobe/appentry/AppEntry;->unbindService(Landroid/content/ServiceConnection;)V

    .line 261
    iget-object p1, p0, Lair/com/adobe/appentry/AppEntry$3;->this$0:Lair/com/adobe/appentry/AppEntry;

    invoke-static {p1}, Lair/com/adobe/appentry/AppEntry;->access$200(Lair/com/adobe/appentry/AppEntry;)V

    .line 262
    iget-object p1, p0, Lair/com/adobe/appentry/AppEntry$3;->this$0:Lair/com/adobe/appentry/AppEntry;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lair/com/adobe/appentry/AppEntry;->access$300(Lair/com/adobe/appentry/AppEntry;Z)V

    .line 264
    invoke-static {}, Lair/com/adobe/appentry/AppEntry;->access$400()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 266
    iget-object p1, p0, Lair/com/adobe/appentry/AppEntry$3;->this$0:Lair/com/adobe/appentry/AppEntry;

    invoke-static {p1}, Lair/com/adobe/appentry/AppEntry;->access$500(Lair/com/adobe/appentry/AppEntry;)V

    return-void

    .line 271
    :cond_0
    invoke-static {}, Lair/com/adobe/appentry/AppEntry;->access$600()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
