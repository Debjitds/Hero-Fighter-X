.class public Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrrrrrr/crrcrr;,
        Lrrrrrr/rcrcrr;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "MemoryAlignedFileReader"

.field public static b0415ЕЕ0415ЕЕ:I = 0xa

.field public static bЕ041504150415ЕЕ:I = 0x1

.field public static bЕ0415Е0415ЕЕ:I = 0x0

.field public static bЕЕ04150415ЕЕ:I = 0x2

.field private static h:I = 0x50

.field private static i:I = 0x0

.field private static final k:I = 0x400

.field private static final l:I = 0xc00

.field private static final t:I = 0x10


# instance fields
.field private b:Ljava/io/File;

.field private c:Ljava/nio/channels/FileChannel;

.field private d:Lrrrrrr/rcrcrr;

.field private e:Lrrrrrr/rcrcrr;

.field private f:I

.field private g:I

.field private j:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

.field private m:Ljava/lang/String;

.field private n:Lcom/immersion/hapticmediasdk/utils/FileManager;

.field private o:Lcom/immersion/content/HeaderUtils;

.field private p:[B

.field private final q:Lcom/immersion/hapticmediasdk/utils/Profiler;

.field private r:I

.field private s:I


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/immersion/content/HeaderUtils;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->f:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->m:Ljava/lang/String;

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->p:[B

    new-instance v0, Lcom/immersion/hapticmediasdk/utils/Profiler;

    invoke-direct {v0}, Lcom/immersion/hapticmediasdk/utils/Profiler;-><init>()V

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->q:Lcom/immersion/hapticmediasdk/utils/Profiler;

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->m:Ljava/lang/String;

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v0, p1

    mul-int p1, p1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr p1, v0

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result p1

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 p1, 0x5c

    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    iput-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b04150415Е0415ЕЕ()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->f:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->m:Ljava/lang/String;

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->p:[B

    new-instance v0, Lcom/immersion/hapticmediasdk/utils/Profiler;

    invoke-direct {v0}, Lcom/immersion/hapticmediasdk/utils/Profiler;-><init>()V

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->q:Lcom/immersion/hapticmediasdk/utils/Profiler;

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->m:Ljava/lang/String;

    iput-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    new-instance p1, Lcom/immersion/content/HapticHeaderUtils;

    invoke-direct {p1}, Lcom/immersion/content/HapticHeaderUtils;-><init>()V

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    iput p3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->f:I

    return-void
.end method

.method private a(Lrrrrrr/rcrcrr;I)I
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v1, v0, :cond_0

    const/4 v0, 0x0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    iget v0, p1, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    iget-object p1, p1, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result p1

    sub-int/2addr p2, v0

    rem-int/2addr p2, p1

    return p2
.end method

.method private a()Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->j:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b:Ljava/io/File;

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->m:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/immersion/hapticmediasdk/utils/FileManager;->getHapticStorageFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    :goto_0
    iput-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b:Ljava/io/File;

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->m:Ljava/lang/String;

    if-eqz v2, :cond_2

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->m:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_1
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;

    if-nez v2, :cond_4

    new-instance v2, Ljava/io/RandomAccessFile;

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b:Ljava/io/File;

    const-string v4, "r"

    invoke-direct {v2, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, v2

    :cond_4
    :try_start_2
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-nez v2, :cond_6

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v2, v1, :cond_5

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v1, 0x60

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_5
    return v0

    :cond_6
    :try_start_3
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b()Z

    move-result v0
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return v0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    :catch_1
    move-object v2, v1

    :catch_2
    const-string v1, "MemoryAlignedFileReader"

    const-string v3, "FileNotFoundException"

    invoke-static {v1, v3}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    invoke-virtual {v1, v2}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1, v2}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    :goto_2
    return v0
.end method

.method private a(I)Z
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b04150415Е0415ЕЕ()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v0, v1, :cond_0

    const/16 v0, 0x1f

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v0, 0x11

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->g:I

    if-lt v0, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private b(I)I
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    if-eqz v0, :cond_1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/16 v1, 0x35

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v1, 0x55

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    invoke-virtual {v0, p1}, Lcom/immersion/content/HeaderUtils;->calculateByteOffsetIntoHapticData(I)I

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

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

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;

    const-wide/16 v4, 0x10

    invoke-virtual {v3, v2, v4, v5}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v3

    if-eq v3, v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    add-int/lit8 v3, v2, 0x1c

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iget-object v5, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;

    const-wide/16 v6, 0x0

    invoke-virtual {v5, v4, v6, v7}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v5

    if-eq v5, v3, :cond_1

    return v1

    :cond_1
    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->r:I

    iput v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->s:I

    const/16 v0, 0x14

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-array v0, v2, [B

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->p:[B

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->p:[B

    invoke-virtual {v0, v3, v1, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    invoke-virtual {v0, v4, v2}, Lcom/immersion/content/HeaderUtils;->setEncryptedHSI(Ljava/nio/ByteBuffer;I)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    invoke-virtual {v0}, Lcom/immersion/content/HeaderUtils;->calculateBlockSize()I

    move-result v0

    if-gtz v0, :cond_2

    return v1

    :cond_2
    mul-int/lit8 v0, v0, 0x2

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    invoke-virtual {v0}, Lcom/immersion/content/HeaderUtils;->calculateBlockRate()I

    move-result v0

    if-gtz v0, :cond_3

    return v1

    :cond_3
    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->h:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/4 v1, 0x1

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return v1
.end method

.method private static b(Lrrrrrr/rcrcrr;I)Z
    .locals 0

    iget p0, p0, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    if-ge p1, p0, :cond_1

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr p1, p0

    mul-int p1, p1, p0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е0415Е0415Е()I

    move-result p0

    rem-int/2addr p1, p0

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq p1, p0, :cond_0

    const/16 p0, 0x16

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static b04150415Е0415ЕЕ()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static b0415Е04150415ЕЕ()I
    .locals 1

    const/16 v0, 0x17

    return v0
.end method

.method public static b0415Е0415Е0415Е()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static bЕ04150415Е0415Е()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private c(I)I
    .locals 1

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->s:I

    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b(I)I

    move-result p1

    add-int/2addr v0, p1

    return v0
.end method

.method private c()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    if-eqz v0, :cond_0

    iget v0, v0, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    iput-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    div-int/lit8 v1, v1, 0x2

    add-int/lit16 v0, v0, 0x400

    sub-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d(I)Lrrrrrr/rcrcrr;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    :try_start_1
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/16 v0, 0x27

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    :try_start_2
    new-instance v0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {v0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/16 v0, 0x2d

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    return-void
.end method

.method private static c(Lrrrrrr/rcrcrr;I)Z
    .locals 1

    iget v0, p0, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    iget-object p0, p0, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p0}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result p0

    add-int/2addr v0, p0

    if-lt p1, v0, :cond_1

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr p1, p0

    mul-int p1, p1, p0

    sget p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr p1, p0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ04150415Е0415Е()I

    move-result p0

    const/4 v0, 0x1

    if-eq p1, p0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private d()I
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/immersion/content/HeaderUtils;->getNumChannels()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v2, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v1

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private d(I)Lrrrrrr/rcrcrr;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;
        }
    .end annotation

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->q:Lcom/immersion/hapticmediasdk/utils/Profiler;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/utils/Profiler;->startTiming()V

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->r:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_3

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->s:I

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->f()I

    move-result v2

    iget v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->r:I

    add-int/lit16 v4, p1, 0x400

    add-int/2addr v4, v2

    if-gt v4, v3, :cond_1

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v4, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v4, v3

    mul-int v4, v4, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v4, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v4, v3, :cond_0

    const/16 v3, 0x1f

    sput v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v3, 0x45

    sput v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    add-int/lit16 v2, v2, 0x400

    goto :goto_0

    :cond_1
    sub-int v2, v3, p1

    :goto_0
    add-int v3, p1, v2

    iget v4, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->g:I

    if-gt v3, v4, :cond_2

    iget-object v5, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;

    sget-object v6, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    add-int/2addr v0, p1

    int-to-long v7, v0

    int-to-long v9, v2

    invoke-virtual/range {v5 .. v10}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/MappedByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance v2, Lrrrrrr/rcrcrr;

    invoke-direct {v2, v1}, Lrrrrrr/rcrcrr;-><init>(Lrrrrrr/crrcrr;)V

    iput-object v0, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    iput p1, v2, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    return-object v2

    :cond_2
    new-instance p1, Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;

    const-string v0, "Not enough bytes available yet."

    invoke-direct {p1, v0}, Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-object v1
.end method

.method private static d(Lrrrrrr/rcrcrr;I)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b(Lrrrrrr/rcrcrr;I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c(Lrrrrrr/rcrcrr;I)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result p0

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr p1, p0

    mul-int p0, p0, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr p0, p1

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 p0, 0x18

    sput p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private e()V
    .locals 4

    const-string v0, "%%%%%%%%%%% logBufferState %%%%%%%%%%%"

    const-string v1, "MemoryAlignedFileReader"

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW capacity = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mCurrentMMW position = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW remaining = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW mHapticDataOffset = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget v2, v2, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mCurrentMMW mHapticDataOffset + position = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget v2, v2, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v3, v3, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v3}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "mCurrentMMW is null"

    :goto_0
    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "--------------------------------------"

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW capacity = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW position = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW remaining = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW mHapticDataOffset = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    iget v2, v2, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mNextMMW mHapticDataOffset + position = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b04150415Е0415ЕЕ()I

    move-result v3

    add-int/2addr v2, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    mul-int v2, v2, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v2, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v2, v3, :cond_1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v2

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v2

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_1
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    iget v2, v2, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    iget-object v3, v3, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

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

.method private static e(Lrrrrrr/rcrcrr;I)Z
    .locals 3

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v1, 0x3e

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    add-int/2addr v0, p1

    invoke-static {p0, v0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c(Lrrrrrr/rcrcrr;I)Z

    move-result p0

    return p0
.end method

.method private f()I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    add-int/lit16 v1, v0, 0x400

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    div-int/lit8 v2, v2, 0x2

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x10

    goto :goto_0

    :cond_0
    return v0
.end method


# virtual methods
.method public bufferAtPlaybackPosition(I)Z
    .locals 6

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b(I)I

    move-result p1

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->r:I

    if-lt p1, v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d(Lrrrrrr/rcrcrr;I)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    if-eqz v0, :cond_6

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d(Lrrrrrr/rcrcrr;I)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    invoke-static {v0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e(Lrrrrrr/rcrcrr;I)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c()V
    :try_end_0
    .catch Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    if-eqz v0, :cond_5

    iget-object v0, v0, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    invoke-direct {p0, v1, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->a(Lrrrrrr/rcrcrr;I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_5
    return v2

    :cond_6
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    if-eqz v0, :cond_7

    iget v0, v0, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    if-eq v0, p1, :cond_8

    :cond_7
    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d(I)Lrrrrrr/rcrcrr;

    move-result-object v0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    :cond_8
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;

    if-eqz v0, :cond_a

    iget v0, v0, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    div-int/lit8 v3, v3, 0x2
    :try_end_1
    .catch Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v4

    sget v5, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v4, v5

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v5

    mul-int v4, v4, v5

    sget v5, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v4, v5

    sget v5, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v4, v5, :cond_9

    const/16 v4, 0x62

    sput v4, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v4, 0x49

    sput v4, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_9
    add-int/lit16 v4, p1, 0x400

    sub-int/2addr v4, v3

    if-eq v0, v4, :cond_b

    :cond_a
    add-int/lit16 p1, p1, 0x400

    :try_start_2
    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d(I)Lrrrrrr/rcrcrr;

    move-result-object p1

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->e:Lrrrrrr/rcrcrr;
    :try_end_2
    .catch Lcom/immersion/hapticmediasdk/models/NotEnoughHapticBytesAvailableException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_b
    return v2

    :catch_0
    return v1
.end method

.method public close()V
    .locals 2

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->n:Lcom/immersion/hapticmediasdk/utils/FileManager;

    iget-object v1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0, v1}, Lcom/immersion/hapticmediasdk/utils/FileManager;->closeCloseable(Ljava/io/Closeable;)V

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->o:Lcom/immersion/content/HeaderUtils;

    invoke-virtual {v0}, Lcom/immersion/content/HeaderUtils;->dispose()V

    return-void
.end method

.method public getBlockOffset(J)J
    .locals 4

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->h:I

    int-to-long v0, v0

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v3, v2

    mul-int v2, v2, v3

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v2, v3

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v2

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v2, 0x28

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    rem-long/2addr p1, v0

    const-wide/16 v0, 0x10

    mul-long p1, p1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->h:I

    int-to-long v0, v0

    div-long/2addr p1, v0

    return-wide p1
.end method

.method public getBlockSizeMS()I
    .locals 3

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->h:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v2, v1

    mul-int v2, v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    if-eq v2, v1, :cond_0

    const/16 v1, 0x39

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    const/16 v1, 0x5e

    sput v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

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

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b(I)I

    move-result p1

    iget v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->r:I

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    sub-int/2addr v0, v2

    if-lt p1, v0, :cond_1

    return-object v1

    :cond_1
    :try_start_0
    new-array v0, v2, [B

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v2

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    if-ge v2, v3, :cond_2

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->c()V

    :cond_2
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget v3, v3, Lrrrrrr/rcrcrr;->mHapticDataOffset:I

    add-int/2addr v2, v3

    const/4 v3, 0x0

    if-lt v2, p1, :cond_3

    if-le v2, p1, :cond_6

    :cond_3
    sub-int/2addr p1, v2

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v2

    add-int/2addr p1, v2

    if-gez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_0

    :cond_4
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->limit()I

    move-result v2

    if-ge v2, p1, :cond_5

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object p1, p1, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->limit()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :cond_5
    :goto_0
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2, p1}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    :cond_6
    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object p1, p1, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sget v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    sget v4, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ041504150415ЕЕ:I

    add-int/2addr v4, v2

    mul-int v2, v2, v4

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е0415Е0415Е()I

    move-result v4

    rem-int/2addr v2, v4

    if-eqz v2, :cond_7

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v2

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v2

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_7
    :try_start_1
    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    sget v4, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    if-ge p1, v4, :cond_8

    goto :goto_1

    :cond_8
    move p1, v4

    :goto_1
    invoke-virtual {v2, v0, v3, p1}, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object p1, p1, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    iget-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d:Lrrrrrr/rcrcrr;

    iget-object v2, v2, Lrrrrrr/rcrcrr;->mMappedByteBuffer:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v2}, Ljava/nio/MappedByteBuffer;->position()I

    move-result v2

    sget v3, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->i:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    invoke-virtual {p1, v2}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1
.end method

.method public getEncryptedHapticHeader()[B
    .locals 1

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->p:[B

    return-object v0
.end method

.method public getHapticBlockIndex(J)I
    .locals 3

    long-to-int p2, p1

    invoke-direct {p0, p2}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b(I)I

    move-result p1

    iget p2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->f:I

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b04150415Е0415ЕЕ()I

    move-result v1

    add-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    const/4 v2, 0x2

    if-eq v0, v1, :cond_0

    sput v2, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    if-ne p2, v2, :cond_1

    div-int/lit8 p1, p1, 0x10

    return p1

    :cond_1
    iget p2, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->f:I

    const/4 v0, 0x3

    if-lt p2, v0, :cond_2

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->d()I

    move-result p2

    mul-int/lit8 p2, p2, 0x10

    div-int/2addr p1, p2

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public getHapticFileInformation()Lcom/immersion/hapticmediasdk/models/HapticFileInformation;
    .locals 1

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->j:Lcom/immersion/hapticmediasdk/models/HapticFileInformation;

    return-object v0
.end method

.method public setBlockSizeMS(I)V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b04150415Е0415ЕЕ()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕЕ04150415ЕЕ:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415ЕЕ0415ЕЕ:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->b0415Е04150415ЕЕ()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->bЕ0415Е0415ЕЕ:I

    :cond_0
    sput p1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->h:I

    return-void
.end method

.method public setBytesAvailable(I)V
    .locals 0

    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->g:I

    if-gtz p1, :cond_0

    iput p1, p0, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->g:I

    invoke-direct {p0}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;->a()Z

    :cond_0
    return-void
.end method
