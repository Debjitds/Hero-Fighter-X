.class public Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrrrrrr/cccrrr;,
        Lrrrrrr/ccrrrr;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "MemoryMappedFileReader"

.field public static b044A044Aъъъъ:I = 0x1

.field public static bъ044A044Aъъъ:I = 0x5d

.field public static bъ044Aъъъъ:I = 0x0

.field public static bъъ044Aъъъ:I = 0x2

.field private static g:I = 0x28

.field private static h:I = 0x0

.field private static final j:I = 0x1000

.field private static final k:I = 0x3000


# instance fields
.field private b:Ljava/io/File;

.field private c:Ljava/nio/channels/FileChannel;

.field private d:Lrrrrrr/ccrrrr;

.field private e:Lrrrrrr/ccrrrr;

.field private f:I

.field private i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

.field private l:Ljava/lang/String;

.field private final m:Lcom/immersion/hapticmediasdk/utils/Profiler;

.field private n:Lcom/immersion/hapticmediasdk/utils/FileManager;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x37

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v0, 0x22

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    const/4 v0, 0x0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->h:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/immersion/hapticmediasdk/utils/Profiler;

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v1, v2

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v2

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    if-eq v1, v2, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    invoke-direct {v0}, Lcom/immersion/hapticmediasdk/utils/Profiler;-><init>()V

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->m:Lcom/immersion/hapticmediasdk/utils/Profiler;

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->l:Ljava/lang/String;

    iput-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    return-void
.end method

.method private a(Lrrrrrr/ccrrrr;I)I
    .locals 3

    iget v0, p1, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044Aъъъ()I

    move-result v2

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    sub-int/2addr p2, v0

    iget-object p1, p1, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result p1

    rem-int/2addr p2, p1

    return p2
.end method

.method private a()Z
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/16 v2, 0x3000

    invoke-direct {p0, v2}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->a(I)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b:Ljava/io/File;

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->l:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/immersion/hapticmediasdk/utils/FileManager;->getHapticStorageFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    iput-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b:Ljava/io/File;

    :cond_2
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;

    if-nez v2, :cond_3

    new-instance v2, Ljava/io/RandomAccessFile;

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b:Ljava/io/File;

    const-string v4, "r"

    invoke-direct {v2, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v2

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_1

    :cond_3
    :goto_0
    :try_start_2
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;

    if-nez v2, :cond_4

    return v0

    :cond_4
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b()Z

    move-result v0
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return v0

    :catch_1
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    :catch_2
    move-exception v2

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    :goto_1
    const-string v3, "MemoryMappedFileReader"

    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {v1, v2}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1, v2}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    :goto_2
    return v0
.end method

.method private a(I)Z
    .locals 2

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->f:I

    if-lt v0, p1, :cond_1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result p1

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr p1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v0

    mul-int p1, p1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr p1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    const/4 v1, 0x1

    if-eq p1, v0, :cond_0

    const/16 p1, 0x3a

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 p1, 0x4b

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    return v1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private b(I)I
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getSampleHertz()I

    move-result v0

    const/16 v1, 0x3e8

    div-int/2addr v1, v0

    div-int/2addr p1, v1

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x4d

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v0, 0x40

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getBitsPerSample()I

    move-result v0

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getNumberOfChannels()I

    move-result v1

    mul-int v0, v0, v1

    int-to-float v1, v0

    const/high16 v2, 0x41000000    # 8.0f

    div-float/2addr v1, v2

    div-int/lit8 v0, v0, 0x8

    int-to-float v0, v0

    float-to-int v2, v0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    mul-int p1, p1, v2

    return p1
.end method

