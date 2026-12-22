.class public Lcom/adobe/air/KeyEventData;
.super Ljava/lang/Object;
.source "KeyEventData.java"


# instance fields
.field mAlt:Z

.field mCtrl:Z

.field mFn:Z

.field mKeyAction:I

.field mKeyCode:I

.field mShift:Z

.field mSym:Z

.field mUnicode:I


# direct methods
.method public constructor <init>(IIIZZZZZ)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p1, p0, Lcom/adobe/air/KeyEventData;->mKeyAction:I

    .line 42
    iput p2, p0, Lcom/adobe/air/KeyEventData;->mKeyCode:I

    .line 43
    iput p3, p0, Lcom/adobe/air/KeyEventData;->mUnicode:I

    .line 44
    iput-boolean p4, p0, Lcom/adobe/air/KeyEventData;->mAlt:Z

    .line 45
    iput-boolean p5, p0, Lcom/adobe/air/KeyEventData;->mShift:Z

    .line 46
    iput-boolean p6, p0, Lcom/adobe/air/KeyEventData;->mSym:Z

    .line 47
    iput-boolean p7, p0, Lcom/adobe/air/KeyEventData;->mCtrl:Z

    .line 48
    iput-boolean p8, p0, Lcom/adobe/air/KeyEventData;->mFn:Z

    return-void
.end method
