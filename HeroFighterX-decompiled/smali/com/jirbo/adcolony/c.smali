.class Lcom/jirbo/adcolony/c;
.super Ljava/lang/Object;


# static fields
.field static c:Ljava/lang/String; = "https://androidads21.adcolony.com/configure"


# instance fields
.field A:Ljava/lang/String;

.field B:Ljava/lang/String;

.field C:Ljava/lang/String;

.field D:Ljava/lang/String;

.field E:Ljava/lang/String;

.field F:Ljava/lang/String;

.field G:Ljava/lang/String;

.field H:Ljava/lang/String;

.field I:Ljava/lang/String;

.field J:Ljava/lang/String;

.field K:Ljava/lang/String;

.field L:Ljava/lang/String;

.field M:Ljava/lang/String;

.field N:Z

.field O:Z

.field a:Lcom/jirbo/adcolony/d;

.field b:Ljava/lang/String;

.field d:I

.field e:I

.field f:Z

.field g:Z

.field h:Ljava/lang/String;

.field i:Lcom/jirbo/adcolony/ADCData$g;

.field j:Ljava/lang/String;

.field k:[Ljava/lang/String;

.field l:Lcom/jirbo/adcolony/n$ab;

.field m:Lcom/jirbo/adcolony/n$a;

.field n:D

.field o:Ljava/lang/String;

.field p:Ljava/lang/String;

.field q:Ljava/lang/String;

.field r:Ljava/lang/String;

.field s:Z

.field t:Ljava/lang/String;

.field u:Ljava/lang/String;

.field v:Ljava/lang/String;

.field w:Ljava/lang/String;

.field x:Ljava/lang/String;

.field y:Ljava/lang/String;

.field z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Lcom/jirbo/adcolony/d;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "2.2.1"

    iput-object v0, p0, Lcom/jirbo/adcolony/c;->b:Ljava/lang/String;

    const/16 v0, 0x12c

    iput v0, p0, Lcom/jirbo/adcolony/c;->d:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/c;->e:I

    iput-boolean v0, p0, Lcom/jirbo/adcolony/c;->f:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/c;->g:Z

    new-instance v1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/jirbo/adcolony/c;->n:D

    const-string v1, "android"

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->o:Ljava/lang/String;

    const-string v1, "android_native"

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->p:Ljava/lang/String;

    const-string v1, "1.0"

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->q:Ljava/lang/String;

    const-string v1, "google"

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->r:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/jirbo/adcolony/c;->s:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/jirbo/adcolony/c;->x:Ljava/lang/String;

    iput-object p1, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    return-object p2
.end method

.method a()V
    .locals 5

    :goto_0
    sget-boolean v0, Lcom/jirbo/adcolony/AdColony;->b:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/jirbo/adcolony/c;->e:I

    const/16 v1, 0x3c

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :try_start_0
    iput v0, p0, Lcom/jirbo/adcolony/c;->e:I

    const-wide/16 v0, 0x32

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/c;->e:I

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->g:Lcom/jirbo/adcolony/ah;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ah;->a()V

    sget-object v1, Lcom/jirbo/adcolony/g;->a:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->K:Ljava/lang/String;

    sget-boolean v1, Lcom/jirbo/adcolony/g;->b:Z

    iput-boolean v1, p0, Lcom/jirbo/adcolony/c;->N:Z

    invoke-static {}, Lcom/jirbo/adcolony/g;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->t:Ljava/lang/String;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->K:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    move-object v1, v2

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/jirbo/adcolony/c;->t:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/ab;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    iput-object v1, p0, Lcom/jirbo/adcolony/c;->u:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/g;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->w:Ljava/lang/String;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->y:Ljava/lang/String;

    if-nez v1, :cond_2

    invoke-static {}, Lcom/jirbo/adcolony/g;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->y:Ljava/lang/String;

    :cond_2
    invoke-static {}, Lcom/jirbo/adcolony/g;->l()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->z:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/g;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->A:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/g;->j()Ljava/lang/String;

    move-result-object v1

    const-string v3, "en"

    invoke-virtual {p0, v1, v3}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->E:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/g;->n()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->F:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/g;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->G:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->J:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/g;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->C:Ljava/lang/String;

    iput-object v2, p0, Lcom/jirbo/adcolony/c;->D:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/jirbo/adcolony/g;->c()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->H:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/jirbo/adcolony/g;->d()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/c;->I:Ljava/lang/String;

    invoke-static {}, Lcom/jirbo/adcolony/ab;->d()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/jirbo/adcolony/ab;->e()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    :cond_3
    iput-boolean v0, p0, Lcom/jirbo/adcolony/c;->O:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->G:Ljava/lang/String;

    sput-object v0, Lcom/jirbo/adcolony/a;->V:Ljava/lang/String;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->b:Ljava/lang/String;

    sput-object v0, Lcom/jirbo/adcolony/a;->W:Ljava/lang/String;

    sget-boolean v0, Lcom/jirbo/adcolony/a;->m:Z

    if-eqz v0, :cond_4

    const-string v0, "tablet"

    goto :goto_2

    :cond_4
    const-string v0, "phone"

    :goto_2
    iput-object v0, p0, Lcom/jirbo/adcolony/c;->B:Ljava/lang/String;

    iput-object v2, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    const-string v0, "com.android.vending"

    invoke-static {v0}, Lcom/jirbo/adcolony/ab;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "com.android.market"

    invoke-static {v0}, Lcom/jirbo/adcolony/ab;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    const-string v0, "google"

    iput-object v0, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    :cond_6
    const-string v0, "com.amazon.venezia"

    invoke-static {v0}, Lcom/jirbo/adcolony/ab;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "amazon"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    :cond_8
    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/l;->f:Z

    if-eqz v0, :cond_9

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "sdk_version:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "ad_manifest_url:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    sget-object v1, Lcom/jirbo/adcolony/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "app_id:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "zone_ids:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->k:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "os_name:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->o:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "sdk_type:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->p:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "app_version:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->q:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "origin_store:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->r:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "skippable:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-boolean v1, p0, Lcom/jirbo/adcolony/c;->s:Z

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Z)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "android_id:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "android_id_sha1:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->u:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "available_stores:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "carrier_name:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->w:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "custom_id:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->x:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "device_id:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->y:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "device_manufacturer:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "device_model:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->A:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "device_type:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->B:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "imei:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->C:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "imei_sha1:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->D:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "language:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->E:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "open_udid:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->F:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object v0, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v1, "os_version:"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->G:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :cond_9
    new-instance v0, Lcom/jirbo/adcolony/z;

    invoke-direct {v0}, Lcom/jirbo/adcolony/z;-><init>()V

    const-string v1, "&os_name="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->o:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&os_version="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->G:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&device_api="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->J:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&app_version="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->q:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&android_id_sha1="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->u:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&device_id="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->y:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&open_udid="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->F:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&device_type="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->B:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&ln="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->E:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&device_brand="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->z:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&device_model="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->A:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&screen_width="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/jirbo/adcolony/g;->f()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&screen_height="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/jirbo/adcolony/g;->g()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&sdk_type="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->p:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&sdk_version="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->b:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&origin_store="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->r:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&available_stores="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->v:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&imei_sha1="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->D:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&memory_class="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->H:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&memory_used_mb="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->I:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&advertiser_id="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->K:Ljava/lang/String;

    invoke-static {v1}, Lcom/jirbo/adcolony/q;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    const-string v1, "&limit_tracking="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/jirbo/adcolony/c;->N:Z

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Z)V

    const-string v1, "&immersion="

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/jirbo/adcolony/c;->O:Z

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/z;->a(Z)V

    invoke-virtual {v0}, Lcom/jirbo/adcolony/z;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/c;->h:Ljava/lang/String;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCStorage;->a()V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->c:Lcom/jirbo/adcolony/o;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/o;->a()V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/u;->a()V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/b;->a()V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->e:Lcom/jirbo/adcolony/v;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/v;->a()V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->h:Lcom/jirbo/adcolony/t;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/t;->a()V

    iput-boolean v3, p0, Lcom/jirbo/adcolony/c;->g:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/b;->e()V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->i:Ljava/lang/String;

    const-string v1, "all"

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->i:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iput-object v1, v0, Lcom/jirbo/adcolony/n$e;->i:Ljava/lang/String;

    :cond_b
    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iput-object v1, v0, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    :cond_d
    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 7

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_7

    aget-object v3, p1, v2

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x2

    const-string v6, "skippable"

    if-ne v4, v5, :cond_5

    aget-object v4, v3, v1

    const/4 v5, 0x1

    aget-object v3, v3, v5

    const-string v5, "version"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    iput-object v3, p0, Lcom/jirbo/adcolony/c;->q:Ljava/lang/String;

    goto :goto_3

    :cond_1
    const-string v5, "store"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "google"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "amazon"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    new-instance p1, Lcom/jirbo/adcolony/AdColonyException;

    const-string v0, "Origin store in client options must be set to either \'google\' or \'amazon\'"

    invoke-direct {p1, v0}, Lcom/jirbo/adcolony/AdColonyException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    iput-object v3, p0, Lcom/jirbo/adcolony/c;->r:Ljava/lang/String;

    goto :goto_3

    :cond_4
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_2

    :cond_5
    aget-object v3, v3, v1

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    :goto_2
    iput-boolean v1, p0, Lcom/jirbo/adcolony/c;->s:Z

    :cond_6
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    return-void
.end method

