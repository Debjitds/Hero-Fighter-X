.class final enum Lcom/facebook/internal/LikeActionController$LikeDialogFeature;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/facebook/widget/FacebookDialog$DialogFeature;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/facebook/internal/LikeActionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "LikeDialogFeature"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/facebook/internal/LikeActionController$LikeDialogFeature;",
        ">;",
        "Lcom/facebook/widget/FacebookDialog$DialogFeature;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

.field public static final enum LIKE_DIALOG:Lcom/facebook/internal/LikeActionController$LikeDialogFeature;


# instance fields
.field private minVersion:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    const v1, 0x133529d

    const-string v2, "LIKE_DIALOG"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;->LIKE_DIALOG:Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    aput-object v0, v1, v3

    sput-object v1, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;->$VALUES:[Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;->minVersion:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/facebook/internal/LikeActionController$LikeDialogFeature;
    .locals 1

    const-class v0, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    return-object p0
.end method

.method public static values()[Lcom/facebook/internal/LikeActionController$LikeDialogFeature;
    .locals 1

    sget-object v0, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;->$VALUES:[Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    invoke-virtual {v0}, [Lcom/facebook/internal/LikeActionController$LikeDialogFeature;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/facebook/internal/LikeActionController$LikeDialogFeature;

    return-object v0
.end method


# virtual methods
.method public final getAction()Ljava/lang/String;
    .locals 1

    const-string v0, "com.facebook.platform.action.request.LIKE_DIALOG"

    return-object v0
.end method

.method public final getMinVersion()I
    .locals 1

    iget v0, p0, Lcom/facebook/internal/LikeActionController$LikeDialogFeature;->minVersion:I

    return v0
.end method
