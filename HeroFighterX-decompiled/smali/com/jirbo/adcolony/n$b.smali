.class Lcom/jirbo/adcolony/n$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field A:Ljava/lang/String;

.field B:Ljava/lang/String;

.field C:Ljava/lang/String;

.field D:Lcom/jirbo/adcolony/ADCData$g;

.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;

.field h:Ljava/lang/String;

.field i:Ljava/lang/String;

.field j:Ljava/lang/String;

.field k:Ljava/lang/String;

.field l:Ljava/lang/String;

.field m:Ljava/lang/String;

.field n:Ljava/lang/String;

.field o:Ljava/lang/String;

.field p:Ljava/lang/String;

.field q:Ljava/lang/String;

.field r:Ljava/lang/String;

.field s:Ljava/lang/String;

.field t:Ljava/lang/String;

.field u:Ljava/lang/String;

.field v:Ljava/lang/String;

.field w:Ljava/lang/String;

.field x:Ljava/lang/String;

.field y:Ljava/lang/String;

.field z:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    return-void
.end method


# virtual methods
.method a(Lcom/jirbo/adcolony/ADCData$g;)Z
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v2, "replay"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/jirbo/adcolony/n$b;->a:Ljava/lang/String;

    const-string v4, "card_shown"

    invoke-virtual {v1, v4, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/jirbo/adcolony/n$b;->b:Ljava/lang/String;

    const-string v5, "html5_interaction"

    invoke-virtual {v1, v5, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lcom/jirbo/adcolony/n$b;->c:Ljava/lang/String;

    const-string v6, "cancel"

    invoke-virtual {v1, v6, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/jirbo/adcolony/n$b;->d:Ljava/lang/String;

    const-string v7, "download"

    invoke-virtual {v1, v7, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lcom/jirbo/adcolony/n$b;->e:Ljava/lang/String;

    const-string v8, "skip"

    invoke-virtual {v1, v8, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lcom/jirbo/adcolony/n$b;->f:Ljava/lang/String;

    const-string v9, "info"

    invoke-virtual {v1, v9, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v0, Lcom/jirbo/adcolony/n$b;->g:Ljava/lang/String;

    const-string v10, "custom_event"

    invoke-virtual {v1, v10, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v0, Lcom/jirbo/adcolony/n$b;->h:Ljava/lang/String;

    const-string v11, "midpoint"

    invoke-virtual {v1, v11, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v0, Lcom/jirbo/adcolony/n$b;->i:Ljava/lang/String;

    const-string v12, "card_dissolved"

    invoke-virtual {v1, v12, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v0, Lcom/jirbo/adcolony/n$b;->j:Ljava/lang/String;

    const-string v13, "start"

    invoke-virtual {v1, v13, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->k:Ljava/lang/String;

    const-string v14, "third_quartile"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v0, Lcom/jirbo/adcolony/n$b;->l:Ljava/lang/String;

    const-string v15, "complete"

    move-object/from16 v16, v14

    invoke-virtual {v1, v15, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->m:Ljava/lang/String;

    const-string v14, "continue"

    move-object/from16 v17, v15

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v0, Lcom/jirbo/adcolony/n$b;->n:Ljava/lang/String;

    const-string v15, "in_video_engagement"

    move-object/from16 v18, v14

    invoke-virtual {v1, v15, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->o:Ljava/lang/String;

    const-string v14, "reward_v4vc"

    move-object/from16 v19, v15

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v0, Lcom/jirbo/adcolony/n$b;->p:Ljava/lang/String;

    const-string v15, "first_quartile"

    move-object/from16 v20, v14

    invoke-virtual {v1, v15, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->r:Ljava/lang/String;

    const-string v14, "v4iap"

    move-object/from16 v21, v15

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v0, Lcom/jirbo/adcolony/n$b;->q:Ljava/lang/String;

    const-string v15, "video_expanded"

    move-object/from16 v22, v14

    invoke-virtual {v1, v15, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->s:Ljava/lang/String;

    const-string v14, "sound_mute"

    move-object/from16 v23, v15

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v0, Lcom/jirbo/adcolony/n$b;->t:Ljava/lang/String;

    const-string v15, "sound_unmute"

    move-object/from16 v24, v14

    invoke-virtual {v1, v15, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->u:Ljava/lang/String;

    const-string v14, "video_paused"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->v:Ljava/lang/String;

    const-string v14, "video_resumed"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->w:Ljava/lang/String;

    const-string v14, "native_start"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->x:Ljava/lang/String;

    const-string v14, "native_first_quartile"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->y:Ljava/lang/String;

    const-string v14, "native_midpoint"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->z:Ljava/lang/String;

    const-string v14, "native_third_quartile"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->A:Ljava/lang/String;

    const-string v14, "native_complete"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v0, Lcom/jirbo/adcolony/n$b;->B:Ljava/lang/String;

    const-string v14, "native_overlay_click"

    invoke-virtual {v1, v14, v3}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/jirbo/adcolony/n$b;->C:Ljava/lang/String;

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->b:Ljava/lang/String;

    invoke-virtual {v1, v4, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->c:Ljava/lang/String;

    invoke-virtual {v1, v5, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->d:Ljava/lang/String;

    invoke-virtual {v1, v6, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->e:Ljava/lang/String;

    invoke-virtual {v1, v7, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->f:Ljava/lang/String;

    invoke-virtual {v1, v8, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->g:Ljava/lang/String;

    invoke-virtual {v1, v9, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->h:Ljava/lang/String;

    invoke-virtual {v1, v10, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->i:Ljava/lang/String;

    invoke-virtual {v1, v11, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->j:Ljava/lang/String;

    invoke-virtual {v1, v12, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->k:Ljava/lang/String;

    invoke-virtual {v1, v13, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->l:Ljava/lang/String;

    move-object/from16 v3, v16

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->m:Ljava/lang/String;

    move-object/from16 v3, v17

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->n:Ljava/lang/String;

    move-object/from16 v3, v18

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->o:Ljava/lang/String;

    move-object/from16 v3, v19

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->p:Ljava/lang/String;

    move-object/from16 v3, v20

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->r:Ljava/lang/String;

    move-object/from16 v3, v21

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->q:Ljava/lang/String;

    move-object/from16 v3, v22

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->s:Ljava/lang/String;

    move-object/from16 v3, v23

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->t:Ljava/lang/String;

    move-object/from16 v3, v24

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    iget-object v2, v0, Lcom/jirbo/adcolony/n$b;->u:Ljava/lang/String;

    invoke-virtual {v1, v15, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "video_paused"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->v:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "video_resumed"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->w:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "native_start"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->x:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "native_first_quartile"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->y:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "native_midpoint"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->z:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "native_third_quartile"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->A:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "native_complete"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->B:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/jirbo/adcolony/n$b;->D:Lcom/jirbo/adcolony/ADCData$g;

    const-string v2, "native_overlay_click"

    iget-object v3, v0, Lcom/jirbo/adcolony/n$b;->C:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 v1, 0x1

    return v1
.end method
