.class public final Lcom/google/android/gms/internal/ib;
.super Lcom/google/android/gms/internal/es;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;
.implements Lcom/google/android/gms/plus/model/moments/ItemScope;


# static fields
.field public static final CREATOR:Lcom/google/android/gms/internal/ic;

.field private static final Ep:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/es$a<",
            "**>;>;"
        }
    .end annotation
.end field


# instance fields
.field private AI:Ljava/lang/String;

.field private EA:Lcom/google/android/gms/internal/ib;

.field private EB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation
.end field

.field private EC:Ljava/lang/String;

.field private ED:Ljava/lang/String;

.field private EE:Lcom/google/android/gms/internal/ib;

.field private EF:Ljava/lang/String;

.field private EG:Ljava/lang/String;

.field private EH:Ljava/lang/String;

.field private EI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation
.end field

.field private EJ:Ljava/lang/String;

.field private EK:Ljava/lang/String;

.field private EL:Ljava/lang/String;

.field private EM:Ljava/lang/String;

.field private EN:Ljava/lang/String;

.field private EO:Ljava/lang/String;

.field private EP:Ljava/lang/String;

.field private EQ:Ljava/lang/String;

.field private ER:Lcom/google/android/gms/internal/ib;

.field private ES:Ljava/lang/String;

.field private ET:Ljava/lang/String;

.field private EU:Ljava/lang/String;

.field private EV:Lcom/google/android/gms/internal/ib;

.field private EW:Lcom/google/android/gms/internal/ib;

.field private EX:Lcom/google/android/gms/internal/ib;

.field private EY:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation
.end field

.field private EZ:Ljava/lang/String;

.field private final Eq:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private Er:Lcom/google/android/gms/internal/ib;

.field private Es:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private Et:Lcom/google/android/gms/internal/ib;

.field private Eu:Ljava/lang/String;

.field private Ev:Ljava/lang/String;

.field private Ew:Ljava/lang/String;

.field private Ex:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation
.end field

.field private Ey:I

.field private Ez:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation
.end field

.field private Fa:Ljava/lang/String;

.field private Fb:Ljava/lang/String;

.field private Fc:Ljava/lang/String;

.field private Fd:Lcom/google/android/gms/internal/ib;

.field private Fe:Ljava/lang/String;

.field private Ff:Ljava/lang/String;

.field private Fg:Ljava/lang/String;

.field private Fh:Lcom/google/android/gms/internal/ib;

.field private Fi:Ljava/lang/String;

.field private Fj:Ljava/lang/String;

.field private Fk:Ljava/lang/String;

.field private Fl:Ljava/lang/String;

.field private iH:Ljava/lang/String;

.field private final kg:I

.field private mName:Ljava/lang/String;

.field private sJ:Ljava/lang/String;

.field private uS:Ljava/lang/String;

.field private xw:D