.method private b()Z
    .locals 8

    const/4 v0, 0x4

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;

    const-wide/16 v4, 0x10

    invoke-virtual {v3, v2, v4, v5}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v3

    if-eq v3, v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    add-int/lit8 v2, v2, 0x1c

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iget-object v4, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;

    const-wide/16 v5, 0x0

    invoke-virtual {v4, v3, v5, v6}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v4

    if-eq v4, v2, :cond_1

    return v1

    :cond_1
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    new-instance v2, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-direct {v2}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;-><init>()V

    iget-object v4, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setFilePath(Ljava/lang/String;)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    add-int/lit8 v4, v4, 0x8

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setTotalFileLength(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    const/16 v4, 0x14

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setMajorVersion(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setMinorVersion(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setEncoding(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    const/16 v4, 0x18

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setSampleHertz(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setBitsPerSample(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setNumberOfChannels(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    new-array v5, v4, [I

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_2

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    aput v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v5}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setActuatorArray([I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {v2, v4}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setCompressionScheme(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setHapticDataLength(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->setHapticDataStartByteOffset(I)Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;

    invoke-virtual {v2}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation$Builder;->build()Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->g:I

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getSampleHertz()I

    move-result v0

    mul-int v2, v2, v0

    div-int/lit16 v2, v2, 0x3e8
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044Aъъъ()I

    move-result v3

    add-int/2addr v3, v0

    mul-int v0, v0, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v0, v3

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v0, 0x33

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_3
    :try_start_1
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getBitsPerSample()I

    move-result v0

    mul-int v2, v2, v0

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getNumberOfChannels()I

    move-result v0

    mul-int v2, v2, v0

    div-int/lit8 v2, v2, 0x8

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->h:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return v1
.end method

.method private static b(Lrrrrrr/ccrrrr;I)Z
    .locals 0

    iget p0, p0, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    if-ge p1, p0, :cond_1

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr p1, p0

    mul-int p0, p0, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr p0, p1

    const/4 p1, 0x1

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    return p1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static b044Aъ044A044Aъъ()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static b044Aъ044Aъъъ()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static b044Aъъъъъ()I
    .locals 1

    const/16 v0, 0x49

    return v0
.end method

.method public static bъ044A044A044Aъъ()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method private c(I)I
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    if-eq v2, v1, :cond_0

    const/16 v1, 0x62

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v1, 0x15

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getHapticDataStartByteOffset()I

    move-result v0

    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b(I)I

    move-result p1

    add-int/2addr v0, p1

    return v0
.end method

.method private c()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, v0, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v1, v2

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v2

    mul-int v1, v1, v2

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044A044Aъъ()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044A044Aъъ()I

    move-result v2

    if-eq v1, v2, :cond_1

    const/16 v1, 0x50

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v1, 0x44

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_1
    add-int/lit16 v0, v0, 0x1000

    invoke-direct {p0, v0}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d(I)Lrrrrrr/ccrrrr;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    return-void
.end method

.method private static c(Lrrrrrr/ccrrrr;I)Z
    .locals 1

    iget v0, p0, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    iget-object p0, p0, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p0}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result p0

    add-int/2addr v0, p0

    if-lt p1, v0, :cond_1

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr p1, p0

    mul-int p1, p1, p0

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr p1, p0

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    const/4 v0, 0x1

    if-eq p1, p0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private d(I)Lrrrrrr/ccrrrr;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;
        }
    .end annotation

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->m:Lcom/immersion/hapticmediasdk/utils/Profiler;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/utils/Profiler;->startTiming()V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getHapticDataLength()I

    move-result v0

    const/4 v1, 0x0

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getHapticDataStartByteOffset()I

    move-result v0

    add-int/lit16 v2, p1, 0x1000

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v3}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getHapticDataLength()I

    move-result v3

    if-gt v2, v3, :cond_0

    const/16 v2, 0x1000

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v2}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getHapticDataLength()I

    move-result v2

    sub-int/2addr v2, p1

    :goto_0
    add-int v3, p1, v2

    iget v4, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->f:I

    if-gt v3, v4, :cond_1

    iget-object v5, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;

    sget-object v6, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    add-int/2addr v0, p1

    int-to-long v7, v0

    int-to-long v9, v2

    invoke-virtual/range {v5 .. v10}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance v2, Lrrrrrr/ccrrrr;

    invoke-direct {v2, v1}, Lrrrrrr/ccrrrr;-><init>(Lrrrrrr/cccrrr;)V

    iput-object v0, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    iput p1, v2, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    return-object v2

    :cond_1
    new-instance p1, Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;

    const-string v0, "Not enough bytes available yet."

    invoke-direct {p1, v0}, Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    return-object v1
.end method

.method private d()V
    .locals 5

    const-string v0, "%%%%%%%%%%% logBufferState %%%%%%%%%%%"

    const-string v1, "MemoryMappedFileReader"

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW capacity = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW position = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW remaining = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW mHapticDataOffset = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget v2, v2, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mCurrentMMW mHapticDataOffset + position = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v3

    sget v4, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v3, v4

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v4

    mul-int v3, v3, v4

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044A044Aъъ()I

    move-result v4

    rem-int/2addr v3, v4

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044A044Aъъ()I

    move-result v4

    if-eq v3, v4, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v3

    sput v3, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v3

    sput v3, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    iget v2, v2, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object v3, v3, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v3}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "mCurrentMMW is null"

    :goto_0
    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "--------------------------------------"

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW capacity = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW position = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW remaining = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW mHapticDataOffset = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget v2, v2, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW mHapticDataOffset + position = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget v2, v2, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget-object v3, v3, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v3}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "mNextMMW is null"

    :goto_1
    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%"

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static d(Lrrrrrr/ccrrrr;I)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b(Lrrrrrr/ccrrrr;I)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c(Lrrrrrr/ccrrrr;I)Z

    move-result p0

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v0, p1

    mul-int v0, v0, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v0, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    if-eq v0, p1, :cond_0

    const/16 p1, 0x34

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/4 p1, 0x7

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static e(Lrrrrrr/ccrrrr;I)Z
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044Aъъъ()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x39

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v0, 0x1b

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->h:I

    add-int/2addr v0, p1

    invoke-static {p0, v0}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c(Lrrrrrr/ccrrrr;I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public bufferAtPlaybackPosition(I)Z
    .locals 4

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b(I)I

    move-result p1

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d(Lrrrrrr/ccrrrr;I)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    if-eqz v0, :cond_5

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d(Lrrrrrr/ccrrrr;I)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e(Lrrrrrr/ccrrrr;I)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c()V
    :try_end_0
    .catch Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    const/4 v0, 0x5

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    :cond_3
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    invoke-direct {p0, v1, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->a(Lrrrrrr/ccrrrr;I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_4
    const/4 v1, 0x1

    goto :goto_1

    :cond_5
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    if-eqz v0, :cond_6

    iget v0, v0, Lrrrrrr/ccrrrr;->mHapticDataOffset:I
    :try_end_2
    .catch Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    if-eq v0, p1, :cond_7

    :cond_6
    :try_start_3
    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d(I)Lrrrrrr/ccrrrr;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    :cond_7
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    if-eqz v0, :cond_8

    iget v0, v0, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    add-int/lit16 v3, p1, 0x1000

    if-eq v0, v3, :cond_9

    :cond_8
    add-int/lit16 p1, p1, 0x1000

    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d(I)Lrrrrrr/ccrrrr;

    move-result-object p1

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;
    :try_end_3
    .catch Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :cond_9
    return v2

    :catch_1
    move-exception p1

    throw p1

    :catch_2
    move-exception p1

    throw p1

    :catch_3
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    :catch_4
    move-exception p1

    const-string v0, "MemoryMappedFileReader"

    invoke-virtual {p1}, Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/utils/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return v1
.end method

.method public close()V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044Aъъъ()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v0, 0x23

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0, v1}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    return-void
.end method

.method public getBlockOffset(J)J
    .locals 0

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget p2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr p2, p1

    mul-int p1, p1, p2

    sget p2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/16 p1, 0x59

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 p1, 0x2f

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public getBlockSizeMS()I
    .locals 3

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->g:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    if-eq v2, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    return v0
.end method

.method public getBufferForPlaybackPosition(I)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;
        }
    .end annotation

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044A044Aъъъъ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    if-eq v2, v1, :cond_1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/16 v1, 0x2f

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_1
    iget p1, p1, Lrrrrrr/ccrrrr;->mHapticDataOffset:I

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object v1, v1, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v1

    add-int/2addr p1, v1

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    invoke-virtual {v1}, Lcom/immersion/hapticmediasdk/models/HapticFileInformation;->getHapticDataLength()I

    move-result v1

    if-lt p1, v1, :cond_2

    return-object v0

    :cond_2
    :try_start_0
    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->h:I

    new-array v1, p1, [B

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v2

    const/4 v3, 0x0

    if-lt p1, v2, :cond_5

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object p1, p1, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result p1

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->h:I

    sub-int/2addr v2, p1

    iget-object v4, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object v4, v4, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4, v1, v3, p1}, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    if-lez v2, :cond_4

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    if-eqz v3, :cond_4

    iget-object v3, v3, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v3}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v3

    if-lt v3, v2, :cond_3

    goto :goto_0

    :cond_3
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget-object v2, v2, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v2

    :goto_0
    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->e:Lrrrrrr/ccrrrr;

    iget-object v3, v3, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v3, v1, p1, v2}, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    :cond_4
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->c()V

    return-object v1

    :cond_5
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->d:Lrrrrrr/ccrrrr;

    iget-object p1, p1, Lrrrrrr/ccrrrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->h:I

    invoke-virtual {p1, v1, v3, v2}, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method public getEncryptedHapticHeader()[B
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method

.method public getHapticBlockIndex(J)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getHapticFileInformation()Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
    .locals 1

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->i:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    return-object v0
.end method

.method public setBlockSizeMS(I)V
    .locals 1

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->g:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъъъъъ()I

    move-result p1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044Aъъъ()I

    move-result v0

    add-int/2addr v0, p1

    mul-int p1, p1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/16 p1, 0xf

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    return-void
.end method

.method public setBytesAvailable(I)V
    .locals 1

    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->f:I

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044Aъъъ()I

    move-result v0

    add-int/2addr p1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    mul-int p1, p1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъъ044Aъъъ:I

    rem-int/2addr p1, v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->b044Aъ044A044Aъъ()I

    move-result v0

    if-eq p1, v0, :cond_0

    const/16 p1, 0x3e

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044A044Aъъъ:I

    const/4 p1, 0x4

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->bъ044Aъъъъ:I

    :cond_0
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;->a()Z

    return-void
.end method
