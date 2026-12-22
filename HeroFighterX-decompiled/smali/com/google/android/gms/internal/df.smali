.class public abstract Lcom/google/android/gms/internal/df;
.super Ljava/lang/Object;


# instance fields
.field protected final lx:Lcom/google/android/gms/internal/dk;

.field private final ly:Ljava/lang/String;

.field private lz:Lcom/google/android/gms/internal/dm;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/df;->ly:Ljava/lang/String;

    new-instance p1, Lcom/google/android/gms/internal/dk;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/dk;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/df;->lx:Lcom/google/android/gms/internal/dk;

    return-void
.end method


# virtual methods
.method public B(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public a(JI)V
    .locals 0

    return-void
.end method

.method public final a(Lcom/google/android/gms/internal/dm;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/df;->lz:Lcom/google/android/gms/internal/dm;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/df;->aT()V

    :cond_0
    return-void
.end method

.method protected final a(Ljava/lang/String;JLjava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/df;->lx:Lcom/google/android/gms/internal/dk;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p4, v1, v2

    const-string v2, "Sending text message: %s to: %s"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/gms/internal/dk;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/google/android/gms/internal/df;->lz:Lcom/google/android/gms/internal/dm;

    iget-object v4, p0, Lcom/google/android/gms/internal/df;->ly:Ljava/lang/String;

    move-object v5, p1

    move-wide v6, p2

    move-object v8, p4

    invoke-interface/range {v3 .. v8}, Lcom/google/android/gms/internal/dm;->a(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method protected final aS()J
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/df;->lz:Lcom/google/android/gms/internal/dm;

    invoke-interface {v0}, Lcom/google/android/gms/internal/dm;->aR()J

    move-result-wide v0

    return-wide v0
.end method

.method public aT()V
    .locals 0

    return-void
.end method

.method public final getNamespace()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/df;->ly:Ljava/lang/String;

    return-object v0
.end method