.field private xx:D


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/google/android/gms/internal/ic;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ic;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ib;->CREATOR:Lcom/google/android/gms/internal/ic;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ib;->Ep:Ljava/util/HashMap;

    const-string v1, "about"

    const/4 v2, 0x2

    const-class v3, Lcom/google/android/gms/internal/ib;

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x3

    const-string v2, "additionalName"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->h(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    const-string v2, "address"

    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x5

    const-string v2, "addressCountry"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x6

    const-string v2, "addressLocality"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x7

    const-string v2, "addressRegion"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x8

    const-string v2, "associated_media"

    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/es$a;->b(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x9

    const-string v2, "attendeeCount"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->d(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xa

    const-string v2, "attendees"

    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/es$a;->b(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xb

    const-string v2, "audio"

    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xc

    const-string v2, "author"

    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/es$a;->b(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xd

    const-string v2, "bestRating"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xe

    const-string v2, "birthDate"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xf

    const-string v2, "byArtist"

    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x10

    const-string v2, "caption"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x11

    const-string v2, "contentSize"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x12

    const-string v2, "contentUrl"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x13

    const-string v2, "contributor"

    invoke-static {v2, v1, v3}, Lcom/google/android/gms/internal/es$a;->b(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x14

    const-string v2, "dateCreated"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x15

    const-string v2, "dateModified"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x16

    const-string v2, "datePublished"

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "description"

    const/16 v2, 0x17

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "description"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "duration"

    const/16 v2, 0x18

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "duration"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "embedUrl"

    const/16 v2, 0x19

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "embedUrl"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "endDate"

    const/16 v2, 0x1a

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "endDate"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "familyName"

    const/16 v2, 0x1b

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "familyName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "gender"

    const/16 v2, 0x1c

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "gender"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "geo"

    const/16 v2, 0x1d

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "geo"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "givenName"

    const/16 v2, 0x1e

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "givenName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "height"

    const/16 v2, 0x1f

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "height"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "id"

    const/16 v2, 0x20

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "image"

    const/16 v2, 0x21

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "image"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "inAlbum"

    const/16 v2, 0x22

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "inAlbum"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "latitude"

    const/16 v2, 0x24

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->e(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "latitude"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "location"

    const/16 v2, 0x25

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "location"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "longitude"

    const/16 v2, 0x26

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->e(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "longitude"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "name"

    const/16 v2, 0x27

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "partOfTVSeries"

    const/16 v2, 0x28

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "partOfTVSeries"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "performers"

    const/16 v2, 0x29

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->b(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "performers"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "playerType"

    const/16 v2, 0x2a

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "playerType"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "postOfficeBoxNumber"

    const/16 v2, 0x2b

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "postOfficeBoxNumber"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "postalCode"

    const/16 v2, 0x2c

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "postalCode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "ratingValue"

    const/16 v2, 0x2d

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "ratingValue"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reviewRating"

    const/16 v2, 0x2e

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "reviewRating"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "startDate"

    const/16 v2, 0x2f

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "startDate"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "streetAddress"

    const/16 v2, 0x30

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "streetAddress"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "text"

    const/16 v2, 0x31

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "text"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "thumbnail"

    const/16 v2, 0x32

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/es$a;->a(Ljava/lang/String;ILjava/lang/Class;)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "thumbnail"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "thumbnailUrl"

    const/16 v2, 0x33

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "thumbnailUrl"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "tickerSymbol"

    const/16 v2, 0x34

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "tickerSymbol"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "type"

    const/16 v2, 0x35

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "type"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "url"

    const/16 v2, 0x36

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "url"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "width"

    const/16 v2, 0x37

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "width"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "worstRating"

    const/16 v2, 0x38

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/es$a;->g(Ljava/lang/String;I)Lcom/google/android/gms/internal/es$a;

    move-result-object v1

    const-string v2, "worstRating"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/es;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/ib;->kg:I

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Ljava/util/Set;ILcom/google/android/gms/internal/ib;Ljava/util/List;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Lcom/google/android/gms/internal/ib;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;DLcom/google/android/gms/internal/ib;DLjava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;I",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;I",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "D",
            "Lcom/google/android/gms/internal/ib;",
            "D",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/internal/es;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    iput p2, p0, Lcom/google/android/gms/internal/ib;->kg:I

    iput-object p3, p0, Lcom/google/android/gms/internal/ib;->Er:Lcom/google/android/gms/internal/ib;

    iput-object p4, p0, Lcom/google/android/gms/internal/ib;->Es:Ljava/util/List;

    iput-object p5, p0, Lcom/google/android/gms/internal/ib;->Et:Lcom/google/android/gms/internal/ib;

    iput-object p6, p0, Lcom/google/android/gms/internal/ib;->Eu:Ljava/lang/String;

    iput-object p7, p0, Lcom/google/android/gms/internal/ib;->Ev:Ljava/lang/String;

    iput-object p8, p0, Lcom/google/android/gms/internal/ib;->Ew:Ljava/lang/String;

    iput-object p9, p0, Lcom/google/android/gms/internal/ib;->Ex:Ljava/util/List;

    iput p10, p0, Lcom/google/android/gms/internal/ib;->Ey:I

    iput-object p11, p0, Lcom/google/android/gms/internal/ib;->Ez:Ljava/util/List;

    iput-object p12, p0, Lcom/google/android/gms/internal/ib;->EA:Lcom/google/android/gms/internal/ib;

    iput-object p13, p0, Lcom/google/android/gms/internal/ib;->EB:Ljava/util/List;

    iput-object p14, p0, Lcom/google/android/gms/internal/ib;->EC:Ljava/lang/String;

    iput-object p15, p0, Lcom/google/android/gms/internal/ib;->ED:Ljava/lang/String;

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EE:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p17

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EF:Ljava/lang/String;

    move-object/from16 p1, p18

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EG:Ljava/lang/String;

    move-object/from16 p1, p19

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EH:Ljava/lang/String;

    move-object/from16 p1, p20

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EI:Ljava/util/List;

    move-object/from16 p1, p21

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EJ:Ljava/lang/String;

    move-object/from16 p1, p22

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EK:Ljava/lang/String;

    move-object/from16 p1, p23

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EL:Ljava/lang/String;

    move-object/from16 p1, p24

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->sJ:Ljava/lang/String;

    move-object/from16 p1, p25

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EM:Ljava/lang/String;

    move-object/from16 p1, p26

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EN:Ljava/lang/String;

    move-object/from16 p1, p27

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EO:Ljava/lang/String;

    move-object/from16 p1, p28

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EP:Ljava/lang/String;

    move-object/from16 p1, p29

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EQ:Ljava/lang/String;

    move-object/from16 p1, p30

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->ER:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p31

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->ES:Ljava/lang/String;

    move-object/from16 p1, p32

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->ET:Ljava/lang/String;

    move-object/from16 p1, p33

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->uS:Ljava/lang/String;

    move-object/from16 p1, p34

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EU:Ljava/lang/String;

    move-object/from16 p1, p35

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EV:Lcom/google/android/gms/internal/ib;

    move-wide/from16 p1, p36

    iput-wide p1, p0, Lcom/google/android/gms/internal/ib;->xw:D

    move-object/from16 p1, p38

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EW:Lcom/google/android/gms/internal/ib;

    move-wide/from16 p1, p39

    iput-wide p1, p0, Lcom/google/android/gms/internal/ib;->xx:D

    move-object/from16 p1, p41

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->mName:Ljava/lang/String;

    move-object/from16 p1, p42

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EX:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p43

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EY:Ljava/util/List;

    move-object/from16 p1, p44

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EZ:Ljava/lang/String;

    move-object/from16 p1, p45

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fa:Ljava/lang/String;

    move-object/from16 p1, p46

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fb:Ljava/lang/String;

    move-object/from16 p1, p47

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fc:Ljava/lang/String;

    move-object/from16 p1, p48

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fd:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p49

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fe:Ljava/lang/String;

    move-object/from16 p1, p50

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Ff:Ljava/lang/String;

    move-object/from16 p1, p51

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fg:Ljava/lang/String;

    move-object/from16 p1, p52

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fh:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p53

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fi:Ljava/lang/String;

    move-object/from16 p1, p54

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fj:Ljava/lang/String;

    move-object/from16 p1, p55

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->AI:Ljava/lang/String;

    move-object/from16 p1, p56

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->iH:Ljava/lang/String;

    move-object/from16 p1, p57

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fk:Ljava/lang/String;

    move-object/from16 p1, p58

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;Lcom/google/android/gms/internal/ib;Ljava/util/List;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Lcom/google/android/gms/internal/ib;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;DLcom/google/android/gms/internal/ib;DLjava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ib;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;I",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "D",
            "Lcom/google/android/gms/internal/ib;",
            "D",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ib;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/internal/es;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/4 p1, 0x1

    iput p1, p0, Lcom/google/android/gms/internal/ib;->kg:I

    iput-object p2, p0, Lcom/google/android/gms/internal/ib;->Er:Lcom/google/android/gms/internal/ib;

    iput-object p3, p0, Lcom/google/android/gms/internal/ib;->Es:Ljava/util/List;

    iput-object p4, p0, Lcom/google/android/gms/internal/ib;->Et:Lcom/google/android/gms/internal/ib;

    iput-object p5, p0, Lcom/google/android/gms/internal/ib;->Eu:Ljava/lang/String;

    iput-object p6, p0, Lcom/google/android/gms/internal/ib;->Ev:Ljava/lang/String;

    iput-object p7, p0, Lcom/google/android/gms/internal/ib;->Ew:Ljava/lang/String;

    iput-object p8, p0, Lcom/google/android/gms/internal/ib;->Ex:Ljava/util/List;

    iput p9, p0, Lcom/google/android/gms/internal/ib;->Ey:I

    iput-object p10, p0, Lcom/google/android/gms/internal/ib;->Ez:Ljava/util/List;

    iput-object p11, p0, Lcom/google/android/gms/internal/ib;->EA:Lcom/google/android/gms/internal/ib;

    iput-object p12, p0, Lcom/google/android/gms/internal/ib;->EB:Ljava/util/List;

    iput-object p13, p0, Lcom/google/android/gms/internal/ib;->EC:Ljava/lang/String;

    iput-object p14, p0, Lcom/google/android/gms/internal/ib;->ED:Ljava/lang/String;

    iput-object p15, p0, Lcom/google/android/gms/internal/ib;->EE:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EF:Ljava/lang/String;

    move-object/from16 p1, p17

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EG:Ljava/lang/String;

    move-object/from16 p1, p18

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EH:Ljava/lang/String;

    move-object/from16 p1, p19

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EI:Ljava/util/List;

    move-object/from16 p1, p20

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EJ:Ljava/lang/String;

    move-object/from16 p1, p21

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EK:Ljava/lang/String;

    move-object/from16 p1, p22

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EL:Ljava/lang/String;

    move-object/from16 p1, p23

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->sJ:Ljava/lang/String;

    move-object/from16 p1, p24

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EM:Ljava/lang/String;

    move-object/from16 p1, p25

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EN:Ljava/lang/String;

    move-object/from16 p1, p26

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EO:Ljava/lang/String;

    move-object/from16 p1, p27

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EP:Ljava/lang/String;

    move-object/from16 p1, p28

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EQ:Ljava/lang/String;

    move-object/from16 p1, p29

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->ER:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p30

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->ES:Ljava/lang/String;

    move-object/from16 p1, p31

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->ET:Ljava/lang/String;

    move-object/from16 p1, p32

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->uS:Ljava/lang/String;

    move-object/from16 p1, p33

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EU:Ljava/lang/String;

    move-object/from16 p1, p34

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EV:Lcom/google/android/gms/internal/ib;

    move-wide/from16 p1, p35

    iput-wide p1, p0, Lcom/google/android/gms/internal/ib;->xw:D

    move-object/from16 p1, p37

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EW:Lcom/google/android/gms/internal/ib;

    move-wide/from16 p1, p38

    iput-wide p1, p0, Lcom/google/android/gms/internal/ib;->xx:D

    move-object/from16 p1, p40

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->mName:Ljava/lang/String;

    move-object/from16 p1, p41

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EX:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p42

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EY:Ljava/util/List;

    move-object/from16 p1, p43

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->EZ:Ljava/lang/String;

    move-object/from16 p1, p44

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fa:Ljava/lang/String;

    move-object/from16 p1, p45

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fb:Ljava/lang/String;

    move-object/from16 p1, p46

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fc:Ljava/lang/String;

    move-object/from16 p1, p47

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fd:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p48

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fe:Ljava/lang/String;

    move-object/from16 p1, p49

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Ff:Ljava/lang/String;

    move-object/from16 p1, p50

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fg:Ljava/lang/String;

    move-object/from16 p1, p51

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fh:Lcom/google/android/gms/internal/ib;

    move-object/from16 p1, p52

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fi:Ljava/lang/String;

    move-object/from16 p1, p53

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fj:Ljava/lang/String;

    move-object/from16 p1, p54

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->AI:Ljava/lang/String;

    move-object/from16 p1, p55

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->iH:Ljava/lang/String;

    move-object/from16 p1, p56

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fk:Ljava/lang/String;

    move-object/from16 p1, p57

    iput-object p1, p0, Lcom/google/android/gms/internal/ib;->Fl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected V(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method protected W(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected a(Lcom/google/android/gms/internal/es$a;)Z
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/es$a;->cq()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method protected b(Lcom/google/android/gms/internal/es$a;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p1}, Lcom/google/android/gms/internal/es$a;->cq()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown safe parcelable id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/gms/internal/es$a;->cq()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fl:Ljava/lang/String;

    return-object p1

    :pswitch_2
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fk:Ljava/lang/String;

    return-object p1

    :pswitch_3
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->iH:Ljava/lang/String;

    return-object p1

    :pswitch_4
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->AI:Ljava/lang/String;

    return-object p1

    :pswitch_5
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fj:Ljava/lang/String;

    return-object p1

    :pswitch_6
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fi:Ljava/lang/String;

    return-object p1

    :pswitch_7
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fh:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_8
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fg:Ljava/lang/String;

    return-object p1

    :pswitch_9
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Ff:Ljava/lang/String;

    return-object p1

    :pswitch_a
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fe:Ljava/lang/String;

    return-object p1

    :pswitch_b
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fd:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_c
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fc:Ljava/lang/String;

    return-object p1

    :pswitch_d
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fb:Ljava/lang/String;

    return-object p1

    :pswitch_e
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Fa:Ljava/lang/String;

    return-object p1

    :pswitch_f
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EZ:Ljava/lang/String;

    return-object p1

    :pswitch_10
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EY:Ljava/util/List;

    return-object p1

    :pswitch_11
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EX:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_12
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->mName:Ljava/lang/String;

    return-object p1

    :pswitch_13
    iget-wide v0, p0, Lcom/google/android/gms/internal/ib;->xx:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    :pswitch_14
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EW:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_15
    iget-wide v0, p0, Lcom/google/android/gms/internal/ib;->xw:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    :pswitch_16
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EV:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_17
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EU:Ljava/lang/String;

    return-object p1

    :pswitch_18
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->uS:Ljava/lang/String;

    return-object p1

    :pswitch_19
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->ET:Ljava/lang/String;

    return-object p1

    :pswitch_1a
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->ES:Ljava/lang/String;

    return-object p1

    :pswitch_1b
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->ER:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_1c
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EQ:Ljava/lang/String;

    return-object p1

    :pswitch_1d
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EP:Ljava/lang/String;

    return-object p1

    :pswitch_1e
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EO:Ljava/lang/String;

    return-object p1

    :pswitch_1f
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EN:Ljava/lang/String;

    return-object p1

    :pswitch_20
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EM:Ljava/lang/String;

    return-object p1

    :pswitch_21
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->sJ:Ljava/lang/String;

    return-object p1

    :pswitch_22
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EL:Ljava/lang/String;

    return-object p1

    :pswitch_23
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EK:Ljava/lang/String;

    return-object p1

    :pswitch_24
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EJ:Ljava/lang/String;

    return-object p1

    :pswitch_25
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EI:Ljava/util/List;

    return-object p1

    :pswitch_26
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EH:Ljava/lang/String;

    return-object p1

    :pswitch_27
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EG:Ljava/lang/String;

    return-object p1

    :pswitch_28
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EF:Ljava/lang/String;

    return-object p1

    :pswitch_29
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EE:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_2a
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->ED:Ljava/lang/String;

    return-object p1

    :pswitch_2b
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EC:Ljava/lang/String;

    return-object p1

    :pswitch_2c
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EB:Ljava/util/List;

    return-object p1

    :pswitch_2d
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->EA:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_2e
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Ez:Ljava/util/List;

    return-object p1

    :pswitch_2f
    iget p1, p0, Lcom/google/android/gms/internal/ib;->Ey:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_30
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Ex:Ljava/util/List;

    return-object p1

    :pswitch_31
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Ew:Ljava/lang/String;

    return-object p1

    :pswitch_32
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Ev:Ljava/lang/String;

    return-object p1

    :pswitch_33
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Eu:Ljava/lang/String;

    return-object p1

    :pswitch_34
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Et:Lcom/google/android/gms/internal/ib;

    return-object p1

    :pswitch_35
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Es:Ljava/util/List;

    return-object p1

    :pswitch_36
    iget-object p1, p0, Lcom/google/android/gms/internal/ib;->Er:Lcom/google/android/gms/internal/ib;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public cj()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/es$a<",
            "**>;>;"
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/ib;->Ep:Ljava/util/HashMap;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    instance-of v0, p1, Lcom/google/android/gms/internal/ib;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    check-cast p1, Lcom/google/android/gms/internal/ib;

    sget-object v2, Lcom/google/android/gms/internal/ib;->Ep:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/es$a;

    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ib;->a(Lcom/google/android/gms/internal/es$a;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ib;->a(Lcom/google/android/gms/internal/es$a;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ib;->b(Lcom/google/android/gms/internal/es$a;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ib;->b(Lcom/google/android/gms/internal/es$a;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    :cond_3
    return v1

    :cond_4
    invoke-virtual {p1, v3}, Lcom/google/android/gms/internal/ib;->a(Lcom/google/android/gms/internal/es$a;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v1

    :cond_5
    return v0
.end method

.method fa()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    return-object v0
.end method

.method fb()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Er:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fc()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Et:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fd()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Ex:Ljava/util/List;

    return-object v0
.end method

.method fe()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Ez:Ljava/util/List;

    return-object v0
.end method

.method ff()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EA:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fg()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EB:Ljava/util/List;

    return-object v0
.end method

.method fh()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EE:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fi()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EI:Ljava/util/List;

    return-object v0
.end method

.method fj()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->ER:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fk()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EV:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fl()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EW:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fm()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EX:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fn()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/internal/ib;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EY:Ljava/util/List;

    return-object v0
.end method

.method fo()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fd:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method fp()Lcom/google/android/gms/internal/ib;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fh:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public fq()Lcom/google/android/gms/internal/ib;
    .locals 0

    return-object p0
.end method

.method public synthetic freeze()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ib;->fq()Lcom/google/android/gms/internal/ib;

    move-result-object v0

    return-object v0
.end method

.method public getAbout()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Er:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getAdditionalName()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Es:Ljava/util/List;

    return-object v0
.end method

.method public getAddress()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Et:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getAddressCountry()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eu:Ljava/lang/String;

    return-object v0
.end method

.method public getAddressLocality()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Ev:Ljava/lang/String;

    return-object v0
.end method

.method public getAddressRegion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Ew:Ljava/lang/String;

    return-object v0
.end method

.method public getAssociated_media()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/plus/model/moments/ItemScope;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Ex:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public getAttendeeCount()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ib;->Ey:I

    return v0
.end method

.method public getAttendees()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/plus/model/moments/ItemScope;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Ez:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public getAudio()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EA:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getAuthor()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/plus/model/moments/ItemScope;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EB:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public getBestRating()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EC:Ljava/lang/String;

    return-object v0
.end method

.method public getBirthDate()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->ED:Ljava/lang/String;

    return-object v0
.end method

.method public getByArtist()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EE:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getCaption()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EF:Ljava/lang/String;

    return-object v0
.end method

.method public getContentSize()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EG:Ljava/lang/String;

    return-object v0
.end method

.method public getContentUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EH:Ljava/lang/String;

    return-object v0
.end method

.method public getContributor()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/plus/model/moments/ItemScope;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EI:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public getDateCreated()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EJ:Ljava/lang/String;

    return-object v0
.end method

.method public getDateModified()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EK:Ljava/lang/String;

    return-object v0
.end method

.method public getDatePublished()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EL:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->sJ:Ljava/lang/String;

    return-object v0
.end method

.method public getDuration()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EM:Ljava/lang/String;

    return-object v0
.end method

.method public getEmbedUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EN:Ljava/lang/String;

    return-object v0
.end method

.method public getEndDate()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EO:Ljava/lang/String;

    return-object v0
.end method

.method public getFamilyName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EP:Ljava/lang/String;

    return-object v0
.end method

.method public getGender()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EQ:Ljava/lang/String;

    return-object v0
.end method

.method public getGeo()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->ER:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getGivenName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->ES:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->ET:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->uS:Ljava/lang/String;

    return-object v0
.end method

.method public getImage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EU:Ljava/lang/String;

    return-object v0
.end method

.method public getInAlbum()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EV:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getLatitude()D
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ib;->xw:D

    return-wide v0
.end method

.method public getLocation()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EW:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getLongitude()D
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ib;->xx:D

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getPartOfTVSeries()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EX:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getPerformers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/gms/plus/model/moments/ItemScope;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EY:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public getPlayerType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->EZ:Ljava/lang/String;

    return-object v0
.end method

.method public getPostOfficeBoxNumber()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fa:Ljava/lang/String;

    return-object v0
.end method

.method public getPostalCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fb:Ljava/lang/String;

    return-object v0
.end method

.method public getRatingValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fc:Ljava/lang/String;

    return-object v0
.end method

.method public getReviewRating()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fd:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getStartDate()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fe:Ljava/lang/String;

    return-object v0
.end method

.method public getStreetAddress()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Ff:Ljava/lang/String;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fg:Ljava/lang/String;

    return-object v0
.end method

.method public getThumbnail()Lcom/google/android/gms/plus/model/moments/ItemScope;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fh:Lcom/google/android/gms/internal/ib;

    return-object v0
.end method

.method public getThumbnailUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fi:Ljava/lang/String;

    return-object v0
.end method

.method public getTickerSymbol()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fj:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->AI:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->iH:Ljava/lang/String;

    return-object v0
.end method

.method getVersionCode()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ib;->kg:I

    return v0
.end method

.method public getWidth()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fk:Ljava/lang/String;

    return-object v0
.end method

.method public getWorstRating()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Fl:Ljava/lang/String;

    return-object v0
.end method

.method public hasAbout()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAdditionalName()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAddress()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAddressCountry()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAddressLocality()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAddressRegion()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAssociated_media()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAttendeeCount()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAttendees()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAudio()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasAuthor()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasBestRating()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasBirthDate()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasByArtist()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0xf

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasCaption()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasContentSize()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasContentUrl()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasContributor()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasDateCreated()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasDateModified()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasDatePublished()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasDescription()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasDuration()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x18

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasEmbedUrl()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x19

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasEndDate()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x1a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasFamilyName()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x1b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasGender()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x1c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasGeo()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x1d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasGivenName()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasHeight()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x1f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasId()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x20

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasImage()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x21

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasInAlbum()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x22

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasLatitude()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x24

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasLocation()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x25

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasLongitude()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x26

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasName()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x27

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasPartOfTVSeries()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x28

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasPerformers()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x29

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasPlayerType()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x2a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasPostOfficeBoxNumber()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x2b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasPostalCode()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x2c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasRatingValue()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x2d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasReviewRating()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x2e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasStartDate()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x2f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasStreetAddress()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x30

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasText()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x31

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasThumbnail()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasThumbnailUrl()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x33

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasTickerSymbol()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x34

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasType()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x35

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasUrl()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x36

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasWidth()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x37

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hasWorstRating()Z
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ib;->Eq:Ljava/util/Set;

    const/16 v1, 0x38

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 4

    sget-object v0, Lcom/google/android/gms/internal/ib;->Ep:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/es$a;

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ib;->a(Lcom/google/android/gms/internal/es$a;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/google/android/gms/internal/es$a;->cq()I

    move-result v3

    add-int/2addr v1, v3

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ib;->b(Lcom/google/android/gms/internal/es$a;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method public isDataValid()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ic;->a(Lcom/google/android/gms/internal/ib;Landroid/os/Parcel;I)V

    return-void
.end method
