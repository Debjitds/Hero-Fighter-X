.class Lcom/jirbo/adcolony/h;
.super Landroid/view/View;


# static fields
.field static p:D = 0.0

.field static q:Ljava/lang/String; = ""

.field static r:Ljava/lang/String; = ""

.field static s:Z = true

.field static t:Landroid/graphics/Paint;

.field static u:[F


# instance fields
.field A:I

.field B:I

.field C:I

.field D:I

.field E:I

.field F:Ljava/lang/String;

.field G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

.field a:Lcom/jirbo/adcolony/ADCImage;

.field b:Lcom/jirbo/adcolony/ADCImage;

.field c:Lcom/jirbo/adcolony/ADCImage;

.field d:Lcom/jirbo/adcolony/ADCImage;

.field e:Lcom/jirbo/adcolony/ADCImage;

.field f:Lcom/jirbo/adcolony/ADCImage;

.field g:Lcom/jirbo/adcolony/ADCImage;

.field h:Lcom/jirbo/adcolony/ADCImage;

.field i:D

.field j:D

.field k:D

.field l:D

.field m:D

.field n:Z

.field o:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jirbo/adcolony/ADCImage;",
            ">;"
        }
    .end annotation
.end field

.field v:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

.field w:J

.field x:I

.field y:I

