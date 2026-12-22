.class Lcom/jirbo/adcolony/o;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/jirbo/adcolony/ADCDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/o$a;
    }
.end annotation


# instance fields
.field a:Lcom/jirbo/adcolony/d;

.field b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/o$a;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/jirbo/adcolony/o$a;",
            ">;"
        }
    .end annotation
.end field

.field d:I

.field e:Lcom/jirbo/adcolony/ab$b;

.field f:I

.field g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field h:Z

.field i:Z

.field j:D


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/d;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    const/4 v0, 0x1

    iput v0, p0, Lcom/jirbo/adcolony/o;->d:I

    new-instance v0, Lcom/jirbo/adcolony/ab$b;

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    invoke-direct {v0, v1, v2}, Lcom/jirbo/adcolony/ab$b;-><init>(D)V

    iput-object v0, p0, Lcom/jirbo/adcolony/o;->e:Lcom/jirbo/adcolony/ab$b;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/o;->g:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, ".0"

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method a()V
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/o;->b()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/o;->h:Z

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    if-eqz p1, :cond_5

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    if-nez p2, :cond_1

    move-object p2, v0

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jirbo/adcolony/o$a;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/jirbo/adcolony/o$a;->h:D

    iget-object v1, v0, Lcom/jirbo/adcolony/o$a;->c:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, v0, Lcom/jirbo/adcolony/o$a;->e:Z

    if-nez v1, :cond_5

    iget-boolean v1, v0, Lcom/jirbo/adcolony/o$a;->d:Z

    if-nez v1, :cond_5

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/jirbo/adcolony/o$a;

    invoke-direct {v0}, Lcom/jirbo/adcolony/o$a;-><init>()V

    iput-object p1, v0, Lcom/jirbo/adcolony/o$a;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/jirbo/adcolony/o$a;->h:D

    iget-object v1, p0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_0
    iget v1, v0, Lcom/jirbo/adcolony/o$a;->f:I

    if-nez v1, :cond_4

    invoke-virtual {p0}, Lcom/jirbo/adcolony/o;->h()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lcom/jirbo/adcolony/o;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v4, v4, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    iget-object v4, v4, Lcom/jirbo/adcolony/ADCStorage;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput v1, v0, Lcom/jirbo/adcolony/o$a;->f:I

    iput-object v2, v0, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    :cond_4
    iput-object p2, v0, Lcom/jirbo/adcolony/o$a;->c:Ljava/lang/String;

    const/4 p2, 0x1

    iput-boolean p2, v0, Lcom/jirbo/adcolony/o$a;->d:Z

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/jirbo/adcolony/o$a;->e:Z

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Adding "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    const-string v1, " to pending downloads."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-boolean p2, p0, Lcom/jirbo/adcolony/o;->i:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/o;->e:Lcom/jirbo/adcolony/ab$b;

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-virtual {p1, v0, v1}, Lcom/jirbo/adcolony/ab$b;->a(D)V

    sput-boolean p2, Lcom/jirbo/adcolony/a;->r:Z

    :cond_5
    :goto_1
    return-void
.end method

