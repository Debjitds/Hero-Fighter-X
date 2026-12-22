.class public Lcom/immersion/hapticmediasdk/utils/FileManager;
.super Ljava/lang/Object;


# static fields
.field public static final HAPTIC_STORAGE_FILENAME:Ljava/lang/String; = "dat.hapt"

.field public static final TAG:Ljava/lang/String; = "FileManager"

.field public static b0427042704270427Ч0427:I = 0x4b

.field public static b0427Ч04270427Ч0427:I = 0x1

.field public static bЧ042704270427Ч0427:I = 0x2

.field public static bЧЧЧЧ04270427:I


# instance fields
.field a:Landroid/content/Context;

.field private b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "divide by zero"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b:I

    iput-object p1, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->a:Landroid/content/Context;

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result p1

    iput p1, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b:I

    return-void
.end method

.method public static b0427ЧЧЧ04270427()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static bЧ0427ЧЧ04270427()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static bЧЧ04270427Ч0427()I
    .locals 1

    const/16 v0, 0x1c

    return v0
.end method


# virtual methods
.method public closeCloseable(Ljava/io/Closeable;)V
    .locals 2

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    add-int/2addr v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v1

    mul-int v0, v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧ0427ЧЧ04270427()I

    move-result v1

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    :cond_0
    if-eqz p1, :cond_1

    :try_start_0
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    throw p1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public deleteHapticStorage()V
    .locals 7

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/immersion/hapticmediasdk/utils/FileManager;->getInternalHapticPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v1

    sget v2, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧ042704270427Ч0427:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/16 v1, 0x3f

    sput v1, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "dat.hapt"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public getHapticStorageFile(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/immersion/hapticmediasdk/utils/FileManager;->getUniqueFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p1, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    sget v2, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    add-int/2addr v2, p1

    mul-int v2, v2, p1

    sget p1, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧ042704270427Ч0427:I

    rem-int/2addr v2, p1

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427ЧЧЧ04270427()I

    move-result p1

    if-eq v2, p1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result p1

    sput p1, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result p1

    sput p1, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    :cond_0
    new-instance p1, Ljava/io/File;

    const-string v2, "dat.hapt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public getInternalHapticPath()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v1

    sget v2, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧ042704270427Ч0427:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/16 v1, 0x41

    sput v1, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUniqueFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Ljava/security/MessageDigest;->update([BII)V

    new-instance p1, Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p1, v1, v0}, Ljava/math/BigInteger;-><init>(I[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sget v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    sget v3, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    add-int/2addr v3, v0

    mul-int v3, v3, v0

    sget v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧ042704270427Ч0427:I

    rem-int/2addr v3, v0

    sget v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    if-eq v3, v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    const/16 v0, 0x3b

    sput v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    :cond_0
    :try_start_1
    const-string v0, "%032x_%d"

    iget v3, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v2

    aput-object v3, v4, v1

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public makeOutputStream(Ljava/lang/String;)Ljava/io/BufferedOutputStream;
    .locals 7

    const/16 v0, 0x400

    new-array v0, v0, [B

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    sget v5, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    sget v6, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    add-int/2addr v6, v5

    mul-int v5, v5, v6

    sget v6, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧ042704270427Ч0427:I

    rem-int/2addr v5, v6

    if-eqz v5, :cond_0

    const/16 v5, 0x49

    sput v5, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v5

    sput v5, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    :cond_0
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/immersion/hapticmediasdk/utils/FileManager;->getUniqueFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "dat.hapt"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->a:Landroid/content/Context;

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :goto_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->available()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    invoke-virtual {p1, v0, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v0, p1

    move-object p1, v1

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    if-eqz p1, :cond_2

    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-direct {v1, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    :cond_2
    return-object v1
.end method

.method public makeOutputStreamForStreaming(Ljava/lang/String;)Ljava/io/BufferedOutputStream;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/immersion/hapticmediasdk/utils/FileManager;->getUniqueFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "dat.hapt"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :try_start_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/utils/FileManager;->a:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sget v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    sget v1, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427Ч04270427Ч0427:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧ042704270427Ч0427:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    if-eq v1, v0, :cond_0

    const/16 v0, 0x17

    sput v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->b0427042704270427Ч0427:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧ04270427Ч0427()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/utils/FileManager;->bЧЧЧЧ04270427:I

    :cond_0
    new-instance v0, Ljava/io/BufferedOutputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-object v0

    :catch_0
    move-exception p1

    throw p1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method
