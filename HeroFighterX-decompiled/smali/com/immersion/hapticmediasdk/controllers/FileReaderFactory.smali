.class public Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "FileReaderFactory"

.field public static b044604460446ц0446ц:I = 0x2

.field public static b0446ц044604460446ц:I = 0x0

.field public static b0446ц0446ц0446ц:I = 0x48

.field public static bц0446ц04460446ц:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц0446ц0446ц:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bц04460446ц0446ц()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b044604460446ц0446ц:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц0446ц0446ц:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b044604460446ц0446ц:I

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1, p0}, Lcom/immersion/hapticmediasdk/utils/FileManager;->getHapticStorageFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_3

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object p0, p1

    :goto_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    new-instance p1, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {p1, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    if-nez p0, :cond_2

    return v0

    :cond_2
    invoke-static {p0}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->a(Ljava/nio/channels/FileChannel;)I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Ljava/lang/NullPointerException;-><init>()V

    throw p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц0446ц0446ц:I

    goto :goto_1

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_1
    return v0
.end method

.method private static a(Ljava/nio/channels/FileChannel;)I
    .locals 7

    const/4 v0, 0x4

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result v3

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bц04460446ц0446ц()I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result v4

    mul-int v3, v3, v4

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bц0446044604460446ц()I

    move-result v4

    rem-int/2addr v3, v4

    sget v4, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц044604460446ц:I

    if-eq v3, v4, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result v3

    sput v3, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц0446ц0446ц:I

    const/16 v3, 0x5d

    sput v3, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц044604460446ц:I

    :cond_0
    :try_start_1
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const-wide/16 v3, 0x10

    invoke-virtual {p0, v2, v3, v4}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v3

    if-eq v3, v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    add-int/lit8 v3, v2, 0x1c

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const-wide/16 v5, 0x0

    invoke-virtual {p0, v4, v5, v6}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result p0

    if-eq p0, v3, :cond_2

    return v1

    :cond_2
    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    const/16 p0, 0x14

    invoke-virtual {v4, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance p0, Lcom/immersion/content/HapticHeaderUtils;

    invoke-direct {p0}, Lcom/immersion/content/HapticHeaderUtils;-><init>()V

    invoke-virtual {p0, v4, v2}, Lcom/immersion/content/HeaderUtils;->setEncryptedHSI(Ljava/nio/ByteBuffer;I)V

    invoke-virtual {p0}, Lcom/immersion/content/HeaderUtils;->getMajorVersionNumber()I

    move-result p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return v1
.end method

.method public static b0446цц04460446ц()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static bц0446044604460446ц()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static bц04460446ц0446ц()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bццц04460446ц()I
    .locals 1

    const/16 v0, 0x2f

    return v0
.end method

.method public static getHapticFileReaderInstance(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;)Lcom/immersion/hapticmediasdk/controllers/IHapticFileReader;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->a(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, -0x1

    const-string v3, "FileReaderFactory"

    if-eq v1, v2, :cond_3

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    :try_start_1
    const-string p0, "Unsupported HAPT file version"

    invoke-static {v3, p0}, Lcom/immersion/hapticmediasdk/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_0
    new-instance v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;

    invoke-direct {v1, p0, p1, v2}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;-><init>(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;I)V

    return-object v1

    :cond_1
    new-instance v1, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;

    invoke-direct {v1, p0, p1, v2}, Lcom/immersion/hapticmediasdk/controllers/MemoryAlignedFileReader;-><init>(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;I)V

    return-object v1

    :cond_2
    new-instance v1, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;

    invoke-direct {v1, p0, p1}, Lcom/immersion/hapticmediasdk/controllers/MemoryMappedFileReader;-><init>(Ljava/lang/String;Lcom/immersion/hapticmediasdk/utils/FileManager;)V

    return-object v1

    :cond_3
    const-string p0, "Can\'t retrieve Major version! Not enough bytes available yet."

    invoke-static {v3, p0}, Lcom/immersion/hapticmediasdk/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Error;->printStackTrace()V

    sget p0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц0446ц0446ц:I

    sget p1, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bц0446ц04460446ц:I

    add-int/2addr p1, p0

    mul-int p1, p1, p0

    sget p0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b044604460446ц0446ц:I

    rem-int/2addr p1, p0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446цц04460446ц()I

    move-result p0

    if-eq p1, p0, :cond_4

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->b0446ц0446ц0446ц:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bццц04460446ц()I

    move-result p0

    sput p0, Lcom/immersion/hapticmediasdk/controllers/FileReaderFactory;->bц0446ц04460446ц:I

    :cond_4
    return-object v0
.end method