.method a(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/o$a;

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object p1, p1, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$e;->a()V

    return v0

    :cond_1
    iget-boolean v1, p1, Lcom/jirbo/adcolony/o$a;->e:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p1, Lcom/jirbo/adcolony/o$a;->d:Z

    if-eqz v1, :cond_2

    return v0

    :cond_2
    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    iput-wide v0, p1, Lcom/jirbo/adcolony/o$a;->h:D

    const/4 p1, 0x1

    return p1

    :cond_3
    iget-boolean p1, p1, Lcom/jirbo/adcolony/o$a;->d:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object p1, p1, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/n$e;->a()V

    :cond_4
    :goto_0
    return v0
.end method

.method b(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jirbo/adcolony/o$a;

    if-eqz p1, :cond_1

    iget-object v0, p1, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/jirbo/adcolony/ab;->c()D

    move-result-wide v0

    iput-wide v0, p1, Lcom/jirbo/adcolony/o$a;->h:D

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/o;->i:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->e:Lcom/jirbo/adcolony/ab$b;

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ab$b;->a(D)V

    iget-object p1, p1, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    return-object p1

    :cond_1
    :goto_0
    const-string p1, "(file not found)"

    return-object p1
.end method

.method b()V
    .locals 7

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Loading media info"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/f;

    const-string v1, "media_info.txt"

    invoke-direct {v0, v1}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    sget-object v1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v2, "No saved media info exists."

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v2, "Loaded media info"

    :goto_0
    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const-string v1, "next_file_number"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/o;->d:I

    const/4 v2, 0x1

    if-gtz v1, :cond_1

    iput v2, p0, Lcom/jirbo/adcolony/o;->d:I

    :cond_1
    const-string v1, "assets"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$g;->c(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCData$c;->i()I

    move-result v3

    if-ge v1, v3, :cond_3

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/ADCData$c;->b(I)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object v3

    new-instance v4, Lcom/jirbo/adcolony/o$a;

    invoke-direct {v4}, Lcom/jirbo/adcolony/o$a;-><init>()V

    const-string v5, "url"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jirbo/adcolony/o$a;->a:Ljava/lang/String;

    const-string v5, "filepath"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    const-string v5, "last_modified"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jirbo/adcolony/o$a;->c:Ljava/lang/String;

    const-string v5, "file_number"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/jirbo/adcolony/o$a;->f:I

    const-string v5, "size"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->g(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/jirbo/adcolony/o$a;->g:I

    const-string v5, "ready"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->h(Ljava/lang/String;)Z

    move-result v5

    iput-boolean v5, v4, Lcom/jirbo/adcolony/o$a;->e:Z

    const-string v5, "last_accessed"

    invoke-virtual {v3, v5}, Lcom/jirbo/adcolony/ADCData$g;->f(Ljava/lang/String;)D

    move-result-wide v5

    iput-wide v5, v4, Lcom/jirbo/adcolony/o$a;->h:D

    iget v3, v4, Lcom/jirbo/adcolony/o$a;->f:I

    iget v5, p0, Lcom/jirbo/adcolony/o;->d:I

    if-le v3, v5, :cond_2

    iget v3, v4, Lcom/jirbo/adcolony/o$a;->f:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/jirbo/adcolony/o;->d:I

    :cond_2
    iget-object v3, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/jirbo/adcolony/o;->c()V

    return-void
.end method

.method c()V
    .locals 17

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v2, v0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->f:Lcom/jirbo/adcolony/ADCStorage;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCStorage;->c:Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_0

    new-array v3, v4, [Ljava/lang/String;

    :cond_0
    array-length v5, v3

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_1

    aget-object v7, v3, v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const-wide/16 v6, 0x0

    iput-wide v6, v0, Lcom/jirbo/adcolony/o;->j:D

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    :goto_1
    iget-object v10, v0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v9, v10, :cond_3

    iget-object v10, v0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/jirbo/adcolony/o$a;

    iget-boolean v11, v10, Lcom/jirbo/adcolony/o$a;->d:Z

    if-nez v11, :cond_2

    iget-boolean v11, v10, Lcom/jirbo/adcolony/o$a;->e:Z

    if-eqz v11, :cond_2

    iget-object v11, v10, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v12

    iget v14, v10, Lcom/jirbo/adcolony/o$a;->g:I

    int-to-long v14, v14

    cmp-long v16, v12, v14

    if-nez v16, :cond_2

    iget-wide v12, v0, Lcom/jirbo/adcolony/o;->j:D

    iget v14, v10, Lcom/jirbo/adcolony/o$a;->g:I

    int-to-double v14, v14

    add-double/2addr v12, v14

    iput-wide v12, v0, Lcom/jirbo/adcolony/o;->j:D

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v11, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_3
    iput-object v8, v0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    array-length v1, v3

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v1, :cond_5

    aget-object v9, v3, v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    sget-object v10, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v11, "Deleting unused media "

    invoke-virtual {v10, v11}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v10

    invoke-virtual {v10, v9}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    iget-object v1, v0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    :goto_3
    iget-object v1, v0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_6

    iget-object v1, v0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jirbo/adcolony/o$a;

    iget-object v2, v0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    iget-object v3, v1, Lcom/jirbo/adcolony/o$a;->a:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_6
    iget-object v1, v0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v1, v1, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-wide v1, v1, Lcom/jirbo/adcolony/n$e;->g:D

    cmpl-double v3, v1, v6

    if-lez v3, :cond_7

    sget-object v3, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v4, "Media pool at "

    invoke-virtual {v3, v4}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v3

    iget-wide v4, v0, Lcom/jirbo/adcolony/o;->j:D

    const-wide/high16 v6, 0x4130000000000000L    # 1048576.0

    div-double/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Lcom/jirbo/adcolony/l;->a(D)Lcom/jirbo/adcolony/l;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v3

    div-double/2addr v1, v6

    invoke-virtual {v3, v1, v2}, Lcom/jirbo/adcolony/l;->a(D)Lcom/jirbo/adcolony/l;

    move-result-object v1

    const-string v2, " MB"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :cond_7
    return-void
.end method

.method d()V
    .locals 8

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Saving media info"

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v0, Lcom/jirbo/adcolony/ADCData$c;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$c;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jirbo/adcolony/o$a;

    iget-boolean v4, v3, Lcom/jirbo/adcolony/o$a;->e:Z

    if-eqz v4, :cond_0

    iget-boolean v4, v3, Lcom/jirbo/adcolony/o$a;->d:Z

    if-nez v4, :cond_0

    new-instance v4, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v4}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v5, "url"

    iget-object v6, v3, Lcom/jirbo/adcolony/o$a;->a:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "filepath"

    iget-object v6, v3, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "last_modified"

    iget-object v6, v3, Lcom/jirbo/adcolony/o$a;->c:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "file_number"

    iget v6, v3, Lcom/jirbo/adcolony/o$a;->f:I

    invoke-virtual {v4, v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    const-string v5, "size"

    iget v6, v3, Lcom/jirbo/adcolony/o$a;->g:I

    invoke-virtual {v4, v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    const-string v5, "ready"

    iget-boolean v6, v3, Lcom/jirbo/adcolony/o$a;->e:Z

    invoke-virtual {v4, v5, v6}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    const-string v5, "last_accessed"

    iget-wide v6, v3, Lcom/jirbo/adcolony/o$a;->h:D

    invoke-virtual {v4, v5, v6, v7}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;D)V

    invoke-virtual {v0, v4}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v2, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v2}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const-string v3, "next_file_number"

    iget v4, p0, Lcom/jirbo/adcolony/o;->d:I

    invoke-virtual {v2, v3, v4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    const-string v3, "assets"

    invoke-virtual {v2, v3, v0}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    new-instance v0, Lcom/jirbo/adcolony/f;

    const-string v3, "media_info.txt"

    invoke-direct {v0, v3}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$g;)V

    iput-boolean v1, p0, Lcom/jirbo/adcolony/o;->i:Z

    return-void
.end method

.method e()V
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/o;->f()V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/o;->i:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->e:Lcom/jirbo/adcolony/ab$b;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ab$b;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/o;->g()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/o;->d()V

    :cond_0
    return-void
.end method

.method f()V
    .locals 5

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/jirbo/adcolony/q;->a()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Skipping asset download due to CACHE_FILTER_WIFI"

    :goto_0
    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-object v0, v0, Lcom/jirbo/adcolony/n$e;->j:Ljava/lang/String;

    const-string v1, "cell"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/jirbo/adcolony/q;->b()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Skipping asset download due to CACHE_FILTER_CELL."

    goto :goto_0

    :cond_1
    :goto_1
    iget v0, p0, Lcom/jirbo/adcolony/o;->f:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_4

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/jirbo/adcolony/o;->c:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jirbo/adcolony/o$a;

    const-string v2, ""

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    sget-object v3, Lcom/jirbo/adcolony/l;->d:Lcom/jirbo/adcolony/l;

    const-string v4, "[ADC ERROR] - NULL URL"

    invoke-virtual {v3, v4}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3}, Ljava/lang/RuntimeException;-><init>()V

    invoke-virtual {v3}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_3
    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x1

    sput-boolean v2, Lcom/jirbo/adcolony/a;->r:Z

    iget v3, p0, Lcom/jirbo/adcolony/o;->f:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/jirbo/adcolony/o;->f:I

    new-instance v2, Lcom/jirbo/adcolony/ADCDownload;

    iget-object v3, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v4, v1, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    invoke-direct {v2, v3, v0, p0, v4}, Lcom/jirbo/adcolony/ADCDownload;-><init>(Lcom/jirbo/adcolony/d;Ljava/lang/String;Lcom/jirbo/adcolony/ADCDownload$Listener;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/ADCDownload;->a(Ljava/lang/Object;)Lcom/jirbo/adcolony/ADCDownload;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ADCDownload;->b()V

    goto :goto_1

    :cond_4
    return-void
.end method

.method g()V
    .locals 12

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v0, v0, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-wide v0, v0, Lcom/jirbo/adcolony/n$e;->g:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    goto/16 :goto_2

    :cond_0
    :goto_0
    iget-wide v2, p0, Lcom/jirbo/adcolony/o;->j:D

    iget-object v4, p0, Lcom/jirbo/adcolony/o;->a:Lcom/jirbo/adcolony/d;

    iget-object v4, v4, Lcom/jirbo/adcolony/d;->b:Lcom/jirbo/adcolony/b;

    iget-object v4, v4, Lcom/jirbo/adcolony/b;->j:Lcom/jirbo/adcolony/n$e;

    iget-wide v4, v4, Lcom/jirbo/adcolony/n$e;->g:D

    cmpl-double v6, v2, v4

    if-lez v6, :cond_5

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v5, v2

    const/4 v4, 0x0

    :goto_1
    iget-object v6, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_3

    iget-object v6, p0, Lcom/jirbo/adcolony/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/jirbo/adcolony/o$a;

    iget-boolean v7, v6, Lcom/jirbo/adcolony/o$a;->e:Z

    if-eqz v7, :cond_2

    if-eqz v5, :cond_1

    iget-wide v7, v6, Lcom/jirbo/adcolony/o$a;->h:D

    iget-wide v9, v5, Lcom/jirbo/adcolony/o$a;->h:D

    cmpg-double v11, v7, v9

    if-gez v11, :cond_2

    :cond_1
    move-object v5, v6

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    if-eqz v5, :cond_5

    iget-object v4, v5, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    sget-object v4, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v6, "Deleting "

    invoke-virtual {v4, v6}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v4

    iget-object v6, v5, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    invoke-virtual {v4, v6}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iput-boolean v3, v5, Lcom/jirbo/adcolony/o$a;->e:Z

    new-instance v3, Ljava/io/File;

    iget-object v4, v5, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    iput-object v2, v5, Lcom/jirbo/adcolony/o$a;->b:Ljava/lang/String;

    iget-wide v2, p0, Lcom/jirbo/adcolony/o;->j:D

    iget v4, v5, Lcom/jirbo/adcolony/o$a;->g:I

    int-to-double v4, v4

    sub-double/2addr v2, v4

    iput-wide v2, p0, Lcom/jirbo/adcolony/o;->j:D

    sget-object v2, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v3, "Media pool now at "

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v2

    iget-wide v3, p0, Lcom/jirbo/adcolony/o;->j:D

    const-wide/high16 v5, 0x4130000000000000L    # 1048576.0

    div-double/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lcom/jirbo/adcolony/l;->a(D)Lcom/jirbo/adcolony/l;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v2

    div-double v3, v0, v5

    invoke-virtual {v2, v3, v4}, Lcom/jirbo/adcolony/l;->a(D)Lcom/jirbo/adcolony/l;

    move-result-object v2

    const-string v3, " MB"

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/jirbo/adcolony/o;->i:Z

    iget-object v2, p0, Lcom/jirbo/adcolony/o;->e:Lcom/jirbo/adcolony/ab$b;

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-virtual {v2, v3, v4}, Lcom/jirbo/adcolony/ab$b;->a(D)V

    goto/16 :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method h()I
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/o;->i:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/o;->e:Lcom/jirbo/adcolony/ab$b;

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ab$b;->a(D)V

    iget v0, p0, Lcom/jirbo/adcolony/o;->d:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/jirbo/adcolony/o;->d:I

    return v0
.end method

.method public on_download_finished(Lcom/jirbo/adcolony/ADCDownload;)V
    .locals 5

    iget-object v0, p1, Lcom/jirbo/adcolony/ADCDownload;->e:Ljava/lang/Object;

    check-cast v0, Lcom/jirbo/adcolony/o$a;

    iget v1, p0, Lcom/jirbo/adcolony/o;->f:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/jirbo/adcolony/o;->f:I

    iput-boolean v2, p0, Lcom/jirbo/adcolony/o;->i:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/o;->e:Lcom/jirbo/adcolony/ab$b;

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ab$b;->a(D)V

    iget-boolean v1, p1, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    iput-boolean v1, v0, Lcom/jirbo/adcolony/o$a;->e:Z

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/jirbo/adcolony/o$a;->d:Z

    iget-boolean v1, p1, Lcom/jirbo/adcolony/ADCDownload;->i:Z

    if-eqz v1, :cond_0

    iget p1, p1, Lcom/jirbo/adcolony/ADCDownload;->m:I

    iput p1, v0, Lcom/jirbo/adcolony/o$a;->g:I

    iget-wide v1, p0, Lcom/jirbo/adcolony/o;->j:D

    iget p1, v0, Lcom/jirbo/adcolony/o$a;->g:I

    int-to-double v3, p1

    add-double/2addr v1, v3

    iput-wide v1, p0, Lcom/jirbo/adcolony/o;->j:D

    sget-object p1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Downloaded "

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object p1

    iget-object v0, v0, Lcom/jirbo/adcolony/o$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    :cond_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->h()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/o;->f()V

    return-void
.end method
