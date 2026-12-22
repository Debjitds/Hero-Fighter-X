.class public Lcom/jirbo/adcolony/ADCImage;
.super Ljava/lang/Object;


# static fields
.field static k:I

.field static l:I


# instance fields
.field a:Landroid/graphics/Bitmap;

.field b:Landroid/graphics/Bitmap;

.field c:Landroid/graphics/Paint;

.field d:Landroid/graphics/Rect;

.field e:Landroid/graphics/Rect;

.field f:I

.field g:I

.field h:Z

.field i:I

.field j:I

.field m:Z

.field n:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-direct {p0, p1, v0, v1}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;D)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;D)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;DZ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;DZ)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;DZZ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;DZZ)V
    .locals 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->c:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->n:Ljava/util/ArrayList;

    const/4 v1, 0x1

    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/jirbo/adcolony/ADCImage;->i:I

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/jirbo/adcolony/ADCImage;->j:I

    iget v2, p0, Lcom/jirbo/adcolony/ADCImage;->i:I

    sput v2, Lcom/jirbo/adcolony/ADCImage;->k:I

    sput v0, Lcom/jirbo/adcolony/ADCImage;->l:I

    invoke-virtual {p0, p2, p3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iput-boolean v1, p0, Lcom/jirbo/adcolony/ADCImage;->h:Z

    if-eqz p4, :cond_2

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-static {p2}, Lcom/jirbo/adcolony/ADCImage;->convertToMutable(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    iget-object p3, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    mul-int p2, p2, p3

    new-array v3, p2, [I

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object p3, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    iget-object p3, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_1

    aget p4, v3, p3

    const/16 v0, 0xff

    if-ge p4, v0, :cond_0

    if-eqz p4, :cond_0

    shr-int/lit8 p4, p4, 0x1

    const v0, 0x7f7f7f

    and-int/2addr p4, v0

    const/high16 v0, -0x1000000

    or-int/2addr p4, v0

    aput p4, v3, p3

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    :try_start_1
    iget-object v2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    :cond_2
    if-nez p5, :cond_3

    sget-object p2, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    iget-object p3, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->n:Ljava/util/ArrayList;

    iget-object p3, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p2, v0

    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Failed to load image "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->e(Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/jirbo/adcolony/ADCImage;->m:Z

    :cond_3
    return-void
.end method

.method constructor <init>(Ljava/lang/String;II)V
    .locals 2

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-direct {p0, p1, v0, v1}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;D)V

    invoke-virtual {p0, p2, p3}, Lcom/jirbo/adcolony/ADCImage;->b(II)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Z)V
    .locals 2

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;DZ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;ZZ)V
    .locals 6

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    move-object v0, p0

    move-object v1, p1

    move v5, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;DZZ)V

    return-void
.end method

.method public static convertToMutable(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 11

    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "temp.tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sget v2, Lcom/jirbo/adcolony/ADCImage;->k:I

    sget v3, Lcom/jirbo/adcolony/ADCImage;->l:I

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5

    sget-object v6, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result v7

    mul-int v7, v7, v3

    int-to-long v9, v7

    const-wide/16 v7, 0x0

    invoke-virtual/range {v5 .. v10}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v6

    invoke-virtual {p0, v6}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0, v6}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    invoke-virtual {v5}, Ljava/nio/channels/FileChannel;->close()V

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-object p0
.end method


# virtual methods
.method a()V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->n:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->n:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method a(D)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/jirbo/adcolony/ADCImage;->a(DZ)V

    return-void
.end method

