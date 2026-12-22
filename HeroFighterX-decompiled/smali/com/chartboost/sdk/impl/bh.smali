.class public final Lcom/chartboost/sdk/impl/bh;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bh$a;,
        Lcom/chartboost/sdk/impl/bh$b;
    }
.end annotation


# direct methods
.method public static a(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/chartboost/sdk/impl/bh;->b(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;Z)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chartboost/sdk/impl/bh;->c(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;Z)V

    return-void
.end method

.method public static a(ZLandroid/view/View;)V
    .locals 2

    const-wide/16 v0, 0xfa

    invoke-static {p0, p1, v0, v1}, Lcom/chartboost/sdk/impl/bh;->a(ZLandroid/view/View;J)V

    return-void
.end method

.method public static a(ZLandroid/view/View;J)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    if-eqz p0, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const/high16 p2, 0x3f800000    # 1.0f

    const/4 p3, 0x0

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    new-instance p0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p0, v0, p2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 p2, 0xfa

    invoke-virtual {p0, p2, p3}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    invoke-virtual {p1, p0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static b(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/chartboost/sdk/impl/bh;->c(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;Z)V

    return-void
.end method

.method private static b(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;Z)V
    .locals 8

    sget-object v0, Lcom/chartboost/sdk/impl/bh$b;->g:Lcom/chartboost/sdk/impl/bh$b;

    if-ne p0, v0, :cond_0

    if-eqz p2, :cond_3

    invoke-interface {p2, p1}, Lcom/chartboost/sdk/impl/bh$a;->a(Lcom/chartboost/sdk/Model/a;)V

    return-void

    :cond_0
    const-string v0, "AnimationManager"

    if-eqz p1, :cond_4

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bp;->f()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-static {}, Lcom/chartboost/sdk/e;->a()Lcom/chartboost/sdk/e;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/e;->d(Lcom/chartboost/sdk/Model/a;)V

    const-string p0, "Transition of impression canceled due to lack of view"

    invoke-static {v0, p0}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v2, Lcom/chartboost/sdk/impl/bh$1;

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/chartboost/sdk/impl/bh$1;-><init>(Landroid/view/View;Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;Z)V

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    const-string p0, "Transition of impression canceled due to lack of container"

    invoke-static {v0, p0}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private static c(Lcom/chartboost/sdk/impl/bh$b;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/impl/bh$a;Z)V
    .locals 25

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    new-instance v2, Landroid/view/animation/AnimationSet;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    new-instance v4, Landroid/view/animation/AlphaAnimation;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    invoke-virtual {v2, v4}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const-string v4, "AnimationManager"

    if-eqz v0, :cond_17

    iget-object v6, v0, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    if-nez v6, :cond_0

    goto/16 :goto_10

    :cond_0
    iget-object v6, v0, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    invoke-virtual {v6}, Lcom/chartboost/sdk/impl/bp;->f()Landroid/view/View;

    move-result-object v6

    if-nez v6, :cond_1

    const-string v0, "Transition of impression canceled due to lack of view"

    :goto_0
    invoke-static {v4, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v4, v0, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v7, Lcom/chartboost/sdk/Model/a$d;->c:Lcom/chartboost/sdk/Model/a$d;

    if-eq v4, v7, :cond_2

    iget-object v4, v0, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v7, Lcom/chartboost/sdk/Model/a$d;->b:Lcom/chartboost/sdk/Model/a$d;

    if-ne v4, v7, :cond_3

    :cond_2
    iget-object v6, v0, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    :cond_3
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    sget-object v8, Lcom/chartboost/sdk/impl/bh$3;->a:[I

    invoke-virtual/range {p0 .. p0}, Lcom/chartboost/sdk/impl/bh$b;->ordinal()I

    move-result v9

    aget v8, v8, v9

    const/high16 v9, 0x40000000    # 2.0f

    const v10, 0x3ecccccd    # 0.4f

    const-wide/16 v11, 0xfa

    const/4 v13, 0x0

    const v14, 0x3e99999a    # 0.3f

    packed-switch v8, :pswitch_data_0

    goto/16 :goto_f

    :pswitch_0
    const-wide/16 v4, 0x0

    if-eqz p3, :cond_4

    new-instance v13, Landroid/view/animation/ScaleAnimation;

    const/16 v20, 0x1

    const/high16 v21, 0x3f000000    # 0.5f

    const v14, 0x3f19999a    # 0.6f

    const v15, 0x3f8ccccd    # 1.1f

    const v16, 0x3f19999a    # 0.6f

    const v17, 0x3f8ccccd    # 1.1f

    const/16 v18, 0x1

    const/high16 v19, 0x3f000000    # 0.5f

    invoke-direct/range {v13 .. v21}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    const/high16 v7, 0x43160000    # 150.0f

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v13, v8, v9}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v13, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    invoke-virtual {v13, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v13}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v14, Landroid/view/animation/ScaleAnimation;

    const/16 v21, 0x1

    const/high16 v22, 0x3f000000    # 0.5f

    const/high16 v15, 0x3f800000    # 1.0f

    const v16, 0x3f51745c

    const/high16 v17, 0x3f800000    # 1.0f

    const v18, 0x3f51745c

    const/16 v19, 0x1

    const/high16 v20, 0x3f000000    # 0.5f

    invoke-direct/range {v14 .. v22}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    const v4, 0x4247ffff    # 49.999996f

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v14, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v14, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    invoke-virtual {v14, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v14}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v15, Landroid/view/animation/ScaleAnimation;

    const/16 v22, 0x1

    const/high16 v23, 0x3f000000    # 0.5f

    const/high16 v16, 0x3f800000    # 1.0f

    const v17, 0x3f8e38e4

    const/high16 v18, 0x3f800000    # 1.0f

    const v19, 0x3f8e38e4

    const/16 v20, 0x1

    const/high16 v21, 0x3f000000    # 0.5f

    invoke-direct/range {v15 .. v23}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    const v4, 0x41c7fffb    # 24.99999f

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v15, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    const/high16 v4, 0x43480000    # 200.0f

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v15, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    invoke-virtual {v15, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v15}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    goto/16 :goto_f

    :cond_4
    new-instance v16, Landroid/view/animation/ScaleAnimation;

    const/16 v23, 0x1

    const/high16 v24, 0x3f000000    # 0.5f

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x0

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/high16 v22, 0x3f000000    # 0.5f

    invoke-direct/range {v16 .. v24}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    move-object/from16 v7, v16

    invoke-virtual {v7, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v7, v4, v5}, Landroid/view/animation/Animation;->setStartOffset(J)V

    :goto_1
    invoke-virtual {v7, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v7}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    goto/16 :goto_f

    :pswitch_1
    if-eqz p3, :cond_5

    neg-float v5, v4

    goto :goto_2

    :cond_5
    const/4 v5, 0x0

    :goto_2
    if-eqz p3, :cond_6

    const/4 v4, 0x0

    goto :goto_3

    :cond_6
    neg-float v4, v4

    :goto_3
    new-instance v7, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v7, v5, v4, v13, v13}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto :goto_7

    :pswitch_2
    if-eqz p3, :cond_7

    move v5, v4

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    :goto_4
    if-eqz p3, :cond_8

    const/4 v4, 0x0

    :cond_8
    new-instance v7, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v7, v5, v4, v13, v13}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto :goto_7

    :pswitch_3
    if-eqz p3, :cond_9

    neg-float v4, v7

    goto :goto_5

    :cond_9
    const/4 v4, 0x0

    :goto_5
    if-eqz p3, :cond_a

    const/4 v5, 0x0

    goto :goto_6

    :cond_a
    neg-float v5, v7

    :goto_6
    new-instance v7, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v7, v13, v13, v4, v5}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    :goto_7
    invoke-virtual {v7, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    goto :goto_1

    :pswitch_4
    if-eqz p3, :cond_b

    move v4, v7

    goto :goto_8

    :cond_b
    const/4 v4, 0x0

    :goto_8
    if-eqz p3, :cond_c

    const/4 v7, 0x0

    :cond_c
    new-instance v5, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v5, v13, v13, v4, v7}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    :goto_9
    invoke-virtual {v5, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v5, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v5}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    goto/16 :goto_f

    :pswitch_5
    if-eqz p3, :cond_d

    new-instance v15, Lcom/chartboost/sdk/impl/bm;

    div-float v18, v4, v9

    div-float v19, v7, v9

    const/16 v20, 0x1

    const/high16 v16, -0x3d900000    # -60.0f

    const/16 v17, 0x0

    invoke-direct/range {v15 .. v20}, Lcom/chartboost/sdk/impl/bm;-><init>(FFFFZ)V

    goto :goto_a

    :cond_d
    new-instance v16, Lcom/chartboost/sdk/impl/bm;

    div-float v19, v4, v9

    div-float v20, v7, v9

    const/16 v21, 0x1

    const/16 v17, 0x0

    const/high16 v18, 0x42700000    # 60.0f

    invoke-direct/range {v16 .. v21}, Lcom/chartboost/sdk/impl/bm;-><init>(FFFFZ)V

    move-object/from16 v15, v16

    :goto_a
    invoke-virtual {v15, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v15, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v15}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v8, Landroid/view/animation/ScaleAnimation;

    if-eqz p3, :cond_e

    invoke-direct {v8, v10, v5, v10, v5}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    goto :goto_b

    :cond_e
    invoke-direct {v8, v5, v10, v5, v10}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    :goto_b
    invoke-virtual {v8, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v8, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v8}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v5, Landroid/view/animation/TranslateAnimation;

    if-eqz p3, :cond_f

    neg-float v4, v4

    mul-float v4, v4, v10

    mul-float v7, v7, v14

    invoke-direct {v5, v4, v13, v7, v13}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto :goto_9

    :cond_f
    mul-float v7, v7, v14

    invoke-direct {v5, v13, v4, v13, v7}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto :goto_9

    :pswitch_6
    if-eqz p3, :cond_10

    new-instance v15, Lcom/chartboost/sdk/impl/bm;

    div-float v18, v4, v9

    div-float v19, v7, v9

    const/16 v20, 0x0

    const/high16 v16, -0x3d900000    # -60.0f

    const/16 v17, 0x0

    invoke-direct/range {v15 .. v20}, Lcom/chartboost/sdk/impl/bm;-><init>(FFFFZ)V

    goto :goto_c

    :cond_10
    new-instance v16, Lcom/chartboost/sdk/impl/bm;

    div-float v19, v4, v9

    div-float v20, v7, v9

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/high16 v18, 0x42700000    # 60.0f

    invoke-direct/range {v16 .. v21}, Lcom/chartboost/sdk/impl/bm;-><init>(FFFFZ)V

    move-object/from16 v15, v16

    :goto_c
    invoke-virtual {v15, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v15, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v15}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v8, Landroid/view/animation/ScaleAnimation;

    if-eqz p3, :cond_11

    invoke-direct {v8, v10, v5, v10, v5}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    goto :goto_d

    :cond_11
    invoke-direct {v8, v5, v10, v5, v10}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    :goto_d
    invoke-virtual {v8, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v8, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {v2, v8}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v5, Landroid/view/animation/TranslateAnimation;

    mul-float v4, v4, v14

    if-eqz p3, :cond_12

    neg-float v7, v7

    mul-float v7, v7, v10

    invoke-direct {v5, v4, v13, v7, v13}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_9

    :cond_12
    invoke-direct {v5, v13, v4, v13, v7}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto/16 :goto_9

    :pswitch_7
    new-instance v2, Landroid/view/animation/AlphaAnimation;

    if-eqz p3, :cond_13

    invoke-direct {v2, v13, v5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    goto :goto_e

    :cond_13
    invoke-direct {v2, v5, v13}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    :goto_e
    invoke-virtual {v2, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v2, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    new-instance v4, Landroid/view/animation/AnimationSet;

    invoke-direct {v4, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    invoke-virtual {v4, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move-object v2, v4

    :goto_f
    sget-object v3, Lcom/chartboost/sdk/impl/bh$b;->g:Lcom/chartboost/sdk/impl/bh$b;

    move-object/from16 v4, p0

    if-ne v4, v3, :cond_15

    if-eqz v1, :cond_14

    invoke-interface {v1, v0}, Lcom/chartboost/sdk/impl/bh$a;->a(Lcom/chartboost/sdk/Model/a;)V

    :cond_14
    return-void

    :cond_15
    if-eqz v1, :cond_16

    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->e()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/chartboost/sdk/impl/bh$2;

    invoke-direct {v4, v1, v0}, Lcom/chartboost/sdk/impl/bh$2;-><init>(Lcom/chartboost/sdk/impl/bh$a;Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {v3, v4, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_16
    invoke-virtual {v6, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void

    :cond_17
    :goto_10
    const-string v0, "Transition of impression canceled due to lack of container"

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
