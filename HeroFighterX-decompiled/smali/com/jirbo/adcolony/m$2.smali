.class Lcom/jirbo/adcolony/m$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaScannerConnection$OnScanCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jirbo/adcolony/m;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/jirbo/adcolony/m;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/m;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/m$2;->a:Lcom/jirbo/adcolony/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 1

    iget-object p1, p0, Lcom/jirbo/adcolony/m$2;->a:Lcom/jirbo/adcolony/m;

    iget-object p1, p1, Lcom/jirbo/adcolony/m;->b:Landroid/app/Activity;

    const-string p2, "Screenshot saved to Gallery!"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
