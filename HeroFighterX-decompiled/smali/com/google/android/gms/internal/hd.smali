.class public final Lcom/google/android/gms/internal/hd;
.super Lcom/google/android/gms/internal/gr;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/hd$a;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/google/android/gms/internal/he;


# instance fields
.field private final AM:Landroid/os/Bundle;

.field private final AN:Lcom/google/android/gms/internal/hf;

.field private final AO:Lcom/google/android/gms/maps/model/LatLng;

.field private final AP:F

.field private final AQ:Lcom/google/android/gms/maps/model/LatLngBounds;

.field private final AR:Ljava/lang/String;

.field private final AS:Landroid/net/Uri;

.field private final AT:Z

.field private final AU:F

.field private final AV:I

.field private final AW:J

.field private final AX:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/gx;",
            ">;"
        }
    .end annotation
.end field

.field private final AY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/google/android/gms/internal/gx;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final AZ:Ljava/util/TimeZone;

.field private Ba:Ljava/util/Locale;

.field private Bb:Lcom/google/android/gms/internal/hh;

.field final kg:I

.field private final uS:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/he;

    invoke-direct {v0}, Lcom/google/android/gms/internal/he;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/hd;->CREATOR:Lcom/google/android/gms/internal/he;

    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/util/List;Landroid/os/Bundle;Lcom/google/android/gms/internal/hf;Lcom/google/android/gms/maps/model/LatLng;FLcom/google/android/gms/maps/model/LatLngBounds;Ljava/lang/String;Landroid/net/Uri;ZFIJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/gx;",
            ">;",
            "Landroid/os/Bundle;",
            "Lcom/google/android/gms/internal/hf;",
            "Lcom/google/android/gms/maps/model/LatLng;",
            "F",
            "Lcom/google/android/gms/maps/model/LatLngBounds;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "ZFIJ)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/internal/gr;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/hd;->kg:I

    iput-object p2, p0, Lcom/google/android/gms/internal/hd;->uS:Ljava/lang/String;

    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/hd;->AX:Ljava/util/List;

    iput-object p4, p0, Lcom/google/android/gms/internal/hd;->AM:Landroid/os/Bundle;

    iput-object p5, p0, Lcom/google/android/gms/internal/hd;->AN:Lcom/google/android/gms/internal/hf;

    iput-object p6, p0, Lcom/google/android/gms/internal/hd;->AO:Lcom/google/android/gms/maps/model/LatLng;

    iput p7, p0, Lcom/google/android/gms/internal/hd;->AP:F

    iput-object p8, p0, Lcom/google/android/gms/internal/hd;->AQ:Lcom/google/android/gms/maps/model/LatLngBounds;

    iput-object p9, p0, Lcom/google/android/gms/internal/hd;->AR:Ljava/lang/String;

    iput-object p10, p0, Lcom/google/android/gms/internal/hd;->AS:Landroid/net/Uri;

    iput-boolean p11, p0, Lcom/google/android/gms/internal/hd;->AT:Z

    iput p12, p0, Lcom/google/android/gms/internal/hd;->AU:F

    iput p13, p0, Lcom/google/android/gms/internal/hd;->AV:I

    iput-wide p14, p0, Lcom/google/android/gms/internal/hd;->AW:J

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p4}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-static {p3}, Lcom/google/android/gms/internal/gx;->aq(Ljava/lang/String;)Lcom/google/android/gms/internal/gx;

    move-result-object p5

    invoke-virtual {p4, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p5, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/hd;->AY:Ljava/util/Map;

    iget-object p1, p0, Lcom/google/android/gms/internal/hd;->AR:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/hd;->AZ:Ljava/util/TimeZone;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/hd;->Ba:Ljava/util/Locale;

    iput-object p1, p0, Lcom/google/android/gms/internal/hd;->Bb:Lcom/google/android/gms/internal/hh;

    return-void
.end method

.method private ar(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->Bb:Lcom/google/android/gms/internal/hh;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/google/android/gms/internal/hd$a$a;

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->uS:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Lcom/google/android/gms/internal/hd$a$a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/hh;->a(Lcom/google/android/gms/internal/hd$a$a;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public dW()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/gx;",
            ">;"
        }
    .end annotation

    const-string v0, "getTypes"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->AX:Ljava/util/List;

    return-object v0
.end method

.method public dX()Lcom/google/android/gms/maps/model/LatLng;
    .locals 1

    const-string v0, "getLatLng"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->AO:Lcom/google/android/gms/maps/model/LatLng;

    return-object v0
.end method

.method public dY()F
    .locals 1

    const-string v0, "getLevelNumber"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget v0, p0, Lcom/google/android/gms/internal/hd;->AP:F

    return v0
.end method

.method public dZ()Lcom/google/android/gms/maps/model/LatLngBounds;
    .locals 1

    const-string v0, "getViewport"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->AQ:Lcom/google/android/gms/maps/model/LatLngBounds;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public ea()Landroid/net/Uri;
    .locals 1

    const-string v0, "getWebsiteUri"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->AS:Landroid/net/Uri;

    return-object v0
.end method

.method public eb()Z
    .locals 1

    const-string v0, "isPermanentlyClosed"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/hd;->AT:Z

    return v0
.end method

.method public ec()I
    .locals 1

    const-string v0, "getPriceLevel"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget v0, p0, Lcom/google/android/gms/internal/hd;->AV:I

    return v0
.end method

.method public ed()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/hd;->AW:J

    return-wide v0
.end method

.method public ee()Landroid/os/Bundle;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->AM:Landroid/os/Bundle;

    return-object v0
.end method

.method public ef()Lcom/google/android/gms/internal/hf;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->AN:Lcom/google/android/gms/internal/hf;

    return-object v0
.end method

.method public eg()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->AR:Ljava/lang/String;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/google/android/gms/internal/hd;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/google/android/gms/internal/hd;

    iget-object v1, p0, Lcom/google/android/gms/internal/hd;->uS:Ljava/lang/String;

    iget-object v3, p1, Lcom/google/android/gms/internal/hd;->uS:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/internal/hd;->Ba:Ljava/util/Locale;

    iget-object v3, p1, Lcom/google/android/gms/internal/hd;->Ba:Ljava/util/Locale;

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/ee;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-wide v3, p0, Lcom/google/android/gms/internal/hd;->AW:J

    iget-wide v5, p1, Lcom/google/android/gms/internal/hd;->AW:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    const-string v0, "getId"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->uS:Ljava/lang/String;

    return-object v0
.end method

.method public getRating()F
    .locals 1

    const-string v0, "getRating"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/hd;->ar(Ljava/lang/String;)V

    iget v0, p0, Lcom/google/android/gms/internal/hd;->AU:F

    return v0
.end method

.method public hashCode()I
    .locals 5

    iget-object v0, p0, Lcom/google/android/gms/internal/hd;->uS:Ljava/lang/String;

    iget-object v1, p0, Lcom/google/android/gms/internal/hd;->Ba:Ljava/util/Locale;

    iget-wide v2, p0, Lcom/google/android/gms/internal/hd;->AW:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    invoke-static {v3}, Lcom/google/android/gms/internal/ee;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/google/android/gms/internal/ee;->e(Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "id"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->uS:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "localization"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->AN:Lcom/google/android/gms/internal/hf;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "locale"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->Ba:Ljava/util/Locale;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "latlng"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->AO:Lcom/google/android/gms/maps/model/LatLng;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    iget v1, p0, Lcom/google/android/gms/internal/hd;->AP:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "levelNumber"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "viewport"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->AQ:Lcom/google/android/gms/maps/model/LatLngBounds;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "timeZone"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->AR:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    const-string v1, "websiteUri"

    iget-object v2, p0, Lcom/google/android/gms/internal/hd;->AS:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    iget-boolean v1, p0, Lcom/google/android/gms/internal/hd;->AT:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isPermanentlyClosed"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    iget v1, p0, Lcom/google/android/gms/internal/hd;->AV:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "priceLevel"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    iget-wide v1, p0, Lcom/google/android/gms/internal/hd;->AW:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestampSecs"

    invoke-virtual {v0, v2, v1}, Lcom/google/android/gms/internal/ee$a;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/android/gms/internal/ee$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ee$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/he;->a(Lcom/google/android/gms/internal/hd;Landroid/os/Parcel;I)V

    return-void
.end method
