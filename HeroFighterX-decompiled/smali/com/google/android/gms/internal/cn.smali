.class public final Lcom/google/android/gms/internal/cn;
.super Ljava/lang/Object;


# static fields
.field private static final iA:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final iz:Ljava/util/concurrent/ThreadFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v7, Lcom/google/android/gms/internal/cn$2;

    invoke-direct {v7}, Lcom/google/android/gms/internal/cn$2;-><init>()V

    sput-object v7, Lcom/google/android/gms/internal/cn;->iz:Ljava/util/concurrent/ThreadFactory;

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/SynchronousQueue;

    const/4 v1, 0x1

    invoke-direct {v6, v1}, Ljava/util/concurrent/SynchronousQueue;-><init>(Z)V

    const/4 v1, 0x0

    const/16 v2, 0xa

    const-wide/16 v3, 0x41

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/google/android/gms/internal/cn;->iA:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public static execute(Ljava/lang/Runnable;)V
    .locals 2

    :try_start_0
    sget-object v0, Lcom/google/android/gms/internal/cn;->iA:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/google/android/gms/internal/cn$1;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/cn$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Too many background threads already running. Aborting task."

    invoke-static {v0, p0}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