.method a(Ljava/lang/String;Lcom/jirbo/adcolony/n$a;)V
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/n$ae;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/c;->l:Lcom/jirbo/adcolony/n$ab;

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    if-nez p2, :cond_1

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$ab;->i()Lcom/jirbo/adcolony/n$a;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    goto :goto_0

    :cond_1
    iput-object p2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    :goto_0
    iget-object p1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->c:Lcom/jirbo/adcolony/o;

    iget-object p2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v1, "video_enabled"

    iget-boolean v2, p2, Lcom/jirbo/adcolony/n$aa;->a:Z

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v1, "video_filepath"

    invoke-virtual {p2}, Lcom/jirbo/adcolony/n$aa;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v1, "video_width"

    iget v2, p2, Lcom/jirbo/adcolony/n$aa;->b:I

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v1, "video_height"

    iget v2, p2, Lcom/jirbo/adcolony/n$aa;->c:I

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v1, "video_duration"

    iget-wide v2, p2, Lcom/jirbo/adcolony/n$aa;->k:D

    invoke-virtual {v0, v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget v1, v1, Lcom/jirbo/adcolony/n$g;->e:I

    const-string v2, "engagement_delay"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->l:Lcom/jirbo/adcolony/n$g;

    iget v1, v1, Lcom/jirbo/adcolony/n$g;->e:I

    const-string v2, "skip_delay"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->k:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_close_image_normal"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->k:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_close_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_reload_image_normal"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_reload_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->j:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_back_image_normal"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->j:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_back_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_forward_image_normal"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_forward_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_stop_image_normal"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_stop_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->a:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_glow_button"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$m;->h:Lcom/jirbo/adcolony/n$l;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$l;->d:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "browser_icon"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->k:Lcom/jirbo/adcolony/n$l;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$l;->d:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mute"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->l:Lcom/jirbo/adcolony/n$l;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$l;->d:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "unmute"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->c:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "poster_image"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->g:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "thumb_image"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->d:Ljava/lang/String;

    const-string v2, "advertiser_name"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->e:Ljava/lang/String;

    const-string v2, "description"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->f:Ljava/lang/String;

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->j:Lcom/jirbo/adcolony/n$q;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$q;->a:Z

    const-string v2, "native_engagement_enabled"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->j:Lcom/jirbo/adcolony/n$q;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$q;->c:Ljava/lang/String;

    const-string v2, "native_engagement_type"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->j:Lcom/jirbo/adcolony/n$q;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$q;->e:Ljava/lang/String;

    const-string v2, "native_engagement_command"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$p;->j:Lcom/jirbo/adcolony/n$q;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$q;->d:Ljava/lang/String;

    const-string v2, "native_engagement_label"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "skip_video_image_normal"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "skip_video_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "engagement_image_normal"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "engagement_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget v1, v1, Lcom/jirbo/adcolony/n$g;->c:I

    const-string v2, "engagement_height"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->n:Lcom/jirbo/adcolony/n$g;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$g;->a:Z

    const-string v2, "image_overlay_enabled"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->n:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "image_overlay_filepath"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p2, Lcom/jirbo/adcolony/n$aa;->o:Lcom/jirbo/adcolony/n$k;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$k;->a:Z

    const-string v2, "haptics_enabled"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$aa;->o:Lcom/jirbo/adcolony/n$k;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$k;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "haptics_filepath"

    invoke-virtual {v0, p2, p1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object p2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    iget-boolean p2, p2, Lcom/jirbo/adcolony/n$y;->c:Z

    const-string v0, "v4iap_enabled"

    invoke-virtual {p1, v0, p2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object p2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$y;->a:Ljava/lang/String;

    const-string v0, "product_id"

    invoke-virtual {p1, v0, p2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object p2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    iget-object p2, p2, Lcom/jirbo/adcolony/n$y;->b:Ljava/lang/String;

    const-string v0, "in_progress"

    invoke-virtual {p1, v0, p2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/c;->b()V

    :cond_2
    :goto_1
    return-void
.end method

.method b()V
    .locals 6

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$h;->h:Lcom/jirbo/adcolony/n$v;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->c:Lcom/jirbo/adcolony/o;

    iget-object v3, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-boolean v3, v3, Lcom/jirbo/adcolony/n$h;->d:Z

    const-string v4, "end_card_enabled"

    if-nez v3, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$h;->d:Z

    invoke-virtual {v0, v4, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/jirbo/adcolony/n$j;->a()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->O:Z

    iget-object v0, v1, Lcom/jirbo/adcolony/n$j;->g:Ljava/lang/String;

    sput-object v0, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    iget-object v0, v1, Lcom/jirbo/adcolony/n$j;->f:Lcom/jirbo/adcolony/n$o;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$o;->b:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jirbo/adcolony/a;->U:Ljava/lang/String;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$j;->j:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "close_image_normal"

    invoke-virtual {v0, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$j;->j:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "close_image_down"

    invoke-virtual {v0, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$j;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "reload_image_normal"

    invoke-virtual {v0, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$j;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "reload_image_down"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x0

    sput-boolean v1, Lcom/jirbo/adcolony/a;->O:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "end_card_filepath"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->f:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "info_image_normal"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->f:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "info_image_down"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->f:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->j:Ljava/lang/String;

    const-string v5, "info_url"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->h:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "replay_image_normal"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->h:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "replay_image_down"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "continue_image_normal"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "continue_image_down"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->g:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "download_image_normal"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$v;->g:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "download_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$v;->g:Lcom/jirbo/adcolony/n$g;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$g;->j:Ljava/lang/String;

    const-string v2, "download_url"

    invoke-virtual {v1, v2, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$h;->d:Z

    invoke-virtual {v0, v4, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$j;->c:Z

    const-string v2, "load_timeout_enabled"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$h;->i:Lcom/jirbo/adcolony/n$j;

    iget-wide v1, v1, Lcom/jirbo/adcolony/n$j;->b:D

    const-string v3, "load_timeout"

    invoke-virtual {v0, v3, v1, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v1, v1, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$e;->e:Z

    const-string v2, "hardware_acceleration_disabled"

    invoke-virtual {v0, v2, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    return-void
.end method

.method b(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/c;->a(Ljava/lang/String;Lcom/jirbo/adcolony/n$a;)V

    return-void
.end method

.method c(Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->n:Lcom/jirbo/adcolony/n$ae;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/n$ae;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/n$ab;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/c;->l:Lcom/jirbo/adcolony/n$ab;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$ab;->i()Lcom/jirbo/adcolony/n$a;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->a:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->c:Lcom/jirbo/adcolony/o;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "video_enabled"

    iget-boolean v3, v0, Lcom/jirbo/adcolony/n$aa;->a:Z

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "video_filepath"

    invoke-virtual {v0}, Lcom/jirbo/adcolony/n$aa;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "video_width"

    iget v3, v0, Lcom/jirbo/adcolony/n$aa;->b:I

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "video_height"

    iget v3, v0, Lcom/jirbo/adcolony/n$aa;->c:I

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "video_duration"

    iget-wide v3, v0, Lcom/jirbo/adcolony/n$aa;->k:D

    invoke-virtual {v1, v2, v3, v4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget v2, v2, Lcom/jirbo/adcolony/n$g;->e:I

    const-string v3, "engagement_delay"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->l:Lcom/jirbo/adcolony/n$g;

    iget v2, v2, Lcom/jirbo/adcolony/n$g;->e:I

    const-string v3, "skip_delay"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/c;->b()V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->s:Lcom/jirbo/adcolony/n$c;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$u;->d:Lcom/jirbo/adcolony/n$t;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$t;->e:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "pre_popup_bg"

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$u;->d:Lcom/jirbo/adcolony/n$t;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$t;->l:Lcom/jirbo/adcolony/n$l;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$l;->d:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "v4vc_logo"

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$u;->d:Lcom/jirbo/adcolony/n$t;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$t;->n:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "no_button_normal"

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$u;->d:Lcom/jirbo/adcolony/n$t;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$t;->n:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "no_button_down"

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$u;->d:Lcom/jirbo/adcolony/n$t;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$t;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "yes_button_normal"

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$c;->b:Lcom/jirbo/adcolony/n$u;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$u;->d:Lcom/jirbo/adcolony/n$t;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$t;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "yes_button_down"

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v1, Lcom/jirbo/adcolony/n$c;->c:Lcom/jirbo/adcolony/n$s;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$s;->d:Lcom/jirbo/adcolony/n$r;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$r;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v3, v3, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "done_button_normal"

    invoke-virtual {v2, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$c;->c:Lcom/jirbo/adcolony/n$s;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$s;->d:Lcom/jirbo/adcolony/n$r;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$r;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "done_button_down"

    invoke-virtual {v2, v3, v1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->k:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_close_image_normal"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->k:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_close_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_reload_image_normal"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_reload_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->j:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_back_image_normal"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->j:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_back_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_forward_image_normal"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_forward_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_stop_image_normal"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->i:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_stop_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->a:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_glow_button"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->r:Lcom/jirbo/adcolony/n$m;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$m;->h:Lcom/jirbo/adcolony/n$l;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$l;->d:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "browser_icon"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "skip_video_image_normal"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->l:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "skip_video_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "engagement_image_normal"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->h:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "engagement_image_down"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget v2, v2, Lcom/jirbo/adcolony/n$g;->c:I

    const-string v3, "engagement_height"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->n:Lcom/jirbo/adcolony/n$g;

    iget-boolean v2, v2, Lcom/jirbo/adcolony/n$g;->a:Z

    const-string v3, "image_overlay_enabled"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->n:Lcom/jirbo/adcolony/n$g;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$g;->f:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "image_overlay_filepath"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$aa;->o:Lcom/jirbo/adcolony/n$k;

    iget-boolean v2, v2, Lcom/jirbo/adcolony/n$k;->a:Z

    const-string v3, "haptics_enabled"

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$aa;->o:Lcom/jirbo/adcolony/n$k;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$k;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "haptics_filepath"

    invoke-virtual {v1, v0, p1}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/n$y;->c:Z

    const-string v1, "v4iap_enabled"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$y;->a:Ljava/lang/String;

    const-string v1, "product_id"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/c;->i:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v0, p0, Lcom/jirbo/adcolony/c;->m:Lcom/jirbo/adcolony/n$a;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$a;->x:Lcom/jirbo/adcolony/n$y;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$y;->b:Ljava/lang/String;

    const-string v1, "in_progress"

    invoke-virtual {p1, v1, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
