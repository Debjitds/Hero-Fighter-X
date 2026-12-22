.class final Lc/m/x/a/gv/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/m/x/a/gv/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "a"
.end annotation


# static fields
.field public static final a:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x10100d0

    const v1, 0x10100d1

    const v2, 0x1010003

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lc/m/x/a/gv/g$a;->a:[I

    return-void
.end method
