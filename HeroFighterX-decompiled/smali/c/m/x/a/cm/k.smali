.class final Lc/m/x/a/cm/k;
.super Ljava/lang/Object;

# interfaces
.implements Lc/m/x/a/cm/g;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lc/m/x/a/cm/e;)Landroid/app/Notification;
    .locals 19

    move-object/from16 v0, p1

    new-instance v1, Lc/m/x/a/cm/m;

    iget-object v2, v0, Lc/m/x/a/cm/e;->a:Landroid/content/Context;

    iget-object v3, v0, Lc/m/x/a/cm/e;->r:Landroid/app/Notification;

    iget-object v4, v0, Lc/m/x/a/cm/e;->b:Ljava/lang/CharSequence;

    iget-object v5, v0, Lc/m/x/a/cm/e;->c:Ljava/lang/CharSequence;

    iget-object v6, v0, Lc/m/x/a/cm/e;->h:Ljava/lang/CharSequence;

    iget-object v7, v0, Lc/m/x/a/cm/e;->f:Landroid/widget/RemoteViews;

    iget v8, v0, Lc/m/x/a/cm/e;->i:I

    iget-object v9, v0, Lc/m/x/a/cm/e;->d:Landroid/app/PendingIntent;

    iget-object v10, v0, Lc/m/x/a/cm/e;->e:Landroid/app/PendingIntent;

    iget-object v11, v0, Lc/m/x/a/cm/e;->g:Landroid/graphics/Bitmap;

    iget v12, v0, Lc/m/x/a/cm/e;->n:I

    iget v13, v0, Lc/m/x/a/cm/e;->o:I

    iget-boolean v14, v0, Lc/m/x/a/cm/e;->p:Z

    iget-boolean v15, v0, Lc/m/x/a/cm/e;->k:Z

    move-object/from16 v16, v1

    iget v1, v0, Lc/m/x/a/cm/e;->j:I

    move/from16 v17, v1

    iget-object v1, v0, Lc/m/x/a/cm/e;->m:Ljava/lang/CharSequence;

    move/from16 v18, v17

    move-object/from16 v17, v1

    move-object/from16 v1, v16

    move/from16 v16, v18

    invoke-direct/range {v1 .. v17}, Lc/m/x/a/cm/m;-><init>(Landroid/content/Context;Landroid/app/Notification;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/widget/RemoteViews;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/graphics/Bitmap;IIZZILjava/lang/CharSequence;)V

    iget-object v2, v0, Lc/m/x/a/cm/e;->q:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/m/x/a/cm/b;

    iget v4, v3, Lc/m/x/a/cm/b;->a:I

    iget-object v5, v3, Lc/m/x/a/cm/b;->b:Ljava/lang/CharSequence;

    iget-object v3, v3, Lc/m/x/a/cm/b;->c:Landroid/app/PendingIntent;

    invoke-virtual {v1, v4, v5, v3}, Lc/m/x/a/cm/m;->a(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lc/m/x/a/cm/e;->l:Lc/m/x/a/cm/l;

    if-eqz v2, :cond_3

    iget-object v2, v0, Lc/m/x/a/cm/e;->l:Lc/m/x/a/cm/l;

    instance-of v2, v2, Lc/m/x/a/cm/d;

    if-eqz v2, :cond_1

    iget-object v0, v0, Lc/m/x/a/cm/e;->l:Lc/m/x/a/cm/l;

    check-cast v0, Lc/m/x/a/cm/d;

    iget-object v2, v0, Lc/m/x/a/cm/d;->e:Ljava/lang/CharSequence;

    iget-boolean v3, v0, Lc/m/x/a/cm/d;->g:Z

    iget-object v4, v0, Lc/m/x/a/cm/d;->f:Ljava/lang/CharSequence;

    iget-object v0, v0, Lc/m/x/a/cm/d;->a:Ljava/lang/CharSequence;

    invoke-virtual {v1, v2, v3, v4, v0}, Lc/m/x/a/cm/m;->a(Ljava/lang/CharSequence;ZLjava/lang/CharSequence;Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_1
    iget-object v2, v0, Lc/m/x/a/cm/e;->l:Lc/m/x/a/cm/l;

    instance-of v2, v2, Lc/m/x/a/cm/f;

    if-eqz v2, :cond_2

    iget-object v0, v0, Lc/m/x/a/cm/e;->l:Lc/m/x/a/cm/l;

    check-cast v0, Lc/m/x/a/cm/f;

    iget-object v2, v0, Lc/m/x/a/cm/f;->e:Ljava/lang/CharSequence;

    iget-boolean v3, v0, Lc/m/x/a/cm/f;->g:Z

    iget-object v4, v0, Lc/m/x/a/cm/f;->f:Ljava/lang/CharSequence;

    iget-object v0, v0, Lc/m/x/a/cm/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v2, v3, v4, v0}, Lc/m/x/a/cm/m;->a(Ljava/lang/CharSequence;ZLjava/lang/CharSequence;Ljava/util/ArrayList;)V

    goto :goto_1

    :cond_2
    iget-object v2, v0, Lc/m/x/a/cm/e;->l:Lc/m/x/a/cm/l;

    instance-of v2, v2, Lc/m/x/a/cm/c;

    if-eqz v2, :cond_3

    iget-object v0, v0, Lc/m/x/a/cm/e;->l:Lc/m/x/a/cm/l;

    check-cast v0, Lc/m/x/a/cm/c;

    move-object/from16 v16, v1

    iget-object v1, v0, Lc/m/x/a/cm/c;->e:Ljava/lang/CharSequence;

    iget-boolean v2, v0, Lc/m/x/a/cm/c;->g:Z

    iget-object v3, v0, Lc/m/x/a/cm/c;->f:Ljava/lang/CharSequence;

    iget-object v4, v0, Lc/m/x/a/cm/c;->a:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lc/m/x/a/cm/c;->b:Landroid/graphics/Bitmap;

    iget-boolean v6, v0, Lc/m/x/a/cm/c;->c:Z

    move-object/from16 v0, v16

    invoke-virtual/range {v0 .. v6}, Lc/m/x/a/cm/m;->a(Ljava/lang/CharSequence;ZLjava/lang/CharSequence;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Z)V

    goto :goto_2

    :cond_3
    :goto_1
    move-object/from16 v16, v1

    :goto_2
    invoke-virtual/range {v16 .. v16}, Lc/m/x/a/cm/m;->a()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method
