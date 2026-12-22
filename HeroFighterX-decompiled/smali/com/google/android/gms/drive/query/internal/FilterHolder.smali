.class public Lcom/google/android/gms/drive/query/internal/FilterHolder;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/drive/query/internal/FilterHolder;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final kg:I

.field final rU:Lcom/google/android/gms/drive/query/internal/ComparisonFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/drive/query/internal/ComparisonFilter<",
            "*>;"
        }
    .end annotation
.end field

.field final rV:Lcom/google/android/gms/drive/query/internal/FieldOnlyFilter;

.field final rW:Lcom/google/android/gms/drive/query/internal/LogicalFilter;

.field final rX:Lcom/google/android/gms/drive/query/internal/NotFilter;

.field final rY:Lcom/google/android/gms/drive/query/internal/InFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/drive/query/internal/InFilter<",
            "*>;"
        }
    .end annotation
.end field

.field private final rZ:Lcom/google/android/gms/drive/query/Filter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/drive/query/internal/c;

    invoke-direct {v0}, Lcom/google/android/gms/drive/query/internal/c;-><init>()V

    sput-object v0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(ILcom/google/android/gms/drive/query/internal/ComparisonFilter;Lcom/google/android/gms/drive/query/internal/FieldOnlyFilter;Lcom/google/android/gms/drive/query/internal/LogicalFilter;Lcom/google/android/gms/drive/query/internal/NotFilter;Lcom/google/android/gms/drive/query/internal/InFilter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/google/android/gms/drive/query/internal/ComparisonFilter<",
            "*>;",
            "Lcom/google/android/gms/drive/query/internal/FieldOnlyFilter;",
            "Lcom/google/android/gms/drive/query/internal/LogicalFilter;",
            "Lcom/google/android/gms/drive/query/internal/NotFilter;",
            "Lcom/google/android/gms/drive/query/internal/InFilter<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->kg:I

    iput-object p2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rU:Lcom/google/android/gms/drive/query/internal/ComparisonFilter;

    iput-object p3, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rV:Lcom/google/android/gms/drive/query/internal/FieldOnlyFilter;

    iput-object p4, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rW:Lcom/google/android/gms/drive/query/internal/LogicalFilter;

    iput-object p5, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rX:Lcom/google/android/gms/drive/query/internal/NotFilter;

    iput-object p6, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rY:Lcom/google/android/gms/drive/query/internal/InFilter;

    if-eqz p2, :cond_0

    iput-object p2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rZ:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_0
    if-eqz p3, :cond_1

    iput-object p3, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rZ:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_1
    if-eqz p4, :cond_2

    iput-object p4, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rZ:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_2
    if-eqz p5, :cond_3

    iput-object p5, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rZ:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_3
    if-eqz p6, :cond_4

    iput-object p6, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rZ:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "At least one filter must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lcom/google/android/gms/drive/query/Filter;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->kg:I

    instance-of v0, p1, Lcom/google/android/gms/drive/query/internal/ComparisonFilter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/drive/query/internal/ComparisonFilter;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rU:Lcom/google/android/gms/drive/query/internal/ComparisonFilter;

    instance-of v2, p1, Lcom/google/android/gms/drive/query/internal/FieldOnlyFilter;

    if-eqz v2, :cond_1

    move-object v2, p1

    check-cast v2, Lcom/google/android/gms/drive/query/internal/FieldOnlyFilter;

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    iput-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rV:Lcom/google/android/gms/drive/query/internal/FieldOnlyFilter;

    instance-of v3, p1, Lcom/google/android/gms/drive/query/internal/LogicalFilter;

    if-eqz v3, :cond_2

    move-object v3, p1

    check-cast v3, Lcom/google/android/gms/drive/query/internal/LogicalFilter;

    goto :goto_2

    :cond_2
    move-object v3, v1

    :goto_2
    iput-object v3, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rW:Lcom/google/android/gms/drive/query/internal/LogicalFilter;

    instance-of v4, p1, Lcom/google/android/gms/drive/query/internal/NotFilter;

    if-eqz v4, :cond_3

    move-object v4, p1

    check-cast v4, Lcom/google/android/gms/drive/query/internal/NotFilter;

    goto :goto_3

    :cond_3
    move-object v4, v1

    :goto_3
    iput-object v4, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rX:Lcom/google/android/gms/drive/query/internal/NotFilter;

    instance-of v5, p1, Lcom/google/android/gms/drive/query/internal/InFilter;

    if-eqz v5, :cond_4

    move-object v1, p1

    check-cast v1, Lcom/google/android/gms/drive/query/internal/InFilter;

    :cond_4
    iput-object v1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rY:Lcom/google/android/gms/drive/query/internal/InFilter;

    if-nez v0, :cond_6

    if-nez v2, :cond_6

    if-nez v3, :cond_6

    if-nez v4, :cond_6

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid filter type or null filter."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_4
    iput-object p1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->rZ:Lcom/google/android/gms/drive/query/Filter;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/drive/query/internal/c;->a(Lcom/google/android/gms/drive/query/internal/FilterHolder;Landroid/os/Parcel;I)V

    return-void
.end method