.method a(DZ)V
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, p1, v0

    if-eqz v2, :cond_3

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-double v0, v0

    mul-double v0, v0, p1

    double-to-int v0, v0

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-double v1, v1

    mul-double v1, v1, p1

    double-to-int p1, v1

    iget p2, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    if-ne v0, p2, :cond_1

    iget p2, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    if-eq p1, p2, :cond_2

    :cond_1
    iput v0, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    iput p1, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    invoke-static {p2, v0, p1, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-nez p3, :cond_2

    sget-object p1, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->n:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz p3, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    :cond_3
    iget-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    iget p2, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    iput p2, p1, Landroid/graphics/Rect;->right:I

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    iget p2, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    :cond_4
    :goto_0
    return-void
.end method

.method a(II)V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    iget v2, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    div-int/lit8 v2, v2, 0x3

    iget v3, v0, Lcom/jirbo/adcolony/ADCImage;->j:I

    const/4 v4, 0x0

    invoke-static {v1, v4, v4, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v1, v0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    iget v2, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    mul-int/lit8 v3, v2, 0x2

    div-int/lit8 v3, v3, 0x3

    div-int/lit8 v2, v2, 0x3

    iget v6, v0, Lcom/jirbo/adcolony/ADCImage;->j:I

    invoke-static {v1, v3, v4, v2, v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, v0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    iget v3, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    div-int/lit8 v6, v3, 0x3

    div-int/lit8 v3, v3, 0x3

    iget v7, v0, Lcom/jirbo/adcolony/ADCImage;->j:I

    invoke-static {v2, v6, v4, v3, v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    iget v3, v0, Lcom/jirbo/adcolony/ADCImage;->j:I

    move/from16 v6, p1

    invoke-static {v2, v6, v3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    iget v3, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    div-int/lit8 v6, v3, 0x3

    iget v12, v0, Lcom/jirbo/adcolony/ADCImage;->j:I

    mul-int v15, v6, v12

    new-array v6, v15, [I

    div-int/lit8 v7, v3, 0x3

    mul-int v13, v7, v12

    new-array v14, v13, [I

    div-int/lit8 v8, v3, 0x3

    const/4 v10, 0x0

    div-int/lit8 v11, v3, 0x3

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move-object v3, v6

    iget v5, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    div-int/lit8 v10, v5, 0x3

    div-int/lit8 v5, v5, 0x3

    move-object v8, v14

    iget v14, v0, Lcom/jirbo/adcolony/ADCImage;->j:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v7, v1

    move v1, v13

    move v13, v5

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move-object v5, v8

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    mul-int v6, v6, v7

    new-array v7, v6, [I

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v6, v2

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v2, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :cond_1
    :goto_0
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-ge v2, v10, :cond_6

    iget v10, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    div-int/lit8 v10, v10, 0x3

    if-ge v7, v10, :cond_3

    if-ge v9, v15, :cond_2

    aget v10, v3, v9

    invoke-virtual {v6, v7, v2, v10}, Landroid/graphics/Bitmap;->setPixel(III)V

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    iget v11, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    div-int/lit8 v11, v11, 0x3

    sub-int/2addr v10, v11

    if-lt v7, v10, :cond_5

    if-ge v8, v1, :cond_4

    aget v10, v5, v8

    invoke-virtual {v6, v7, v2, v10}, Landroid/graphics/Bitmap;->setPixel(III)V

    :cond_4
    add-int/lit8 v8, v8, 0x1

    :cond_5
    :goto_1
    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v7, v10, :cond_1

    add-int/lit8 v2, v2, 0x1

    const/4 v7, 0x0

    goto :goto_0

    :cond_6
    iput-object v6, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object v6, v0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, v0, Lcom/jirbo/adcolony/ADCImage;->f:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, v0, Lcom/jirbo/adcolony/ADCImage;->g:I

    iget v2, v0, Lcom/jirbo/adcolony/ADCImage;->f:I

    iput v2, v0, Lcom/jirbo/adcolony/ADCImage;->i:I

    iput v1, v0, Lcom/jirbo/adcolony/ADCImage;->j:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    iput v2, v1, Landroid/graphics/Rect;->right:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    iget v2, v0, Lcom/jirbo/adcolony/ADCImage;->g:I

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method a(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/jirbo/adcolony/ADCImage;->c:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method a(Landroid/graphics/Canvas;II)V
    .locals 0

    invoke-virtual {p0, p2, p3}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;)V

    return-void
.end method

.method b(II)V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    if-ne p1, v0, :cond_1

    iget v0, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    if-eq p2, v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput p1, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    iput p2, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    iput p1, v0, Landroid/graphics/Rect;->right:I

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->d:Landroid/graphics/Rect;

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    sget-object p1, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->n:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method b()[I
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method c()I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    return v0
.end method

.method c(II)V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iput p1, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iput p2, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iget v1, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    add-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    iget-object p1, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iget v0, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    add-int/2addr v0, p2

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method d()I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    return v0
.end method

.method d(II)V
    .locals 1

    iget v0, p0, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x2

    iget v0, p0, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr p2, v0

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    return-void
.end method
