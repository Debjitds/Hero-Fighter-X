.class final Lc/m/x/a/gv/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lc/m/x/a/gv/b;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final a:[I

.field final b:I

.field final c:I

.field final d:Ljava/lang/String;

.field final e:I

.field final f:I

.field final g:Ljava/lang/CharSequence;

.field final h:I

.field final i:Ljava/lang/CharSequence;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc/m/x/a/gv/c;

    invoke-direct {v0}, Lc/m/x/a/gv/c;-><init>()V

    sput-object v0, Lc/m/x/a/gv/b;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lc/m/x/a/gv/b;->a:[I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lc/m/x/a/gv/b;->b:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lc/m/x/a/gv/b;->c:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/m/x/a/gv/b;->d:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lc/m/x/a/gv/b;->e:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lc/m/x/a/gv/b;->f:I

    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    iput-object v0, p0, Lc/m/x/a/gv/b;->g:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lc/m/x/a/gv/b;->h:I

    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    iput-object p1, p0, Lc/m/x/a/gv/b;->i:Ljava/lang/CharSequence;

    return-void
.end method

.method public constructor <init>(Lc/m/x/a/gv/a;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lc/m/x/a/gv/a;->b:Lc/m/x/a/gv/a$a;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v3, v0, Lc/m/x/a/gv/a$a;->i:Ljava/util/ArrayList;

    if-eqz v3, :cond_0

    iget-object v3, v0, Lc/m/x/a/gv/a$a;->i:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/2addr v2, v3

    :cond_0
    iget-object v0, v0, Lc/m/x/a/gv/a$a;->a:Lc/m/x/a/gv/a$a;

    goto :goto_0

    :cond_1
    iget v0, p1, Lc/m/x/a/gv/a;->d:I

    mul-int/lit8 v0, v0, 0x7

    add-int/2addr v0, v2

    new-array v0, v0, [I

    iput-object v0, p0, Lc/m/x/a/gv/b;->a:[I

    iget-boolean v0, p1, Lc/m/x/a/gv/a;->k:Z

    if-eqz v0, :cond_6

    iget-object v0, p1, Lc/m/x/a/gv/a;->b:Lc/m/x/a/gv/a$a;

    const/4 v2, 0x0

    :goto_1
    if-eqz v0, :cond_5

    iget-object v3, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v4, v2, 0x1

    iget v5, v0, Lc/m/x/a/gv/a$a;->c:I

    aput v5, v3, v2

    iget-object v3, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v5, v2, 0x2

    iget-object v6, v0, Lc/m/x/a/gv/a$a;->d:Lc/m/x/a/gv/d;

    if-eqz v6, :cond_2

    iget-object v6, v0, Lc/m/x/a/gv/a$a;->d:Lc/m/x/a/gv/d;

    iget v6, v6, Lc/m/x/a/gv/d;->mIndex:I

    goto :goto_2

    :cond_2
    const/4 v6, -0x1

    :goto_2
    aput v6, v3, v4

    iget-object v3, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v4, v2, 0x3

    iget v6, v0, Lc/m/x/a/gv/a$a;->e:I

    aput v6, v3, v5

    iget-object v3, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v5, v2, 0x4

    iget v6, v0, Lc/m/x/a/gv/a$a;->f:I

    aput v6, v3, v4

    iget-object v3, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v4, v2, 0x5

    iget v6, v0, Lc/m/x/a/gv/a$a;->g:I

    aput v6, v3, v5

    iget-object v3, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v5, v2, 0x6

    iget v6, v0, Lc/m/x/a/gv/a$a;->h:I

    aput v6, v3, v4

    iget-object v3, v0, Lc/m/x/a/gv/a$a;->i:Ljava/util/ArrayList;

    if-eqz v3, :cond_3

    iget-object v3, v0, Lc/m/x/a/gv/a$a;->i:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    iget-object v4, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v2, v2, 0x7

    aput v3, v4, v5

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_4

    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    iget-object v6, v0, Lc/m/x/a/gv/a$a;->i:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/m/x/a/gv/d;

    iget v6, v6, Lc/m/x/a/gv/d;->mIndex:I

    aput v6, v5, v2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_3
    iget-object v3, p0, Lc/m/x/a/gv/b;->a:[I

    aput v1, v3, v5

    add-int/lit8 v2, v2, 0x7

    :cond_4
    iget-object v0, v0, Lc/m/x/a/gv/a$a;->a:Lc/m/x/a/gv/a$a;

    goto :goto_1

    :cond_5
    iget v0, p1, Lc/m/x/a/gv/a;->i:I

    iput v0, p0, Lc/m/x/a/gv/b;->b:I

    iget v0, p1, Lc/m/x/a/gv/a;->j:I

    iput v0, p0, Lc/m/x/a/gv/b;->c:I

    iget-object v0, p1, Lc/m/x/a/gv/a;->m:Ljava/lang/String;

    iput-object v0, p0, Lc/m/x/a/gv/b;->d:Ljava/lang/String;

    iget v0, p1, Lc/m/x/a/gv/a;->o:I

    iput v0, p0, Lc/m/x/a/gv/b;->e:I

    iget v0, p1, Lc/m/x/a/gv/a;->p:I

    iput v0, p0, Lc/m/x/a/gv/b;->f:I

    iget-object v0, p1, Lc/m/x/a/gv/a;->q:Ljava/lang/CharSequence;

    iput-object v0, p0, Lc/m/x/a/gv/b;->g:Ljava/lang/CharSequence;

    iget v0, p1, Lc/m/x/a/gv/a;->r:I

    iput v0, p0, Lc/m/x/a/gv/b;->h:I

    iget-object p1, p1, Lc/m/x/a/gv/a;->s:Ljava/lang/CharSequence;

    iput-object p1, p0, Lc/m/x/a/gv/b;->i:Ljava/lang/CharSequence;

    return-void

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Not on back stack"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Lc/m/x/a/gv/j;)Lc/m/x/a/gv/a;
    .locals 11

    new-instance v0, Lc/m/x/a/gv/a;

    invoke-direct {v0, p1}, Lc/m/x/a/gv/a;-><init>(Lc/m/x/a/gv/j;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    iget-object v4, p0, Lc/m/x/a/gv/b;->a:[I

    array-length v4, v4

    if-ge v2, v4, :cond_4

    new-instance v4, Lc/m/x/a/gv/a$a;

    invoke-direct {v4}, Lc/m/x/a/gv/a$a;-><init>()V

    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v6, v2, 0x1

    aget v5, v5, v2

    iput v5, v4, Lc/m/x/a/gv/a$a;->c:I

    sget-boolean v5, Lc/m/x/a/gv/j;->a:Z

    const-string v7, "Instantiate "

    const-string v8, "FragmentManager"

    if-eqz v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " op #"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " base fragment #"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lc/m/x/a/gv/b;->a:[I

    aget v9, v9, v6

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v9, v2, 0x2

    aget v5, v5, v6

    if-ltz v5, :cond_1

    iget-object v6, p1, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc/m/x/a/gv/d;

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    iput-object v5, v4, Lc/m/x/a/gv/a$a;->d:Lc/m/x/a/gv/d;

    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v6, v2, 0x3

    aget v5, v5, v9

    iput v5, v4, Lc/m/x/a/gv/a$a;->e:I

    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v9, v2, 0x4

    aget v5, v5, v6

    iput v5, v4, Lc/m/x/a/gv/a$a;->f:I

    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v6, v2, 0x5

    aget v5, v5, v9

    iput v5, v4, Lc/m/x/a/gv/a$a;->g:I

    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v9, v2, 0x6

    aget v5, v5, v6

    iput v5, v4, Lc/m/x/a/gv/a$a;->h:I

    iget-object v5, p0, Lc/m/x/a/gv/b;->a:[I

    add-int/lit8 v2, v2, 0x7

    aget v5, v5, v9

    if-lez v5, :cond_3

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v6, v4, Lc/m/x/a/gv/a$a;->i:Ljava/util/ArrayList;

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_3

    sget-boolean v9, Lc/m/x/a/gv/j;->a:Z

    if-eqz v9, :cond_2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " set remove fragment #"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lc/m/x/a/gv/b;->a:[I

    aget v10, v10, v2

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v9, p1, Lc/m/x/a/gv/j;->f:Ljava/util/ArrayList;

    iget-object v10, p0, Lc/m/x/a/gv/b;->a:[I

    aget v10, v10, v2

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lc/m/x/a/gv/d;

    iget-object v10, v4, Lc/m/x/a/gv/a$a;->i:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v4}, Lc/m/x/a/gv/a;->a(Lc/m/x/a/gv/a$a;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_4
    iget p1, p0, Lc/m/x/a/gv/b;->b:I

    iput p1, v0, Lc/m/x/a/gv/a;->i:I

    iget p1, p0, Lc/m/x/a/gv/b;->c:I

    iput p1, v0, Lc/m/x/a/gv/a;->j:I

    iget-object p1, p0, Lc/m/x/a/gv/b;->d:Ljava/lang/String;

    iput-object p1, v0, Lc/m/x/a/gv/a;->m:Ljava/lang/String;

    iget p1, p0, Lc/m/x/a/gv/b;->e:I

    iput p1, v0, Lc/m/x/a/gv/a;->o:I

    const/4 p1, 0x1

    iput-boolean p1, v0, Lc/m/x/a/gv/a;->k:Z

    iget v1, p0, Lc/m/x/a/gv/b;->f:I

    iput v1, v0, Lc/m/x/a/gv/a;->p:I

    iget-object v1, p0, Lc/m/x/a/gv/b;->g:Ljava/lang/CharSequence;

    iput-object v1, v0, Lc/m/x/a/gv/a;->q:Ljava/lang/CharSequence;

    iget v1, p0, Lc/m/x/a/gv/b;->h:I

    iput v1, v0, Lc/m/x/a/gv/a;->r:I

    iget-object v1, p0, Lc/m/x/a/gv/b;->i:Ljava/lang/CharSequence;

    iput-object v1, v0, Lc/m/x/a/gv/a;->s:Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lc/m/x/a/gv/a;->a(I)V

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    iget-object p2, p0, Lc/m/x/a/gv/b;->a:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    iget p2, p0, Lc/m/x/a/gv/b;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lc/m/x/a/gv/b;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lc/m/x/a/gv/b;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget p2, p0, Lc/m/x/a/gv/b;->e:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lc/m/x/a/gv/b;->f:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lc/m/x/a/gv/b;->g:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    iget p2, p0, Lc/m/x/a/gv/b;->h:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lc/m/x/a/gv/b;->i:Ljava/lang/CharSequence;

    invoke-static {p2, p1, v0}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    return-void
.end method
