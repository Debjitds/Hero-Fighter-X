.class public Lcom/adobe/air/FlashEGL14;
.super Ljava/lang/Object;
.source "FlashEGL14.java"

# interfaces
.implements Lcom/adobe/air/FlashEGL;


# static fields
.field private static EGL_BUFFER_DESTROYED:I = 0x3095

.field private static EGL_BUFFER_PRESERVED:I = 0x3094

.field private static EGL_CONTEXT_CLIENT_VERSION:I = 0x3098

.field private static EGL_COVERAGE_BUFFERS_NV:I = 0x30e0

.field private static EGL_COVERAGE_SAMPLES_NV:I = 0x30e1

.field private static EGL_OPENGL_ES2_BIT:I = 0x4

.field private static EGL_SWAP_BEHAVIOR:I = 0x3093

.field private static final MAX_CONFIGS:I = 0x64

.field private static TAG:Ljava/lang/String; = "FlashEGL14"

.field private static cfgAttrs:[I

.field private static fbPBufferSurfaceAttrs:[I

.field private static fbWindowSurfaceDefAttrs:[I

.field private static fbWindowSurfaceOffAttrs:[I

.field private static fbWindowSurfaceOnAttrs:[I


# instance fields
.field private kAlphaBits:I

.field private kBlueBits:I

.field private kColorBits:I

.field private kConfigId:I

.field private kCsaaSamp:I

.field private kDepthBits:I

.field private kGreenBits:I

.field private kMsaaSamp:I

.field private kNumElements:I

.field private kRedBits:I

.field private kStencilBits:I

.field private kSurfaceTypes:I

.field private kSwapPreserve:I

.field private kSwapPreserveDefault:I

.field private kSwapPreserveOff:I

.field private kSwapPreserveOn:I

.field private mEgl:Landroid/opengl/EGL14;

.field private mEglConfig:Landroid/opengl/EGLConfig;

.field private mEglConfigCount:I

.field private mEglConfigList:[Landroid/opengl/EGLConfig;

.field volatile mEglContext:Landroid/opengl/EGLContext;

.field private mEglDisplay:Landroid/opengl/EGLDisplay;

.field private mEglPbufferSurface:Landroid/opengl/EGLSurface;

.field private mEglSurface:Landroid/opengl/EGLSurface;

.field private mEglVersion:[I

.field private mEglWindowSurface:Landroid/opengl/EGLSurface;

.field private mIsARGBSurface:Z

.field private mIsBufferPreserve:Z

.field private mIsES3Device:Z

.field private mIsGPUOOM:Z

.field private mPbufferConfigCount:I

.field private mPixmapConfigCount:I

.field private mWindowConfigCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x9

    .line 53
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    const/16 v0, 0x3093

    const/16 v1, 0x3094

    const/16 v2, 0x3038

    .line 63
    filled-new-array {v0, v1, v2}, [I

    move-result-object v1

    sput-object v1, Lcom/adobe/air/FlashEGL14;->fbWindowSurfaceOnAttrs:[I

    const/16 v1, 0x3095

    .line 69
    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/adobe/air/FlashEGL14;->fbWindowSurfaceOffAttrs:[I

    .line 75
    filled-new-array {v2}, [I

    move-result-object v0

    sput-object v0, Lcom/adobe/air/FlashEGL14;->fbWindowSurfaceDefAttrs:[I

    const/16 v0, 0x40

    const/16 v1, 0x3056

    const/16 v3, 0x3057

    .line 81
    filled-new-array {v3, v0, v1, v0, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/adobe/air/FlashEGL14;->fbPBufferSurfaceAttrs:[I

    return-void

    :array_0
    .array-data 4
        0x3033
        -0x1
        0x3025
        -0x1
        0x3026
        -0x1
        0x3040
        0x4
        0x3038
    .end array-data
.end method

.method public constructor <init>()V
    .locals 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/adobe/air/FlashEGL14;->kSurfaceTypes:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/adobe/air/FlashEGL14;->kConfigId:I

    const/4 v2, 0x2

    iput v2, p0, Lcom/adobe/air/FlashEGL14;->kRedBits:I

    const/4 v3, 0x3

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kGreenBits:I

    const/4 v3, 0x4

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kBlueBits:I

    const/4 v3, 0x5

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kAlphaBits:I

    const/4 v3, 0x6

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kColorBits:I

    const/4 v3, 0x7

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kDepthBits:I

    const/16 v3, 0x8

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kStencilBits:I

    const/16 v3, 0x9

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kMsaaSamp:I

    const/16 v3, 0xa

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kCsaaSamp:I

    const/16 v3, 0xb

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kSwapPreserve:I

    const/16 v3, 0xc

    iput v3, p0, Lcom/adobe/air/FlashEGL14;->kNumElements:I

    .line 50
    iput v0, p0, Lcom/adobe/air/FlashEGL14;->kSwapPreserveDefault:I

    iput v1, p0, Lcom/adobe/air/FlashEGL14;->kSwapPreserveOn:I

    iput v2, p0, Lcom/adobe/air/FlashEGL14;->kSwapPreserveOff:I

    const/4 v1, 0x0

    .line 857
    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEgl:Landroid/opengl/EGL14;

    .line 858
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    .line 859
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 860
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 861
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    .line 862
    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    .line 863
    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    .line 864
    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglVersion:[I

    .line 865
    iput v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigCount:I

    .line 866
    iput v0, p0, Lcom/adobe/air/FlashEGL14;->mWindowConfigCount:I

    .line 867
    iput v0, p0, Lcom/adobe/air/FlashEGL14;->mPixmapConfigCount:I

    .line 868
    iput v0, p0, Lcom/adobe/air/FlashEGL14;->mPbufferConfigCount:I

    .line 869
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 870
    iput-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsARGBSurface:Z

    .line 871
    iput-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsGPUOOM:Z

    .line 872
    iput-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsBufferPreserve:Z

    .line 873
    iput-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsES3Device:Z

    return-void
.end method

.method private XX(II)I
    .locals 1

    .line 106
    iget v0, p0, Lcom/adobe/air/FlashEGL14;->kNumElements:I

    mul-int p1, p1, v0

    add-int/2addr p1, p2

    return p1
.end method

.method private checkEglError(Ljava/lang/String;)I
    .locals 4

    .line 817
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result p1

    const/16 v0, 0x3000

    if-eq p1, v0, :cond_2

    .line 820
    iget-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsGPUOOM:Z

    if-nez v0, :cond_2

    const/16 v0, 0x3003

    if-ne p1, v0, :cond_2

    .line 825
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_0

    .line 827
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 828
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    .line 829
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 830
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 834
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 835
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 836
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    .line 842
    :cond_0
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_1

    .line 844
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 845
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v1, v0, v0, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 846
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    :cond_1
    const/4 v0, 0x1

    .line 851
    iput-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsGPUOOM:Z

    :cond_2
    return p1
.end method


# virtual methods
.method public ChooseConfig(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;I[I)Z
    .locals 13

    .line 139
    invoke-virtual {p0}, Lcom/adobe/air/FlashEGL14;->IsEmulator()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move-object v1, p2

    move-object/from16 v3, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    .line 140
    invoke-static/range {v0 .. v7}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v0

    return v0

    :cond_0
    move-object v0, p2

    const/4 v7, 0x1

    .line 144
    new-array v5, v7, [I

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    .line 145
    invoke-static/range {v1 .. v6}, Landroid/opengl/EGL14;->eglGetConfigs(Landroid/opengl/EGLDisplay;[Landroid/opengl/EGLConfig;II[II)Z

    const/4 v8, 0x0

    .line 146
    aget v4, v5, v8

    .line 149
    new-array v2, v4, [Landroid/opengl/EGLConfig;

    .line 150
    invoke-static/range {v1 .. v6}, Landroid/opengl/EGL14;->eglGetConfigs(Landroid/opengl/EGLDisplay;[Landroid/opengl/EGLConfig;II[II)Z

    .line 153
    array-length v1, v0

    .line 154
    array-length v3, v0

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_1

    .line 155
    array-length v1, v0

    sub-int/2addr v1, v7

    :cond_1
    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v3, v4, :cond_6

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v1, :cond_3

    add-int/lit8 v9, v6, 0x1

    .line 162
    aget v10, v0, v9

    const/4 v11, -0x1

    if-eq v10, v11, :cond_2

    .line 164
    new-array v10, v7, [I

    .line 165
    aget-object v11, v2, v3

    aget v12, v0, v6

    invoke-static {p1, v11, v12, v10, v8}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 168
    aget v10, v10, v8

    aget v9, v0, v9

    and-int/2addr v10, v9

    if-ne v10, v9, :cond_3

    :cond_2
    add-int/lit8 v6, v6, 0x2

    goto :goto_1

    :cond_3
    if-ne v6, v1, :cond_5

    move/from16 v6, p4

    if-eqz p3, :cond_4

    if-ge v5, v6, :cond_4

    .line 180
    aget-object v9, v2, v3

    aput-object v9, p3, v5

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    move/from16 v6, p4

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 187
    :cond_6
    aput v5, p5, v8

    return v7
.end method

.method public CreateDummySurfaceAndContext()I
    .locals 15

    .line 333
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-ne v0, v1, :cond_0

    const/16 v0, 0x3008

    return v0

    .line 340
    :cond_0
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v2, 0x3000

    if-eq v0, v1, :cond_3

    .line 342
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_1

    .line 344
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    iget-object v3, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    return v2

    .line 348
    :cond_1
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_2

    .line 350
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    iget-object v3, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    return v2

    .line 354
    :cond_2
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 355
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 356
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    :cond_3
    const/4 v0, 0x1

    .line 360
    new-array v8, v0, [I

    .line 361
    new-array v6, v0, [Landroid/opengl/EGLConfig;

    .line 362
    sget-object v5, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    aput v0, v5, v0

    .line 363
    iget-object v4, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    const/4 v7, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/adobe/air/FlashEGL14;->ChooseConfig(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;I[I)Z

    .line 364
    sget-object v1, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    const/4 v4, -0x1

    aput v4, v1, v0

    const/4 v1, 0x0

    .line 366
    aget v4, v8, v1

    const/16 v5, 0x3006

    if-nez v4, :cond_4

    return v5

    :cond_4
    const/4 v4, 0x3

    .line 385
    new-array v7, v4, [I

    sget v8, Lcom/adobe/air/FlashEGL14;->EGL_CONTEXT_CLIENT_VERSION:I

    aput v8, v7, v1

    const/4 v8, 0x2

    aput v8, v7, v0

    const/16 v9, 0x3038

    aput v9, v7, v8

    .line 390
    iget-object v9, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    aget-object v10, v6, v1

    sget-object v11, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v9, v10, v11, v7, v1}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v9

    iput-object v9, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 391
    iget-object v9, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v10, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v9, v10, :cond_5

    return v5

    .line 396
    :cond_5
    const-string v9, "After creating dummy context for checking gl version"

    invoke-direct {p0, v9}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 397
    iget-object v9, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    aget-object v10, v6, v1

    sget-object v11, Lcom/adobe/air/FlashEGL14;->fbPBufferSurfaceAttrs:[I

    invoke-static {v9, v10, v11, v1}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v9

    .line 398
    const-string v10, "After eglCreatePbufferSurface for checking gl version"

    invoke-direct {p0, v10}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 399
    sget-object v10, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v9, v10, :cond_6

    return v5

    .line 404
    :cond_6
    iget-object v10, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v11, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v10, v9, v9, v11}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 405
    const-string v10, "After eglMakeCurrent for checking gl version"

    invoke-direct {p0, v10}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    const/16 v10, 0x1f02

    .line 406
    invoke-static {v10}, Landroid/opengl/GLES10;->glGetString(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_9

    .line 409
    new-instance v11, Ljava/util/Scanner;

    invoke-direct {v11, v10}, Ljava/util/Scanner;-><init>(Ljava/lang/String;)V

    .line 410
    const-string v10, "[^\\w\']+"

    invoke-virtual {v11, v10}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    .line 412
    :cond_7
    :goto_0
    invoke-virtual {v11}, Ljava/util/Scanner;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    .line 413
    invoke-virtual {v11}, Ljava/util/Scanner;->hasNextInt()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 414
    invoke-virtual {v11}, Ljava/util/Scanner;->nextInt()I

    move-result v10

    goto :goto_1

    .line 417
    :cond_8
    invoke-virtual {v11}, Ljava/util/Scanner;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 418
    invoke-virtual {v11}, Ljava/util/Scanner;->next()Ljava/lang/String;

    goto :goto_0

    :cond_9
    const/4 v10, 0x0

    :goto_1
    if-lt v10, v4, :cond_a

    const/4 v10, 0x1

    goto :goto_2

    :cond_a
    const/4 v10, 0x0

    .line 428
    :goto_2
    iget-object v11, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v12, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v13, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v14, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v11, v12, v13, v14}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 430
    iget-object v11, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v11, v9}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 431
    iget-object v9, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v11, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v9, v11}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 432
    sget-object v9, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v9, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    if-eqz v10, :cond_b

    .line 437
    aput v4, v7, v0

    .line 438
    const-string v4, "Before eglCreateContext es3"

    invoke-direct {p0, v4}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 440
    iget-object v4, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    aget-object v9, v6, v1

    sget-object v10, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v4, v9, v10, v7, v1}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v4

    iput-object v4, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 441
    const-string v4, "After eglCreateContext es3"

    invoke-direct {p0, v4}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 442
    iget-object v4, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v9, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v4, v9, :cond_b

    .line 443
    iput-boolean v0, v3, Lcom/adobe/air/FlashEGL14;->mIsES3Device:Z

    .line 446
    :cond_b
    iget-object v4, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v9, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v4, v9, :cond_c

    .line 448
    aput v8, v7, v0

    .line 449
    const-string v0, "Before eglCreateContext es2"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 450
    iget-object v0, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    aget-object v4, v6, v1

    sget-object v8, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v4, v8, v7, v1}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v0

    iput-object v0, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 451
    const-string v0, "After eglCreateContext es2"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 452
    iget-object v0, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v0, v4, :cond_c

    return v5

    .line 459
    :cond_c
    const-string v0, "Before eglCreatePbufferSurface"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 460
    iget-object v0, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    aget-object v4, v6, v1

    sget-object v6, Lcom/adobe/air/FlashEGL14;->fbPBufferSurfaceAttrs:[I

    invoke-static {v0, v4, v6, v1}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, v3, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    .line 461
    const-string v0, "After eglCreatePbufferSurface"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 463
    iget-object v0, v3, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v0, v1, :cond_d

    return v5

    .line 469
    :cond_d
    const-string v0, "Before eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 470
    iget-object v0, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, v3, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    iget-object v4, v3, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 471
    const-string v0, "After eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    return v2
.end method

.method public CreateGLContext(Z)I
    .locals 6

    .line 537
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    if-nez v0, :cond_0

    const/16 p1, 0x3005

    return p1

    .line 545
    :cond_0
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v2, 0x3000

    if-eq v0, v1, :cond_1

    if-nez p1, :cond_1

    return v2

    .line 553
    :cond_1
    iget-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsES3Device:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    .line 554
    :goto_0
    sget v1, Lcom/adobe/air/FlashEGL14;->EGL_CONTEXT_CLIENT_VERSION:I

    const/16 v3, 0x3038

    filled-new-array {v1, v0, v3}, [I

    move-result-object v0

    .line 556
    const-string v1, "After eglCreateContext"

    const-string v3, "Before eglCreateContext"

    const/4 v4, 0x0

    if-eqz p1, :cond_3

    .line 558
    iget-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 559
    invoke-direct {p0, v3}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 560
    iget-object v3, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v5, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    invoke-static {v3, v5, p1, v0, v4}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 561
    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 562
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v0, p1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 563
    const-string p1, "After eglDestroyContext"

    invoke-direct {p0, p1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    goto :goto_1

    .line 567
    :cond_3
    invoke-direct {p0, v3}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 568
    iget-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v3, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {p1, v3, v5, v0, v4}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object p1

    iput-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 569
    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 572
    :goto_1
    iget-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne p1, v0, :cond_4

    const/16 p1, 0x3006

    return p1

    .line 576
    :cond_4
    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    if-ne p1, v0, :cond_5

    .line 578
    const-string p1, "Before eglCreatePbufferSurface"

    invoke-direct {p0, p1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 579
    iget-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    sget-object v1, Lcom/adobe/air/FlashEGL14;->fbPBufferSurfaceAttrs:[I

    invoke-static {p1, v0, v1, v4}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    .line 580
    const-string p1, "After eglCreatePbufferSurface"

    invoke-direct {p0, p1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    :cond_5
    return v2
.end method

.method public CreateWindowSurface(Landroid/view/SurfaceView;I)I
    .locals 9

    .line 683
    iget-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsGPUOOM:Z

    if-eqz v0, :cond_0

    const/16 p1, 0x3003

    return p1

    .line 686
    :cond_0
    instance-of v0, p1, Lcom/adobe/air/AIRWindowSurfaceView;

    .line 688
    instance-of v1, p1, Lcom/adobe/flashruntime/air/VideoViewAIR;

    const/16 v2, 0x300d

    if-nez v1, :cond_1

    instance-of v1, p1, Lcom/adobe/air/AIRStage3DSurfaceView;

    if-nez v1, :cond_1

    if-nez v0, :cond_1

    return v2

    .line 696
    :cond_1
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v1, v3, :cond_2

    .line 699
    iget-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    iput-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 700
    invoke-virtual {p0}, Lcom/adobe/air/FlashEGL14;->MakeGLCurrent()I

    move-result p1

    return p1

    .line 705
    :cond_2
    iget v1, p0, Lcom/adobe/air/FlashEGL14;->kSwapPreserveOn:I

    const-string v3, "After eglCreateWindowSurface"

    const-string v4, "Before eglCreateWindowSurface"

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne p2, v1, :cond_3

    .line 707
    invoke-direct {p0, v4}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 708
    iget-object p2, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v7

    sget-object v8, Lcom/adobe/air/FlashEGL14;->fbWindowSurfaceOnAttrs:[I

    invoke-static {p2, v1, v7, v8, v6}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object p2

    iput-object p2, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 709
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne p2, v1, :cond_4

    .line 710
    invoke-direct {p0, v3}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    :goto_0
    const/4 p2, 0x0

    goto :goto_1

    .line 713
    :cond_3
    iget v1, p0, Lcom/adobe/air/FlashEGL14;->kSwapPreserveOff:I

    if-ne p2, v1, :cond_4

    .line 715
    invoke-direct {p0, v4}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 716
    iget-object p2, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v7

    sget-object v8, Lcom/adobe/air/FlashEGL14;->fbWindowSurfaceOffAttrs:[I

    invoke-static {p2, v1, v7, v8, v6}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object p2

    iput-object p2, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 717
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne p2, v1, :cond_4

    .line 718
    invoke-direct {p0, v3}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    goto :goto_0

    :cond_4
    const/4 p2, 0x1

    .line 722
    :goto_1
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    sget-object v7, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v1, v7, :cond_6

    .line 725
    invoke-direct {p0, v4}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 726
    iget-object p2, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v4

    sget-object v7, Lcom/adobe/air/FlashEGL14;->fbWindowSurfaceDefAttrs:[I

    invoke-static {p2, v1, v4, v7, v6}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object p2

    iput-object p2, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 727
    invoke-direct {p0, v3}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    move-result p2

    const/16 v1, 0x3000

    if-eq p2, v1, :cond_5

    return p2

    :cond_5
    const/4 p2, 0x1

    .line 734
    :cond_6
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v1, v3, :cond_7

    return v2

    .line 742
    :cond_7
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_8

    .line 746
    check-cast p1, Lcom/adobe/air/AIRWindowSurfaceView;

    invoke-virtual {p1, p0}, Lcom/adobe/air/AIRWindowSurfaceView;->setFlashEGL(Lcom/adobe/air/FlashEGL;)V

    .line 750
    invoke-virtual {p1}, Lcom/adobe/air/AIRWindowSurfaceView;->getActivityWrapper()Lcom/adobe/air/AndroidActivityWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/adobe/air/AndroidActivityWrapper;->getActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 754
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x22

    .line 755
    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 760
    :cond_8
    filled-new-array {v6}, [I

    move-result-object p1

    .line 761
    iput-boolean v6, p0, Lcom/adobe/air/FlashEGL14;->mIsBufferPreserve:Z

    if-eqz p2, :cond_a

    .line 762
    iget-object p2, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    sget v1, Lcom/adobe/air/FlashEGL14;->EGL_SWAP_BEHAVIOR:I

    invoke-static {p2, v0, v1, p1, v6}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 763
    aget p1, p1, v6

    sget p2, Lcom/adobe/air/FlashEGL14;->EGL_BUFFER_PRESERVED:I

    if-ne p1, p2, :cond_9

    goto :goto_2

    :cond_9
    const/4 v5, 0x0

    :goto_2
    iput-boolean v5, p0, Lcom/adobe/air/FlashEGL14;->mIsBufferPreserve:Z

    .line 769
    :cond_a
    invoke-virtual {p0}, Lcom/adobe/air/FlashEGL14;->MakeGLCurrent()I

    move-result p1

    return p1
.end method

.method public DestroyGLContext()Z
    .locals 4

    .line 513
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 518
    :cond_0
    const-string v0, "DestroyGLContext: Before eglMakeCurrent for noSurface"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 519
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 520
    const-string v0, "DestroyGLContext: After eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 522
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_1

    .line 523
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 524
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    .line 527
    :cond_1
    const-string v0, "Before eglDestroyContext"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 528
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    move-result v0

    .line 529
    const-string v1, "After eglDestroyContext"

    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 530
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public DestroyWindowSurface()Z
    .locals 6

    .line 774
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_4

    .line 777
    const-string v0, "Before eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 778
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 780
    const-string v0, "After eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    move-result v1

    const/16 v3, 0x3000

    if-eq v3, v1, :cond_0

    return v2

    .line 783
    :cond_0
    const-string v1, "Before eglDestroySurface (window)"

    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 784
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    invoke-static {v1, v4}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 785
    const-string v1, "After eglDestroySurface (window)"

    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    move-result v1

    if-eq v3, v1, :cond_1

    return v2

    .line 788
    :cond_1
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    iget-object v4, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    if-ne v1, v4, :cond_2

    .line 789
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 790
    :cond_2
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 792
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v1, v4, :cond_3

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v1, v4, :cond_3

    .line 794
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 795
    iget-object v4, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v5, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v4, v1, v1, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 796
    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    move-result v0

    if-eq v3, v0, :cond_3

    return v2

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    return v2
.end method

.method public FlashEGL14()V
    .locals 2

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEgl:Landroid/opengl/EGL14;

    .line 92
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    .line 93
    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    .line 94
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 95
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    .line 96
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 97
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    const/4 v0, 0x0

    .line 98
    iput-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsARGBSurface:Z

    return-void
.end method

.method public GetConfigs(ZZ)[I
    .locals 10

    .line 228
    iget v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigCount:I

    iget v1, p0, Lcom/adobe/air/FlashEGL14;->kNumElements:I

    mul-int v1, v1, v0

    new-array v1, v1, [I

    const/4 v2, 0x1

    .line 229
    new-array v8, v2, [I

    .line 230
    new-array v9, v2, [I

    .line 233
    new-array v0, v0, [Landroid/opengl/EGLConfig;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    .line 235
    const-string v0, "Before eglChooseConfig"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 236
    iget-object v4, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v5, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    iget-object v6, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    iget v7, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigCount:I

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/adobe/air/FlashEGL14;->ChooseConfig(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;I[I)Z

    .line 237
    const-string v0, "After eglChooseConfig"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 239
    aget v4, v8, v0

    iput v4, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigCount:I

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_5

    .line 242
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3033

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 243
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kSurfaceTypes:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 245
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kConfigId:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aput v5, v1, v6

    .line 247
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3024

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 248
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kRedBits:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 250
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3023

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 251
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kGreenBits:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 253
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3022

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 254
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kBlueBits:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 256
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3021

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 257
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kAlphaBits:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 259
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3020

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 260
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kColorBits:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 262
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3025

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 263
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kDepthBits:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 265
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3026

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 266
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kStencilBits:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    .line 268
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kCsaaSamp:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aput v0, v1, v6

    .line 269
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kMsaaSamp:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aput v0, v1, v6

    if-eqz p1, :cond_0

    .line 272
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    sget v8, Lcom/adobe/air/FlashEGL14;->EGL_COVERAGE_SAMPLES_NV:I

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 273
    aget v6, v9, v0

    if-eq v6, v2, :cond_1

    .line 274
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kCsaaSamp:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    goto :goto_1

    .line 277
    :cond_0
    iget-object v6, v3, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v7, v7, v5

    const/16 v8, 0x3031

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/EGL14;->eglGetConfigAttrib(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I[II)Z

    .line 278
    aget v6, v9, v0

    if-eq v6, v2, :cond_1

    .line 279
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kMsaaSamp:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aget v7, v9, v0

    aput v7, v1, v6

    :cond_1
    :goto_1
    if-eqz p2, :cond_4

    .line 284
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kSwapPreserve:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    iget-object v7, v3, Lcom/adobe/air/FlashEGL14;->mEglVersion:[I

    aget v8, v7, v0

    if-gt v8, v2, :cond_2

    aget v7, v7, v2

    const/4 v8, 0x3

    if-le v7, v8, :cond_3

    :cond_2
    iget v7, v3, Lcom/adobe/air/FlashEGL14;->kSurfaceTypes:I

    invoke-direct {p0, v5, v7}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v7

    aget v7, v1, v7

    sget v8, Lcom/adobe/air/FlashEGL14;->EGL_BUFFER_PRESERVED:I

    and-int/2addr v7, v8

    if-eqz v7, :cond_3

    const/4 v7, 0x1

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    :goto_2
    aput v7, v1, v6

    goto :goto_3

    .line 287
    :cond_4
    iget v6, v3, Lcom/adobe/air/FlashEGL14;->kSwapPreserve:I

    invoke-direct {p0, v5, v6}, Lcom/adobe/air/FlashEGL14;->XX(II)I

    move-result v6

    aput v0, v1, v6

    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_5
    return-object v1
.end method

.method public GetNumConfigs()[I
    .locals 11

    const/4 v0, 0x1

    .line 194
    new-array v6, v0, [I

    const/16 v1, 0x64

    .line 195
    new-array v4, v1, [Landroid/opengl/EGLConfig;

    .line 198
    iget-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v3, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    const/16 v5, 0x64

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/adobe/air/FlashEGL14;->ChooseConfig(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;I[I)Z

    const/4 v7, 0x0

    .line 199
    aget v8, v6, v7

    iput v8, v1, Lcom/adobe/air/FlashEGL14;->mEglConfigCount:I

    .line 203
    sget-object v3, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    const/4 v2, 0x4

    aput v2, v3, v0

    .line 204
    iget-object v2, v1, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-virtual/range {v1 .. v6}, Lcom/adobe/air/FlashEGL14;->ChooseConfig(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;I[I)Z

    .line 205
    aget v9, v6, v7

    iput v9, v1, Lcom/adobe/air/FlashEGL14;->mWindowConfigCount:I

    .line 209
    sget-object v3, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    const/4 v2, 0x2

    aput v2, v3, v0

    .line 210
    iget-object v2, v1, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-virtual/range {v1 .. v6}, Lcom/adobe/air/FlashEGL14;->ChooseConfig(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;I[I)Z

    .line 211
    aget v10, v6, v7

    iput v10, v1, Lcom/adobe/air/FlashEGL14;->mPixmapConfigCount:I

    .line 215
    sget-object v3, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    aput v0, v3, v0

    .line 216
    iget-object v2, v1, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-virtual/range {v1 .. v6}, Lcom/adobe/air/FlashEGL14;->ChooseConfig(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;I[I)Z

    .line 217
    aget v2, v6, v7

    filled-new-array {v8, v9, v10, v2}, [I

    move-result-object v3

    iput v2, v1, Lcom/adobe/air/FlashEGL14;->mPbufferConfigCount:I

    .line 221
    sget-object v2, Lcom/adobe/air/FlashEGL14;->cfgAttrs:[I

    const/4 v4, -0x1

    aput v4, v2, v0

    return-object v3
.end method

.method public GetSurfaceHeight()I
    .locals 5

    const/4 v0, 0x1

    .line 124
    new-array v0, v0, [I

    .line 125
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    const/16 v3, 0x3056

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v0, v4}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    .line 127
    aget v0, v0, v4

    return v0
.end method

.method public GetSurfaceWidth()I
    .locals 5

    const/4 v0, 0x1

    .line 116
    new-array v0, v0, [I

    .line 117
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    const/16 v3, 0x3057

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v0, v4}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    .line 119
    aget v0, v0, v4

    return v0
.end method

.method public HasGLContext()Z
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public InitEGL()I
    .locals 5

    .line 480
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v2, 0x3000

    if-eq v0, v1, :cond_0

    return v2

    .line 487
    :cond_0
    new-instance v0, Landroid/opengl/EGL14;

    invoke-direct {v0}, Landroid/opengl/EGL14;-><init>()V

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEgl:Landroid/opengl/EGL14;

    .line 491
    const-string v0, "Before eglGetDisplay"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 492
    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    .line 493
    const-string v1, "After eglGetDisplay"

    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    move-result v1

    if-eq v2, v1, :cond_1

    return v1

    :cond_1
    const/4 v1, 0x2

    .line 499
    new-array v1, v1, [I

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglVersion:[I

    .line 500
    const-string v1, "Before eglInitialize"

    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 501
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v3, p0, Lcom/adobe/air/FlashEGL14;->mEglVersion:[I

    const/4 v4, 0x1

    invoke-static {v1, v3, v0, v3, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    .line 502
    const-string v0, "After eglInitialize"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    move-result v0

    if-eq v2, v0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public IsARGBSurface()Z
    .locals 1

    .line 807
    iget-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsARGBSurface:Z

    return v0
.end method

.method public IsBufferPreserve()Z
    .locals 1

    .line 812
    iget-boolean v0, p0, Lcom/adobe/air/FlashEGL14;->mIsBufferPreserve:Z

    return v0
.end method

.method public IsEmulator()Z
    .locals 2

    .line 132
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v1, "generic"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public MakeGLCurrent()I
    .locals 3

    .line 656
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v0, v1, :cond_0

    const/16 v0, 0x3006

    return v0

    .line 662
    :cond_0
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v0, v1, :cond_1

    const/16 v0, 0x300d

    return v0

    .line 668
    :cond_1
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-ne v0, v1, :cond_2

    const/16 v0, 0x3008

    return v0

    .line 674
    :cond_2
    const-string v0, "Before eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 675
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 676
    const-string v0, "After eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public ReleaseGPUResources()V
    .locals 4

    .line 601
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v0, v1, :cond_0

    return-void

    .line 607
    :cond_0
    const-string v0, "Before eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 608
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 609
    const-string v0, "After eglMakeCurrent"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 612
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEgl:Landroid/opengl/EGL14;

    monitor-enter v0

    .line 614
    :try_start_0
    const-string v1, "Before eglDestroySurface"

    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 615
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v1, v2, :cond_1

    .line 616
    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    invoke-static {v1, v2}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 617
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglWindowSurface:Landroid/opengl/EGLSurface;

    .line 619
    :cond_1
    const-string v1, "After eglDestroySurface (window)"

    invoke-direct {p0, v1}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 620
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 622
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_2

    .line 624
    const-string v0, "Before eglDestroySurface (pbuffer)"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 625
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 626
    const-string v0, "After eglDestroySurface (pbuffer)"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 627
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglPbufferSurface:Landroid/opengl/EGLSurface;

    .line 631
    :cond_2
    const-string v0, "Before eglDestroyContext"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 632
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 633
    const-string v0, "After eglDestroyContext"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 635
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglContext:Landroid/opengl/EGLContext;

    .line 636
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    return-void

    :catchall_0
    move-exception v1

    .line 620
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public SetConfig(I)Z
    .locals 2

    .line 296
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object v1, v1, p1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglConfigList:[Landroid/opengl/EGLConfig;

    aget-object p1, v0, p1

    iput-object p1, p0, Lcom/adobe/air/FlashEGL14;->mEglConfig:Landroid/opengl/EGLConfig;

    const/4 p1, 0x1

    return p1
.end method

.method public SwapEGLBuffers()V
    .locals 2

    const/16 v0, 0x3000

    .line 645
    invoke-virtual {p0}, Lcom/adobe/air/FlashEGL14;->MakeGLCurrent()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 649
    :cond_0
    const-string v0, "Before eglSwapBuffers"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    .line 650
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/adobe/air/FlashEGL14;->mEglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 651
    const-string v0, "After eglSwapBuffers"

    invoke-direct {p0, v0}, Lcom/adobe/air/FlashEGL14;->checkEglError(Ljava/lang/String;)I

    return-void
.end method

.method public TerminateEGL()V
    .locals 2

    .line 588
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEgl:Landroid/opengl/EGL14;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_0

    .line 591
    iget-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v0}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    .line 593
    :cond_0
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/adobe/air/FlashEGL14;->mEglDisplay:Landroid/opengl/EGLDisplay;

    return-void
.end method