.field z:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    const/16 v0, 0x50

    new-array v0, v0, [F

    sput-object v0, Lcom/jirbo/adcolony/h;->u:[F

    return-void
.end method

.method constructor <init>()V
    .locals 2

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-wide v0, 0x4006666666666666L    # 2.8

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->i:D

    const-wide v0, 0x4000666666666666L    # 2.05

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->j:D

    const-wide v0, 0x3ff4cccccccccccdL    # 1.3

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->k:D

    const-wide/high16 v0, 0x4004000000000000L    # 2.5

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->l:D

    const-wide/high16 v0, 0x3ff8000000000000L    # 1.5

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->m:D

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->w:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/jirbo/adcolony/AdColonyInterstitialAd;)V
    .locals 2

    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-wide v0, 0x4006666666666666L    # 2.8

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->i:D

    const-wide v0, 0x4000666666666666L    # 2.05

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->j:D

    const-wide v0, 0x3ff4cccccccccccdL    # 1.3

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->k:D

    const-wide/high16 v0, 0x4004000000000000L    # 2.5

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->l:D

    const-wide/high16 v0, 0x3ff8000000000000L    # 1.5

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->m:D

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jirbo/adcolony/h;->w:J

    iput-object p1, p0, Lcom/jirbo/adcolony/h;->F:Ljava/lang/String;

    iput p2, p0, Lcom/jirbo/adcolony/h;->E:I

    iput-object p3, p0, Lcom/jirbo/adcolony/h;->v:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/h;->a()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object p1

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x11

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p0, p2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;)I
    .locals 3

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    sget-object v1, Lcom/jirbo/adcolony/h;->u:[F

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    sget-object v2, Lcom/jirbo/adcolony/h;->u:[F

    aget v2, v2, v1

    add-float/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    float-to-int p1, v0

    return p1
.end method

.method a(Ljava/lang/String;IILandroid/graphics/Canvas;)V
    .locals 3

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    const v1, -0xf0f10

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    add-int/lit8 v0, p2, 0x1

    int-to-float v0, v0

    add-int/lit8 v1, p3, 0x1

    int-to-float v1, v1

    sget-object v2, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    invoke-virtual {p4, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    const v1, -0x7f7f80

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p2, p2

    int-to-float p3, p3

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    invoke-virtual {p4, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v0

    const-string v1, ""

    sput-object v1, Lcom/jirbo/adcolony/h;->q:Ljava/lang/String;

    sput-object v1, Lcom/jirbo/adcolony/h;->r:Ljava/lang/String;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    const-string v3, "WW"

    invoke-virtual {p0, v3}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v4

    sub-int/2addr v2, v4

    invoke-virtual {p0, p2}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v4

    sub-int/2addr v2, v4

    if-le v0, v2, :cond_5

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/h;->s:Z

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    iget-object v5, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v5, Lcom/jirbo/adcolony/ADCImage;->f:I

    invoke-virtual {p0, v3}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {p0, p2}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v6

    sub-int/2addr v5, v6

    if-ge v2, v5, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x5

    if-ge p2, v4, :cond_3

    invoke-virtual {v1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    if-ne v5, v6, :cond_1

    if-lt p2, v3, :cond_1

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/jirbo/adcolony/h;->q:Ljava/lang/String;

    move v2, p2

    goto :goto_3

    :cond_1
    if-ge v2, v3, :cond_2

    invoke-virtual {p1, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    sget-object v3, Lcom/jirbo/adcolony/h;->q:Ljava/lang/String;

    :goto_2
    sput-object v3, Lcom/jirbo/adcolony/h;->q:Ljava/lang/String;

    :goto_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_3
    if-ge v2, v3, :cond_4

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_4
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_4
    sput-object p1, Lcom/jirbo/adcolony/h;->r:Ljava/lang/String;

    return-void

    :cond_5
    const/4 p2, 0x1

    sput-boolean p2, Lcom/jirbo/adcolony/h;->s:Z

    sput-object p1, Lcom/jirbo/adcolony/h;->q:Ljava/lang/String;

    sput-object v1, Lcom/jirbo/adcolony/h;->r:Ljava/lang/String;

    return-void
.end method

.method public a()Z
    .locals 9

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "pre_popup_bg"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "v4vc_logo"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->b:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "yes_button_normal"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "yes_button_down"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->d:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "no_button_normal"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->e:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "no_button_down"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->f:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "done_button_normal"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->h:Lcom/jirbo/adcolony/ADCImage;

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    const-string v2, "done_button_down"

    invoke-static {v2}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/h;->g:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->b:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->d:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->h:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->o:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jirbo/adcolony/h;->g:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    const-wide v3, 0x4076800000000000L    # 360.0

    if-le v0, v2, :cond_1

    sub-int/2addr v0, v2

    int-to-double v5, v0

    goto :goto_0

    :cond_1
    sub-int/2addr v2, v0

    int-to-double v5, v2

    :goto_0
    div-double/2addr v5, v3

    const-wide v2, 0x3fe999999999999aL    # 0.8

    cmpg-double v0, v5, v2

    if-gez v0, :cond_2

    sget-boolean v0, Lcom/jirbo/adcolony/a;->m:Z

    if-nez v0, :cond_2

    iput-boolean v1, p0, Lcom/jirbo/adcolony/h;->n:Z

    :cond_2
    const-wide/high16 v7, 0x4004000000000000L    # 2.5

    cmpl-double v0, v5, v7

    if-lez v0, :cond_3

    move-wide v5, v7

    :cond_3
    cmpg-double v0, v5, v2

    if-gez v0, :cond_5

    sget-boolean v0, Lcom/jirbo/adcolony/a;->m:Z

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    const-wide v2, 0x3ffb333333333333L    # 1.7

    goto :goto_1

    :cond_5
    move-wide v2, v5

    :goto_1
    sput-wide v2, Lcom/jirbo/adcolony/h;->p:D

    iget-boolean v0, p0, Lcom/jirbo/adcolony/h;->n:Z

    const-wide v4, 0x3ffccccccccccccdL    # 1.8

    if-eqz v0, :cond_6

    const-wide v6, 0x4004cccccccccccdL    # 2.6

    iput-wide v6, p0, Lcom/jirbo/adcolony/h;->i:D

    iput-wide v4, p0, Lcom/jirbo/adcolony/h;->j:D

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    iput-wide v6, p0, Lcom/jirbo/adcolony/h;->k:D

    const-wide v6, 0x400199999999999aL    # 2.2

    iput-wide v6, p0, Lcom/jirbo/adcolony/h;->l:D

    const-wide v6, 0x3ff3333333333333L    # 1.2

    iput-wide v6, p0, Lcom/jirbo/adcolony/h;->m:D

    :cond_6
    iget-object v0, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    div-double v4, v2, v4

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->b:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->d:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->g:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->h:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    const-wide/high16 v4, 0x4032000000000000L    # 18.0

    mul-double v4, v4, v2

    double-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/h;->n:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    const-wide/high16 v4, 0x4022000000000000L    # 9.0

    mul-double v2, v2, v4

    double-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_7
    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    :goto_2
    return v1
.end method

.method a(IIII)Z
    .locals 2

    const/4 v0, 0x0

    if-ge p1, p3, :cond_0

    return v0

    :cond_0
    if-ge p2, p4, :cond_1

    return v0

    :cond_1
    iget-object v1, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    add-int/2addr v1, p3

    if-lt p1, v1, :cond_2

    return v0

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    iget p1, p1, Lcom/jirbo/adcolony/ADCImage;->g:I

    add-int/2addr p1, p4

    if-lt p2, p1, :cond_3

    return v0

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method b()I
    .locals 1

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method b(Ljava/lang/String;IILandroid/graphics/Canvas;)V
    .locals 3

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/h;->a(Ljava/lang/String;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    const v1, -0x7f7f80

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    add-int/lit8 v0, p2, 0x2

    int-to-float v0, v0

    add-int/lit8 v1, p3, 0x2

    int-to-float v1, v1

    sget-object v2, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    invoke-virtual {p4, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p2, p2

    int-to-float p3, p3

    sget-object v0, Lcom/jirbo/adcolony/h;->t:Landroid/graphics/Paint;

    invoke-virtual {p4, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method c()V
    .locals 11

    iget-boolean v0, p0, Lcom/jirbo/adcolony/h;->n:Z

    if-eqz v0, :cond_0

    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    goto :goto_0

    :cond_0
    const-wide/high16 v0, 0x4030000000000000L    # 16.0

    :goto_0
    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/Display;->getHeight()I

    move-result v2

    iget-object v4, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    iput v3, p0, Lcom/jirbo/adcolony/h;->x:I

    iget-object v3, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, -0x50

    iput v2, p0, Lcom/jirbo/adcolony/h;->y:I

    iget v2, p0, Lcom/jirbo/adcolony/h;->x:I

    iget-object v3, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iput v2, p0, Lcom/jirbo/adcolony/h;->z:I

    iget v2, p0, Lcom/jirbo/adcolony/h;->y:I

    iget-object v3, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iput v2, p0, Lcom/jirbo/adcolony/h;->A:I

    iget v2, p0, Lcom/jirbo/adcolony/h;->y:I

    iget-object v3, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v3, v3

    iget-object v5, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v5, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v5, v5

    sget-wide v7, Lcom/jirbo/adcolony/h;->p:D

    mul-double v9, v7, v0

    add-double/2addr v5, v9

    sub-double/2addr v3, v5

    double-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/jirbo/adcolony/h;->D:I

    iget v2, p0, Lcom/jirbo/adcolony/h;->x:I

    mul-double v7, v7, v0

    double-to-int v3, v7

    add-int/2addr v3, v2

    iput v3, p0, Lcom/jirbo/adcolony/h;->B:I

    iget-object v3, p0, Lcom/jirbo/adcolony/h;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->f:I

    int-to-double v3, v3

    iget-object v5, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v5, Lcom/jirbo/adcolony/ADCImage;->f:I

    int-to-double v5, v5

    sget-wide v7, Lcom/jirbo/adcolony/h;->p:D

    mul-double v0, v0, v7

    add-double/2addr v0, v5

    sub-double/2addr v3, v0

    double-to-int v0, v3

    add-int/2addr v0, v2

    iput v0, p0, Lcom/jirbo/adcolony/h;->C:I

    return-void
.end method

.method c(Ljava/lang/String;IILandroid/graphics/Canvas;)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v0, v0, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p2

    iget-object p2, p0, Lcom/jirbo/adcolony/h;->c:Lcom/jirbo/adcolony/ADCImage;

    iget p2, p2, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 p2, p2, 0x2

    add-int/2addr p2, p3

    invoke-virtual {p0}, Lcom/jirbo/adcolony/h;->b()I

    move-result p3

    mul-int/lit8 p3, p3, 0x4

    div-int/lit8 p3, p3, 0xa

    add-int/2addr p2, p3

    invoke-virtual {p0, p1, v0, p2, p4}, Lcom/jirbo/adcolony/h;->b(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    return-void
.end method
