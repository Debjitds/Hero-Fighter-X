package Data
{
   import Game.*;
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import flash.utils.getDefinitionByName;
   
   public class G
   {
      
      public static var command_label_w:int;
      
      public static var command_label_h:int;
      
      public static var command_label_x:int;
      
      public static var command_label_z:int;
      
      public static var player_label_w:int;
      
      public static var player_label_h:int;
      
      public static var ei:int;
      
      public static var new_rank:int;
      
      public static var new_bg_id:String;
      
      public static var heard_enough:Boolean;
      
      public static var log_text:TextField;
      
      public static var temp_sf:SoundTransform;
      
      public static var gi:int;
      
      public static var gtr:Number;
      
      public static var gts:Number;
      
      // method body index: 117 method index: 117
      public static var recording:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var recording_bg_i:int = // method body index: 117 method index: 117
      0;
      
      public static var recording_app:String = // method body index: 117 method index: 117
      "a";
      
      public static var music_on:Boolean = // method body index: 117 method index: 117
      true;
      
      public static var sfx_on:Boolean = // method body index: 117 method index: 117
      true;
      
      public static var bgm_rank:int = // method body index: 117 method index: 117
      0;
      
      public static var bgm_id:String = // method body index: 117 method index: 117
      null;
      
      public static var bgm_sound:Sound = // method body index: 117 method index: 117
      null;
      
      public static var bgm_soundTransform:SoundTransform = // method body index: 117 method index: 117
      null;
      
      public static var bgm_soundChannel:SoundChannel = // method body index: 117 method index: 117
      null;
      
      public static var bgm_pausePosition:Number = // method body index: 117 method index: 117
      0;
      
      public static var bgm_paused:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var bgm_st:SoundTransform = // method body index: 117 method index: 117
      null;
      
      public static var last_bgm:Array = // method body index: 117 method index: 117
      ["",""];
      
      public static var bgm_looped:int = // method body index: 117 method index: 117
      0;
      
      public static var lang_i:int = // method body index: 117 method index: 117
      0;
      
      public static var x_num_bmps:Array = // method body index: 117 method index: 117
      null;
      
      public static var earn_bmps:Array = // method body index: 117 method index: 117
      null;
      
      public static var command_label_bmps:Array = // method body index: 117 method index: 117
      null;
      
      public static var player_label_bmps:Array = // method body index: 117 method index: 117
      null;
      
      public static var hp_bars_bmps:Array = // method body index: 117 method index: 117
      null;
      
      public static var hp_bars_back_bmps:Array = // method body index: 117 method index: 117
      null;
      
      public static var hp_bars_w:int = // method body index: 117 method index: 117
      35;
      
      public static var hp_bars_h:int = // method body index: 117 method index: 117
      20;
      
      public static var current_lang:String = // method body index: 117 method index: 117
      "";
      
      public static var pic_r:Number = // method body index: 117 method index: 117
      1;
      
      public static var bg_r:Number = // method body index: 117 method index: 117
      2;
      
      public static var bg_r0:Number = // method body index: 117 method index: 117
      2;
      
      public static var draw_ren:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var ren_r:Number = // method body index: 117 method index: 117
      2;
      
      public static var fs:int = // method body index: 117 method index: 117
      0;
      
      public static var fs2:int = // method body index: 117 method index: 117
      0;
      
      public static var sk_f:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var bg_snapshot:Array = // method body index: 117 method index: 117
      [];
      
      public static var char_avatar:Array = // method body index: 117 method index: 117
      [];
      
      internal static var temps:String = // method body index: 117 method index: 117
      null;
      
      internal static var lastid:String = // method body index: 117 method index: 117
      null;
      
      internal static var lastid2:String = // method body index: 117 method index: 117
      null;
      
      public static var skip_load:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var run_on_Mac:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var _sfx:Array = // method body index: 117 method index: 117
      [];
      
      public static const _sfx_brick_burst:int = // method body index: 117 method index: 117
      4;
      
      public static const _sfx_bubble:int = // method body index: 117 method index: 117
      5;
      
      public static const _sfx_hire:int = // method body index: 117 method index: 117
      6;
      
      public static const _sfx_click:int = // method body index: 117 method index: 117
      7;
      
      public static const _sfx_loadgame:int = // method body index: 117 method index: 117
      13;
      
      public static const _sfx_resume:int = // method body index: 117 method index: 117
      14;
      
      public static const _sfx_levelup:int = // method body index: 117 method index: 117
      29;
      
      public static const _sfx_click2:int = // method body index: 117 method index: 117
      31;
      
      public static const _sfx_chicken_head:int = // method body index: 117 method index: 117
      32;
      
      public static var sfxchannel:Array = // method body index: 117 method index: 117
      [];
      
      public static var sfxInitialized:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var sfx:Array = // method body index: 117 method index: 117
      new Array();
      
      public static const sfxFall:int = // method body index: 117 method index: 117
      0;
      
      public static const sfxGuard:int = // method body index: 117 method index: 117
      1;
      
      public static const sfxHit1:int = // method body index: 117 method index: 117
      2;
      
      public static const sfxHit2:int = // method body index: 117 method index: 117
      3;
      
      public static const sfxJump:int = // method body index: 117 method index: 117
      4;
      
      public static const sfxRun1:int = // method body index: 117 method index: 117
      5;
      
      public static const sfxRun2:int = // method body index: 117 method index: 117
      6;
      
      public static const sfxRun_stop:int = // method body index: 117 method index: 117
      7;
      
      public static const sfxSword_ching:int = // method body index: 117 method index: 117
      8;
      
      public static const sfxSwish1:int = // method body index: 117 method index: 117
      9;
      
      public static const sfxSwish2:int = // method body index: 117 method index: 117
      10;
      
      public static const sfxSwish3:int = // method body index: 117 method index: 117
      11;
      
      public static const sfxFistHit1:int = // method body index: 117 method index: 117
      12;
      
      public static const sfxFistHit2:int = // method body index: 117 method index: 117
      13;
      
      public static const sfxFistGuard:int = // method body index: 117 method index: 117
      14;
      
      public static const sfxM1Hurt:int = // method body index: 117 method index: 117
      15;
      
      public static const sfxM2Hurt:int = // method body index: 117 method index: 117
      16;
      
      public static const sfxM3Hurt:int = // method body index: 117 method index: 117
      17;
      
      public static const sfxM4Hurt:int = // method body index: 117 method index: 117
      18;
      
      public static const sfxF1Hurt:int = // method body index: 117 method index: 117
      19;
      
      public static const sfxF2Hurt:int = // method body index: 117 method index: 117
      20;
      
      public static const sfxF3Hurt:int = // method body index: 117 method index: 117
      21;
      
      public static const sfxCatch:int = // method body index: 117 method index: 117
      22;
      
      public static const sfxHorseRunning:int = // method body index: 117 method index: 117
      23;
      
      public static const sfxHorseNeight:int = // method body index: 117 method index: 117
      24;
      
      public static const sfxHorseWalk1:int = // method body index: 117 method index: 117
      25;
      
      public static const sfxHorseWalk2:int = // method body index: 117 method index: 117
      26;
      
      public static const sfxRockBreak:int = // method body index: 117 method index: 117
      27;
      
      public static const sfxRockHit:int = // method body index: 117 method index: 117
      28;
      
      public static const sfxWoodBreak:int = // method body index: 117 method index: 117
      29;
      
      public static const sfxArrowHitGround:int = // method body index: 117 method index: 117
      30;
      
      public static const sfxArrowOut:int = // method body index: 117 method index: 117
      31;
      
      public static const sfxBowPull:int = // method body index: 117 method index: 117
      32;
      
      public static const sfxArrowMany:int = // method body index: 117 method index: 117
      33;
      
      public static const sfxArrowSuper:int = // method body index: 117 method index: 117
      34;
      
      public static const sfxBlast7:int = // method body index: 117 method index: 117
      35;
      
      public static const sfxBlastHit3:int = // method body index: 117 method index: 117
      36;
      
      public static const sfxRun3:int = // method body index: 117 method index: 117
      37;
      
      public static const sfxRun4:int = // method body index: 117 method index: 117
      38;
      
      public static const sfxSuper1:int = // method body index: 117 method index: 117
      39;
      
      public static const sfxSuperSwing:int = // method body index: 117 method index: 117
      40;
      
      public static const sfxM2Attack1:int = // method body index: 117 method index: 117
      41;
      
      public static const sfxM4Attack1:int = // method body index: 117 method index: 117
      42;
      
      public static const sfxM4Attack2:int = // method body index: 117 method index: 117
      43;
      
      public static const sfxGameEnd:int = // method body index: 117 method index: 117
      44;
      
      public static const sfxF4Hurt:int = // method body index: 117 method index: 117
      45;
      
      public static const sfxF4Attack1:int = // method body index: 117 method index: 117
      46;
      
      public static const sfxAxeHitGround:int = // method body index: 117 method index: 117
      47;
      
      public static const sfxM1Attack1:int = // method body index: 117 method index: 117
      48;
      
      public static const sfxAxeHitGround2:int = // method body index: 117 method index: 117
      49;
      
      public static const sfxBlast1:int = // method body index: 117 method index: 117
      50;
      
      public static const sfxHeal:int = // method body index: 117 method index: 117
      51;
      
      public static const sfxStoneHitGround:int = // method body index: 117 method index: 117
      52;
      
      public static const sfxMagic:int = // method body index: 117 method index: 117
      53;
      
      public static const sfxCancel:int = // method body index: 117 method index: 117
      54;
      
      public static const sfxCommand_Come:int = // method body index: 117 method index: 117
      55;
      
      public static const sfxCommand_Move:int = // method body index: 117 method index: 117
      56;
      
      public static const sfxCommand_Stay:int = // method body index: 117 method index: 117
      57;
      
      public static const sfxIce1:int = // method body index: 117 method index: 117
      58;
      
      public static const sfxIce2:int = // method body index: 117 method index: 117
      59;
      
      public static const sfxMagicd:int = // method body index: 117 method index: 117
      60;
      
      public static const sfxIce3:int = // method body index: 117 method index: 117
      61;
      
      public static const sfxMagic8:int = // method body index: 117 method index: 117
      62;
      
      public static const sfxMagic9:int = // method body index: 117 method index: 117
      63;
      
      public static const sfxMagica:int = // method body index: 117 method index: 117
      64;
      
      public static const sfxMagici:int = // method body index: 117 method index: 117
      65;
      
      public static const sfxMetalHitGround:int = // method body index: 117 method index: 117
      66;
      
      public static const sfxSwingSword3:int = // method body index: 117 method index: 117
      67;
      
      public static const sfxChain:int = // method body index: 117 method index: 117
      68;
      
      public static const sfxMonster4:int = // method body index: 117 method index: 117
      69;
      
      public static const sfxMonster3:int = // method body index: 117 method index: 117
      70;
      
      public static const sfxMagicg:int = // method body index: 117 method index: 117
      71;
      
      public static const sfxMagich:int = // method body index: 117 method index: 117
      72;
      
      public static const sfxMagicj:int = // method body index: 117 method index: 117
      73;
      
      public static const sfxMagick:int = // method body index: 117 method index: 117
      74;
      
      public static const sfxFire:int = // method body index: 117 method index: 117
      75;
      
      public static const sfxFire2:int = // method body index: 117 method index: 117
      76;
      
      public static const sfxFire3:int = // method body index: 117 method index: 117
      77;
      
      public static const sfxFire4:int = // method body index: 117 method index: 117
      78;
      
      public static const sfxFire5:int = // method body index: 117 method index: 117
      79;
      
      public static const sfxMagic3:int = // method body index: 117 method index: 117
      80;
      
      public static const sfxIce4:int = // method body index: 117 method index: 117
      81;
      
      public static const sfxEle1:int = // method body index: 117 method index: 117
      82;
      
      public static const sfxEle2:int = // method body index: 117 method index: 117
      83;
      
      public static const sfxHireTroop:int = // method body index: 117 method index: 117
      84;
      
      public static const sfxMagic7:int = // method body index: 117 method index: 117
      85;
      
      public static const sfxMagic5:int = // method body index: 117 method index: 117
      86;
      
      public static const sfxDemon_whoa:int = // method body index: 117 method index: 117
      87;
      
      public static const sfxGuard_fist:int = // method body index: 117 method index: 117
      88;
      
      public static const sfxGuard_fist2:int = // method body index: 117 method index: 117
      89;
      
      public static const sfxGuard_fist3:int = // method body index: 117 method index: 117
      90;
      
      public static const sfxHit_fist:int = // method body index: 117 method index: 117
      91;
      
      public static const sfxHit_fist2:int = // method body index: 117 method index: 117
      92;
      
      public static const sfxHit_fist3:int = // method body index: 117 method index: 117
      93;
      
      public static const sfxHit_fist4:int = // method body index: 117 method index: 117
      94;
      
      public static const sfxSword_hit:int = // method body index: 117 method index: 117
      95;
      
      public static const sfxHit_fist5:int = // method body index: 117 method index: 117
      96;
      
      public static const sfxHit_fist6:int = // method body index: 117 method index: 117
      97;
      
      public static const sfxSword_hit2:int = // method body index: 117 method index: 117
      98;
      
      public static const sfxGameWinBoss:int = // method body index: 117 method index: 117
      99;
      
      public static const sfxGameWin:int = // method body index: 117 method index: 117
      100;
      
      public static const sfxMoney:int = // method body index: 117 method index: 117
      101;
      
      public static const sfxDizzy:int = // method body index: 117 method index: 117
      102;
      
      public static const sfxCling:int = // method body index: 117 method index: 117
      103;
      
      public static const sfxCard_Magic:int = // method body index: 117 method index: 117
      104;
      
      public static const sfxReborn:int = // method body index: 117 method index: 117
      105;
      
      public static var sfxName:Array = // method body index: 117 method index: 117
      ["sfxFall","sfxGuard","sfxHit1","sfxHit2","sfxJump","sfxRun1","sfxRun2","sfxRun_stop","sfxSword_ching","sfxSwish1","sfxSwish2","sfxSwish3","sfxFistHit1","sfxFistHit2","sfxFistGuard","sfxM1Hurt","sfxM2Hurt","sfxM3Hurt","sfxM4Hurt","sfxF1Hurt","sfxF2Hurt","sfxF3Hurt","sfxCatch","sfxHorseRunning","sfxHorseNeight","sfxHorseWalk1","sfxHorseWalk2","sfxRockBreak","sfxRockHit","sfxWoodBreak","sfxArrowHitGround","sfxArrowOut","sfxBowPull","sfxArrowMany","sfxArrowSuper","sfxBlast7","sfxBlastHit3","sfxRun3","sfxRun4","sfxSuper1","sfxSuperSwing","sfxM2Attack1","sfxM4Attack1","sfxM4Attack2","sfxGameEnd","sfxF4Hurt","sfxF4Attack1","sfxAxeHitGround","sfxM1Attack1","sfxAxeHitGround2","sfxBlast1","sfxHeal","sfxStoneHitGround","sfxMagic","sfxCancel","sfxCommand_Come","sfxCommand_Move","sfxCommand_Stay","sfxIce1","sfxIce2","sfxMagicd","sfxIce3","sfxMagic8","sfxMagic9","sfxMagica","sfxMagici","sfxMetalHitGround","sfxSwingSword3","sfxChain","sfxMonster4","sfxMonster3","sfxMagicg","sfxMagich","sfxMagicj","sfxMagick"
      ,"sfxFire","sfxFire2","sfxFire3","sfxFire4","sfxFire5","sfxMagic3","sfxIce4","sfxEle1","sfxEle2","sfxHireTroop","sfxMagic7","sfxMagic5","sfxDemon_whoa","sfxGuard_fist","sfxGuard_fist2","sfxGuard_fist3","sfxHit_fist","sfxHit_fist2","sfxHit_fist3","sfxHit_fist4","sfxSword_hit","sfxHit_fist5","sfxHit_fist6","sfxSword_hit2","sfxGameWinBoss","sfxGameWin","sfxMoney","sfxDizzy","sfxCling","sfxCard_Magic","sfxReborn"];
      
      public static var bm:Array = // method body index: 117 method index: 117
      [];
      
      public static var bm_i:int = // method body index: 117 method index: 117
      0;
      
      public static const bm_len:int = // method body index: 117 method index: 117
      1000;
      
      public static var bm_len0:int = // method body index: 117 method index: 117
      0;
      
      public static var obm:Array = // method body index: 117 method index: 117
      [];
      
      public static var obm_i:int = // method body index: 117 method index: 117
      0;
      
      public static const obm_len:int = // method body index: 117 method index: 117
      22;
      
      public static var obm_len0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyU:int = // method body index: 117 method index: 117
      0;
      
      public static var keyD:int = // method body index: 117 method index: 117
      0;
      
      public static var keyL:int = // method body index: 117 method index: 117
      0;
      
      public static var keyR:int = // method body index: 117 method index: 117
      0;
      
      public static var keyA:int = // method body index: 117 method index: 117
      0;
      
      public static var keyJ:int = // method body index: 117 method index: 117
      0;
      
      public static var keyG:int = // method body index: 117 method index: 117
      0;
      
      public static var keyC:int = // method body index: 117 method index: 117
      0;
      
      public static var keyCW:int = // method body index: 117 method index: 117
      0;
      
      public static var keyU0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyD0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyL0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyR0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyA0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyJ0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyG0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyC0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyCW0:int = // method body index: 117 method index: 117
      0;
      
      public static var keyC_whole:int = // method body index: 117 method index: 117
      1;
      
      public static var keyC_hide:Boolean = // method body index: 117 method index: 117
      true;
      
      public static var keyC_counter:int = // method body index: 117 method index: 117
      0;
      
      public static var keySuper:Array = // method body index: 117 method index: 117
      [false,false,false,false,false,false,false];
      
      public static var keySuper0:Array = // method body index: 117 method index: 117
      [false,false,false,false,false,false,false];
      
      public static var gameLog:String = // method body index: 117 method index: 117
      "";
      
      public static var gameLogs:Array = // method body index: 117 method index: 117
      [];
      
      public static var gameLogc:int = // method body index: 117 method index: 117
      0;
      
      public static const gameLogc0:int = // method body index: 117 method index: 117
      300;
      
      public static var gameLogUpdated:Boolean = // method body index: 117 method index: 117
      false;
      
      public static var gameLogLater_s:Array = // method body index: 117 method index: 117
      [];
      
      public static var gameLogLater_p:Array = // method body index: 117 method index: 117
      [];
      
      bg_snapshot["battle2"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2s"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2s2"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2s2g"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2s2f"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2s2g2"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2s2g3"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2s2g4"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m2"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m3"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m3g"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m3f"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m4"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m5"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2m5f"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2l2"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle2l2g"] = G_Assets._bg_battle2 as Class;
      bg_snapshot["battle3"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3mg"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g2"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g3"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g4"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g5"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g6"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g7"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3m2g8"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3sw1"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3sw2"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle3sw3"] = G_Assets._bg_battle3 as Class;
      bg_snapshot["battle4"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g2"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g3"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g4"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g5"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g6"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g7"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4g8"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4f"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["battle4f2"] = G_Assets._bg_battle4 as Class;
      bg_snapshot["story01"] = G_Assets._bg_story01 as Class;
      bg_snapshot["forest_mud"] = G_Assets._bg_forest_mud as Class;
      bg_snapshot["story02a"] = G_Assets._bg_story02a as Class;
      bg_snapshot["forest_night_ex"] = G_Assets._bg_forest_night_ex as Class;
      bg_snapshot["story02b"] = G_Assets._bg_story02b as Class;
      bg_snapshot["story02c"] = G_Assets._bg_story02c as Class;
      bg_snapshot["story03a"] = G_Assets._bg_story03a as Class;
      bg_snapshot["story03a_ex"] = G_Assets._bg_story03a_ex as Class;
      bg_snapshot["story03b2"] = G_Assets._bg_story03b2 as Class;
      bg_snapshot["story03b"] = G_Assets._bg_story03b as Class;
      bg_snapshot["story03c"] = G_Assets._bg_story03c as Class;
      bg_snapshot["story03d"] = G_Assets._bg_story03d as Class;
      bg_snapshot["story04a"] = G_Assets._bg_story04a as Class;
      bg_snapshot["story04a_ex"] = G_Assets._bg_story04a_ex as Class;
      bg_snapshot["story04b"] = G_Assets._bg_story04b as Class;
      bg_snapshot["story04b_ex"] = G_Assets._bg_story04b_ex as Class;
      bg_snapshot["story04c"] = G_Assets._bg_story04c as Class;
      bg_snapshot["story05a"] = G_Assets._bg_story05a as Class;
      bg_snapshot["story05a_drama"] = G_Assets._bg_story05a_drama as Class;
      bg_snapshot["story05b"] = G_Assets._bg_story05b as Class;
      bg_snapshot["story05b_drama"] = G_Assets._bg_story05b_drama as Class;
      bg_snapshot["story06a"] = G_Assets._bg_story06a as Class;
      bg_snapshot["story06a_ex"] = G_Assets._bg_story06a_ex as Class;
      bg_snapshot["story06b"] = G_Assets._bg_story06b as Class;
      bg_snapshot["story06b2"] = G_Assets._bg_story06b2 as Class;
      bg_snapshot["story06c"] = G_Assets._bg_story06c as Class;
      bg_snapshot["story06c_ex"] = G_Assets._bg_story06c_ex as Class;
      bg_snapshot["story06d"] = G_Assets._bg_story06d as Class;
      bg_snapshot["story06d_ex"] = G_Assets._bg_story06d_ex as Class;
      bg_snapshot["story06d2"] = G_Assets._bg_story06d2 as Class;
      bg_snapshot["story06d2_ex"] = G_Assets._bg_story06d2_ex as Class;
      bg_snapshot["story07a"] = G_Assets._bg_story07a as Class;
      bg_snapshot["desert"] = G_Assets._bg_desert as Class;
      bg_snapshot["desert_ex"] = G_Assets._bg_desert_ex as Class;
      bg_snapshot["story07b"] = G_Assets._bg_story07b as Class;
      bg_snapshot["story07b_ex"] = G_Assets._bg_story07b_ex as Class;
      bg_snapshot["story07b2"] = G_Assets._bg_story07b2 as Class;
      bg_snapshot["story07c"] = G_Assets._bg_story07c as Class;
      bg_snapshot["desertnight"] = G_Assets._bg_desertnight as Class;
      bg_snapshot["desertnight_ex"] = G_Assets._bg_desertnight_ex as Class;
      bg_snapshot["story07d"] = G_Assets._bg_story07d as Class;
      bg_snapshot["prison"] = G_Assets._bg_prison as Class;
      bg_snapshot["prison_ex"] = G_Assets._bg_prison_ex as Class;
      bg_snapshot["prison_drama"] = G_Assets._bg_prison_drama as Class;
      bg_snapshot["prison2"] = G_Assets._bg_prison2 as Class;
      bg_snapshot["prison2_ex"] = G_Assets._bg_prison2_ex as Class;
      bg_snapshot["room1"] = G_Assets._bg_room1 as Class;
      bg_snapshot["hill_dry"] = G_Assets._bg_hill_dry as Class;
      bg_snapshot["temple"] = G_Assets._bg_temple as Class;
      bg_snapshot["rock_dry"] = G_Assets._bg_rock_dry as Class;
      bg_snapshot["trees_grass"] = G_Assets._bg_trees_grass as Class;
      bg_snapshot["trees_grass_night_ex"] = G_Assets._bg_trees_grass_night_ex as Class;
      bg_snapshot["village"] = G_Assets._bg_village as Class;
      bg_snapshot["village2"] = G_Assets._bg_village2 as Class;
      bg_snapshot["story07d_ex"] = G_Assets._bg_story07d_ex as Class;
      char_avatar["saws"] = G_Assets._ava_saws as Class;
      char_avatar["saws__3"] = G_Assets._ava_saws__3 as Class;
      char_avatar["z_iceman__0"] = G_Assets._ava_z_iceman__0 as Class;
      char_avatar["z_iceman__1"] = G_Assets._ava_z_iceman__1 as Class;
      char_avatar["lucas"] = G_Assets._ava_lucas as Class;
      char_avatar["lucas__3"] = G_Assets._ava_lucas__3 as Class;
      char_avatar["z_skull__0"] = G_Assets._ava_z_skull__0 as Class;
      char_avatar["z_skull__1"] = G_Assets._ava_z_skull__1 as Class;
      char_avatar["iczzy"] = G_Assets._ava_iczzy as Class;
      char_avatar["iczzy__3"] = G_Assets._ava_iczzy__3 as Class;
      char_avatar["heater"] = G_Assets._ava_heater as Class;
      char_avatar["heater__3"] = G_Assets._ava_heater__3 as Class;
      char_avatar["azrael"] = G_Assets._ava_azrael as Class;
      char_avatar["azrael__3"] = G_Assets._ava_azrael__3 as Class;
      char_avatar["taylor"] = G_Assets._ava_taylor as Class;
      char_avatar["taylor__3"] = G_Assets._ava_taylor__3 as Class;
      char_avatar["eason0"] = G_Assets._ava_eason0 as Class;
      char_avatar["eason0__3"] = G_Assets._ava_eason0__3 as Class;
      char_avatar["yaga"] = G_Assets._ava_yaga as Class;
      char_avatar["yaga__3"] = G_Assets._ava_yaga__3 as Class;
      char_avatar["vivian"] = G_Assets._ava_vivian as Class;
      char_avatar["vivian__3"] = G_Assets._ava_vivian__3 as Class;
      char_avatar["z_sorcerer01__0"] = G_Assets._ava_z_sorcerer01__0 as Class;
      char_avatar["z_sorcerer01__1"] = G_Assets._ava_z_sorcerer01__1 as Class;
      char_avatar["z_swordsman01__0"] = G_Assets._ava_z_swordsman01__0 as Class;
      char_avatar["z_swordsman01__1"] = G_Assets._ava_z_swordsman01__1 as Class;
      char_avatar["z_infantry01__0"] = G_Assets._ava_z_infantry01__0 as Class;
      char_avatar["z_infantry01__1"] = G_Assets._ava_z_infantry01__1 as Class;
      char_avatar["z_sickle01__0"] = G_Assets._ava_z_sickle01__0 as Class;
      char_avatar["z_sickle01__1"] = G_Assets._ava_z_sickle01__1 as Class;
      char_avatar["legge"] = G_Assets._ava_legge as Class;
      char_avatar["legge__3"] = G_Assets._ava_legge__3 as Class;
      char_avatar["z_axeman__0"] = G_Assets._ava_z_axeman__0 as Class;
      char_avatar["z_axeman__1"] = G_Assets._ava_z_axeman__1 as Class;
      char_avatar["jason"] = G_Assets._ava_jason as Class;
      char_avatar["jason__3"] = G_Assets._ava_jason__3 as Class;
      char_avatar["z_archer01__0"] = G_Assets._ava_z_archer01__0 as Class;
      char_avatar["z_archer01__1"] = G_Assets._ava_z_archer01__1 as Class;
      char_avatar["leo"] = G_Assets._ava_leo as Class;
      char_avatar["leo__3"] = G_Assets._ava_leo__3 as Class;
      char_avatar["giggs"] = G_Assets._ava_giggs as Class;
      char_avatar["giggs__3"] = G_Assets._ava_giggs__3 as Class;
      char_avatar["sinan"] = G_Assets._ava_sinan as Class;
      char_avatar["sinan__3"] = G_Assets._ava_sinan__3 as Class;
      char_avatar["gordon"] = G_Assets._ava_gordon as Class;
      char_avatar["gordon__3"] = G_Assets._ava_gordon__3 as Class;
      char_avatar["eason"] = G_Assets._ava_eason as Class;
      char_avatar["eason__3"] = G_Assets._ava_eason__3 as Class;
      char_avatar["z_villager01__0"] = G_Assets._ava_z_villager01__0 as Class;
      char_avatar["z_villager01__1"] = G_Assets._ava_z_villager01__1 as Class;
      char_avatar["jenny"] = G_Assets._ava_jenny as Class;
      char_avatar["jenny__3"] = G_Assets._ava_jenny__3 as Class;
      char_avatar["z_bandit01__0"] = G_Assets._ava_z_bandit01__0 as Class;
      char_avatar["z_bandit01__1"] = G_Assets._ava_z_bandit01__1 as Class;
      char_avatar["shawn"] = G_Assets._ava_shawn as Class;
      char_avatar["shawn__3"] = G_Assets._ava_shawn__3 as Class;
      char_avatar["z_cavalry01__0"] = G_Assets._ava_z_cavalry01__0 as Class;
      char_avatar["z_cavalry01__1"] = G_Assets._ava_z_cavalry01__1 as Class;
      char_avatar["z_dagger01__0"] = G_Assets._ava_z_dagger01__0 as Class;
      char_avatar["z_dagger01__1"] = G_Assets._ava_z_dagger01__1 as Class;
      char_avatar["drew"] = G_Assets._ava_drew as Class;
      char_avatar["drew__3"] = G_Assets._ava_drew__3 as Class;
      char_avatar["livermore"] = G_Assets._ava_livermore as Class;
      char_avatar["livermore__0"] = G_Assets._ava_livermore__0 as Class;
      char_avatar["livermore__3"] = G_Assets._ava_livermore__3 as Class;
      char_avatar["livermore__4"] = G_Assets._ava_livermore__4 as Class;
      char_avatar["z_woman01__0"] = G_Assets._ava_z_woman01__0 as Class;
      char_avatar["z_woman01__1"] = G_Assets._ava_z_woman01__1 as Class;
      char_avatar["titto"] = G_Assets._ava_titto as Class;
      char_avatar["titto__3"] = G_Assets._ava_titto__3 as Class;
      char_avatar["z_wrestler__0"] = G_Assets._ava_z_wrestler__0 as Class;
      char_avatar["z_wrestler__1"] = G_Assets._ava_z_wrestler__1 as Class;
      char_avatar["raye"] = G_Assets._ava_raye as Class;
      char_avatar["raye__3"] = G_Assets._ava_raye__3 as Class;
      char_avatar["horse_triceratops__1"] = G_Assets._ava_horse_triceratops__1 as Class;
      char_avatar["horse__1"] = G_Assets._ava_horse__1 as Class;
      char_avatar["horse_monster__1"] = G_Assets._ava_horse_monster__1 as Class;
      
      public function G()
      {
         // method body index: 138 method index: 138
         super();
      }
      
      public static function GetRandomBGMid(param1:int = 0) : String
      {
         // method body index: 118 method index: 118
         do
         {
            temps = Global.bgms[param1][Math.floor(Math.random() * Global.bgms[param1].length)];
         }
         while(param1 != 2 && (temps == lastid || temps == lastid2));
         lastid2 = lastid;
         lastid = temps;
         return temps;
      }
      
      public static function PlayBGM(param1:String, param2:int = 0) : void
      {
         // method body index: 119 method index: 119
         if(bgm_soundTransform != null && bgm_soundChannel != null)
         {
            bgm_soundTransform.volume = Global.musicVol;
            bgm_soundChannel.soundTransform = bgm_soundTransform;
         }
         bgm_rank = param2;
         if(music_on)
         {
            bgm_soundTransform = new SoundTransform(Global.musicVol,0);
            if(param1 != bgm_id)
            {
               bgm_looped = 0;
               StopBGM();
               if(param1 == "off")
               {
                  return;
               }
               bgm_sound = null;
               if(Global.bgmFilesEmbedded[param1] != null)
               {
                  bgm_sound = new Global.bgmFilesEmbedded[param1]() as Sound;
               }
               else
               {
                  bgm_sound = new Global.bgmFilesEmbedded["01.mp3"]() as Sound;
               }
               bgm_id = param1;
               bgm_pausePosition = 0;
               bgm_soundChannel = bgm_sound.play(0,1,bgm_soundTransform);
               ei = 0;
               while(bgm_soundChannel == null)
               {
                  ++ei;
                  if(ei > 10000)
                  {
                     return;
                  }
                  if(bgm_sound == null)
                  {
                     bgm_sound = new Global.bgmFilesEmbedded[param1]() as Sound;
                  }
                  if(bgm_soundTransform == null)
                  {
                     bgm_soundTransform = new SoundTransform(Global.musicVol,0);
                  }
                  bgm_soundChannel = bgm_sound.play(0,1,bgm_soundTransform);
               }
               bgm_soundChannel.addEventListener(Event.SOUND_COMPLETE,onBGMComplete);
               G.last_bgm[bgm_rank] = param1;
            }
         }
      }
      
      public static function GetCharBGMRank(param1:String, param2:String) : int
      {
         // method body index: 120 method index: 120
         if(Global.pow[param1] == null)
         {
            return 0;
         }
         if(param1 == "eason0")
         {
            return 0;
         }
         if(param1 == "leo")
         {
            return 0;
         }
         if(param1 == "yaga")
         {
            return 0;
         }
         if(Global.pow[param1].stars == 3 || param1 == "livermore" && param2 == "a")
         {
            return 0;
         }
         if(Global.pow[param1].stars == 4)
         {
            return 0;
         }
         if(Global.pow[param1].stars == 5 || param1 == "livermore")
         {
            return 1;
         }
         if(Global.pow[param1].stars == 6)
         {
            return 2;
         }
         return 0;
      }
      
      public static function SeeIfChangeBGM(param1:String, param2:String) : void
      {
         // method body index: 121 method index: 121
         if(bgm_soundTransform != null && bgm_soundChannel != null)
         {
            bgm_soundTransform.volume = Global.musicVol;
            bgm_soundChannel.soundTransform = bgm_soundTransform;
         }
         heard_enough = false;
         if(bgm_soundTransform != null && bgm_soundChannel != null && (bgm_rank <= 1 && (bgm_looped == 1 && bgm_soundChannel.position > bgm_sound.length * 0.5 || bgm_looped >= 2) || bgm_rank == 2 && (bgm_looped == 2 && bgm_soundChannel.position > bgm_sound.length * 0.5 || bgm_looped >= 3)))
         {
            heard_enough = true;
         }
         new_rank = GetCharBGMRank(param1,param2);
         if(new_rank > bgm_rank || heard_enough)
         {
            StopBGM();
            if(bgm_rank == 0 || bgm_rank == 2)
            {
               new_rank = 1;
            }
            bgm_rank = new_rank;
            do
            {
               new_bg_id = Global.bgms[bgm_rank][Math.floor(Math.random() * Global.bgms[bgm_rank].length)];
            }
            while(bgm_rank < 2 && G.last_bgm[bgm_rank] == new_bg_id);
            G.PlayBGM(new_bg_id,bgm_rank);
         }
      }
      
      public static function onBGMComplete(param1:Event) : void
      {
         // method body index: 122 method index: 122
         if(bgm_soundChannel != null)
         {
            SoundChannel(param1.target).removeEventListener(Event.SOUND_COMPLETE,onBGMComplete);
            if(GamePlay.world != null && (bgm_rank == 0 && (bgm_looped > 0 || GamePlay.world.objComputerBackup.length + GamePlay.world.mliOurBackup.length < 4) || bgm_rank == 1 && bgm_looped > 0) && (Global.playing_mode == C.mode_duel || Global.playing_mode == C.mode_tutorial || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_vs))
            {
               if(bgm_rank < 1)
               {
                  ++bgm_rank;
               }
               do
               {
                  new_bg_id = Global.bgms[bgm_rank][Math.floor(Math.random() * Global.bgms[bgm_rank].length)];
               }
               while(bgm_rank < 2 && G.last_bgm[bgm_rank] == new_bg_id);
               G.PlayBGM(new_bg_id,bgm_rank);
               return;
            }
            if(GamePlay.world != null && (bgm_rank == 0 && bgm_looped > 2 || bgm_rank == 1 && bgm_looped > 1) && Global.playing_mode == C.mode_battle)
            {
               if(bgm_rank < 1)
               {
                  ++bgm_rank;
               }
               do
               {
                  new_bg_id = Global.bgms[bgm_rank][Math.floor(Math.random() * Global.bgms[bgm_rank].length)];
               }
               while(bgm_rank < 2 && G.last_bgm[bgm_rank] == new_bg_id);
               G.PlayBGM(new_bg_id,bgm_rank);
               return;
            }
            if(bgm_soundTransform == null)
            {
               bgm_soundTransform = new SoundTransform(Global.musicVol,0);
            }
            bgm_soundChannel = bgm_sound.play(0,1,bgm_soundTransform);
            ei = 0;
            while(bgm_soundChannel == null)
            {
               ++ei;
               if(ei > 10000)
               {
                  return;
               }
               if(bgm_sound == null)
               {
                  bgm_sound = new Global.bgmFilesEmbedded[bgm_id]() as Sound;
               }
               if(bgm_soundTransform == null)
               {
                  bgm_soundTransform = new SoundTransform(Global.musicVol,0);
               }
               bgm_soundChannel = bgm_sound.play(0,1,bgm_soundTransform);
            }
            if(bgm_soundChannel != null)
            {
               bgm_soundChannel.addEventListener(Event.SOUND_COMPLETE,onBGMComplete);
               ++bgm_looped;
            }
            else if(bgm_id != null)
            {
               PlayBGM(bgm_id);
            }
         }
      }
      
      public static function StopBGM() : void
      {
         // method body index: 123 method index: 123
         if(bgm_soundChannel != null)
         {
            bgm_soundChannel.removeEventListener(Event.SOUND_COMPLETE,onBGMComplete);
            bgm_soundChannel.stop();
            bgm_soundChannel = null;
            bgm_sound = null;
            bgm_id = null;
            bgm_pausePosition = 0;
         }
      }
      
      public static function AllSoundRecover() : void
      {
         // method body index: 124 method index: 124
         if(bgm_sound != null && bgm_paused)
         {
            bgm_paused = false;
            bgm_soundTransform = new SoundTransform(Global.musicVol,0);
            bgm_soundChannel = bgm_sound.play(bgm_pausePosition,1,bgm_soundTransform);
            bgm_soundChannel.addEventListener(Event.SOUND_COMPLETE,onBGMComplete);
         }
      }
      
      public static function AllSoundOff() : void
      {
         // method body index: 125 method index: 125
         if(bgm_sound != null && bgm_soundChannel != null)
         {
            bgm_paused = true;
            bgm_pausePosition = bgm_soundChannel.position;
            bgm_soundChannel.stop();
            bgm_soundChannel.removeEventListener(Event.SOUND_COMPLETE,onBGMComplete);
            bgm_soundChannel = null;
         }
      }
      
      public static function log(param1:String) : *
      {
         // method body index: 126 method index: 126
         if(log_text == null)
         {
            return;
         }
         if(log_text.visible)
         {
            log_text.text = param1 + "\n" + log_text.text;
         }
         trace(param1);
      }
      
      public static function LoadSfx() : void
      {
         // method body index: 127 method index: 127
         if(!sfxInitialized)
         {
            InitSfx();
         }
      }
      
      public static function PlaySfx(param1:int, param2:Number = 1) : void
      {
         // method body index: 128 method index: 128
         if(sfx_on)
         {
            temp_sf = new SoundTransform(Global.soundVol * param2,0);
            if(sfxchannel[param1] != null)
            {
               (sfxchannel[param1] as SoundChannel).stop();
            }
            sfxchannel[param1] = (_sfx[param1] as Sound).play(0,0,temp_sf);
            temp_sf = null;
         }
      }
      
      public static function PlaySfxAllowOverlap(param1:int, param2:Number = 1) : void
      {
         // method body index: 129 method index: 129
         if(sfx_on)
         {
            temp_sf = new SoundTransform(Global.soundVol * param2,0);
            (_sfx[param1] as Sound).play(0,0,temp_sf);
            temp_sf = null;
         }
      }
      
      private static function InitSfx() : void
      {
         // method body index: 130 method index: 130
         sfx[0] = new Sfx(G_Assets.mp3_000,3);
         sfx[1] = new Sfx(G_Assets.mp3_001,3);
         sfx[2] = new Sfx(G_Assets.mp3_002,3);
         sfx[3] = new Sfx(G_Assets.mp3_003,3);
         sfx[4] = new Sfx(G_Assets.mp3_004,3);
         sfx[5] = new Sfx(G_Assets.mp3_005,3);
         sfx[6] = new Sfx(G_Assets.mp3_006,3);
         sfx[7] = new Sfx(G_Assets.mp3_007,3);
         sfx[8] = new Sfx(G_Assets.mp3_008,3);
         sfx[9] = new Sfx(G_Assets.mp3_009,3);
         sfx[10] = new Sfx(G_Assets.mp3_010,3);
         sfx[11] = new Sfx(G_Assets.mp3_011,3);
         sfx[12] = new Sfx(G_Assets.mp3_012,3);
         sfx[13] = new Sfx(G_Assets.mp3_013,3);
         sfx[14] = new Sfx(G_Assets.mp3_014,3);
         sfx[15] = new Sfx(G_Assets.mp3_015,3);
         sfx[16] = new Sfx(G_Assets.mp3_016,3);
         sfx[17] = new Sfx(G_Assets.mp3_017,3);
         sfx[18] = new Sfx(G_Assets.mp3_018,3);
         sfx[19] = new Sfx(G_Assets.mp3_019,3);
         sfx[20] = new Sfx(G_Assets.mp3_020,3);
         sfx[21] = new Sfx(G_Assets.mp3_021,3);
         sfx[22] = new Sfx(G_Assets.mp3_022,3);
         sfx[23] = new Sfx(G_Assets.mp3_023,3);
         sfx[24] = new Sfx(G_Assets.mp3_024,3);
         sfx[25] = new Sfx(G_Assets.mp3_025,3);
         sfx[26] = new Sfx(G_Assets.mp3_026,3);
         sfx[27] = new Sfx(G_Assets.mp3_027,3);
         sfx[28] = new Sfx(G_Assets.mp3_028,3);
         sfx[29] = new Sfx(G_Assets.mp3_029,3);
         sfx[30] = new Sfx(G_Assets.mp3_030,3);
         sfx[31] = new Sfx(G_Assets.mp3_031,3);
         sfx[32] = new Sfx(G_Assets.mp3_032,3);
         sfx[33] = new Sfx(G_Assets.mp3_033,3);
         sfx[34] = new Sfx(G_Assets.mp3_034,3);
         sfx[35] = new Sfx(G_Assets.mp3_035,3);
         sfx[36] = new Sfx(G_Assets.mp3_036,3);
         sfx[37] = new Sfx(G_Assets.mp3_037,3);
         sfx[38] = new Sfx(G_Assets.mp3_038,3);
         sfx[39] = new Sfx(G_Assets.mp3_039,3);
         sfx[40] = new Sfx(G_Assets.mp3_040,3);
         sfx[41] = new Sfx(G_Assets.mp3_041,3);
         sfx[42] = new Sfx(G_Assets.mp3_042,3);
         sfx[43] = new Sfx(G_Assets.mp3_043,3);
         sfx[44] = new Sfx(G_Assets.mp3_044,1);
         sfx[45] = new Sfx(G_Assets.mp3_045,3);
         sfx[46] = new Sfx(G_Assets.mp3_046,3);
         sfx[47] = new Sfx(G_Assets.mp3_047,3);
         sfx[48] = new Sfx(G_Assets.mp3_048,3);
         sfx[49] = new Sfx(G_Assets.mp3_049,3);
         sfx[50] = new Sfx(G_Assets.mp3_050,3);
         sfx[51] = new Sfx(G_Assets.mp3_051,3);
         sfx[52] = new Sfx(G_Assets.mp3_052,3);
         sfx[53] = new Sfx(G_Assets.mp3_053,3);
         sfx[54] = new Sfx(G_Assets.mp3_054,3);
         sfx[55] = new Sfx(G_Assets.mp3_055,3);
         sfx[56] = new Sfx(G_Assets.mp3_056,3);
         sfx[57] = new Sfx(G_Assets.mp3_057,3);
         sfx[58] = new Sfx(G_Assets.mp3_058,3);
         sfx[59] = new Sfx(G_Assets.mp3_059,3);
         sfx[60] = new Sfx(G_Assets.mp3_060,3);
         sfx[61] = new Sfx(G_Assets.mp3_061,3);
         sfx[62] = new Sfx(G_Assets.mp3_062,3);
         sfx[63] = new Sfx(G_Assets.mp3_063,3);
         sfx[64] = new Sfx(G_Assets.mp3_064,3);
         sfx[65] = new Sfx(G_Assets.mp3_065,3);
         sfx[66] = new Sfx(G_Assets.mp3_066,3);
         sfx[67] = new Sfx(G_Assets.mp3_067,3);
         sfx[68] = new Sfx(G_Assets.mp3_068,3);
         sfx[69] = new Sfx(G_Assets.mp3_069,3);
         sfx[70] = new Sfx(G_Assets.mp3_070,3);
         sfx[71] = new Sfx(G_Assets.mp3_071,3);
         sfx[72] = new Sfx(G_Assets.mp3_072,3);
         sfx[73] = new Sfx(G_Assets.mp3_073,3);
         sfx[74] = new Sfx(G_Assets.mp3_074,3);
         sfx[75] = new Sfx(G_Assets.mp3_075,3);
         sfx[76] = new Sfx(G_Assets.mp3_076,3);
         sfx[77] = new Sfx(G_Assets.mp3_077,3);
         sfx[78] = new Sfx(G_Assets.mp3_078,3);
         sfx[79] = new Sfx(G_Assets.mp3_079,3);
         sfx[80] = new Sfx(G_Assets.mp3_080,3);
         sfx[81] = new Sfx(G_Assets.mp3_081,3);
         sfx[82] = new Sfx(G_Assets.mp3_082,3);
         sfx[83] = new Sfx(G_Assets.mp3_083,3);
         sfx[84] = new Sfx(G_Assets.mp3_084,1);
         sfx[85] = new Sfx(G_Assets.mp3_085,3);
         sfx[86] = new Sfx(G_Assets.mp3_086,3);
         sfx[87] = new Sfx(G_Assets.mp3_087,3);
         sfx[88] = new Sfx(G_Assets.mp3_088,3);
         sfx[89] = new Sfx(G_Assets.mp3_089,3);
         sfx[90] = new Sfx(G_Assets.mp3_090,3);
         sfx[91] = new Sfx(G_Assets.mp3_091,3);
         sfx[92] = new Sfx(G_Assets.mp3_092,3);
         sfx[93] = new Sfx(G_Assets.mp3_093,3);
         sfx[94] = new Sfx(G_Assets.mp3_094,3);
         sfx[95] = new Sfx(G_Assets.mp3_095,3);
         sfx[96] = new Sfx(G_Assets.mp3_096,3);
         sfx[97] = new Sfx(G_Assets.mp3_097,3);
         sfx[98] = new Sfx(G_Assets.mp3_098,3);
         sfx[99] = new Sfx(G_Assets.mp3_099,1);
         sfx[100] = new Sfx(G_Assets.mp3_100,1);
         sfx[101] = new Sfx(G_Assets.mp3_101,3);
         sfx[102] = new Sfx(G_Assets.mp3_102,3);
         sfx[103] = new Sfx(G_Assets.mp3_103,3);
         sfx[104] = new Sfx(G_Assets.mp3_104,3);
         sfx[105] = new Sfx(G_Assets.mp3_105,1);
         sfxInitialized = true;
      }
      
      public static function ClearKeyStatus() : void
      {
         // method body index: 131 method index: 131
         keyU = 0;
         keyD = 0;
         keyL = 0;
         keyR = 0;
         keyA = 0;
         keyJ = 0;
         keyG = 0;
         keyU0 = 0;
         keyD0 = 0;
         keyL0 = 0;
         keyR0 = 0;
         keyA0 = 0;
         keyJ0 = 0;
         keyG0 = 0;
         keySuper = [false,false,false,false,false,false,false];
         keySuper0 = [false,false,false,false,false,false,false];
      }
      
      public static function ClearGameLog() : void
      {
         // method body index: 132 method index: 132
         gameLog = "";
         gameLogs = [];
         gameLogc = 0;
         gameLogUpdated = false;
      }
      
      public static function ClearAddGameLogLater() : void
      {
         // method body index: 133 method index: 133
         gameLogLater_s = [];
         gameLogLater_p = [];
      }
      
      public static function AddGameLogLater(param1:String, param2:int = 1) : void
      {
         // method body index: 134 method index: 134
         gameLogLater_s.push(param1);
         gameLogLater_p.push(param2);
      }
      
      public static function GameLogLater_Go() : void
      {
         // method body index: 135 method index: 135
         gi = 0;
         while(gi < gameLogLater_s.length)
         {
            AddGameLog(gameLogLater_s[gi] as String,gameLogLater_p[gi] as int);
            ++gi;
         }
         ClearAddGameLogLater();
      }
      
      public static function AddGameLog(param1:String, param2:int = 1) : void
      {
         // method body index: 136 method index: 136
         if(gameLogs.length < 8 && !Global.battleMode || gameLogs.length < 5)
         {
            gameLogs.push(param1);
            gameLog += param1 + "<br/>\n";
         }
         else
         {
            gameLogs.shift();
            gameLogs.push(param1);
            gameLog = "";
            gi = 0;
            while(gi < gameLogs.length)
            {
               gameLog += (gameLogs[gi] as String) + "<br/>\n";
               ++gi;
            }
         }
         if(gameLogc <= gameLogc0 - 10)
         {
            if(gameLogc > 0)
            {
               gameLogc = gameLogc0 - 10;
            }
            else
            {
               gameLogc = gameLogc0;
            }
         }
         gameLogUpdated = true;
      }
      
      public static function GenTextA(param1:int, param2:int, param3:String, param4:String, param5:uint, param6:String, param7:Boolean = false, param8:Boolean = false) : TextField
      {
         // method body index: 137 method index: 137
         var _loc9_:TextFormat = null;
         var _loc11_:TextField = null;
         if(param8)
         {
            _loc9_ = new TextFormat(param4,5,null,param6);
         }
         else
         {
            _loc9_ = new TextFormat(param4,5,param5,param6);
         }
         var _loc10_:* = 5;
         _loc11_ = new TextField();
         _loc11_.embedFonts = _loc9_.font != "Arial";
         _loc11_.autoSize = TextFieldAutoSize.LEFT;
         _loc11_.mouseEnabled = false;
         if(param7)
         {
            _loc9_.align = TextFormatAlign.CENTER;
         }
         _loc9_.size = _loc10_;
         _loc11_.defaultTextFormat = _loc9_;
         _loc11_.setTextFormat(_loc9_);
         if(param8)
         {
            _loc11_.htmlText = param3;
         }
         else
         {
            _loc11_.text = param3;
         }
         gtr = param1;
         gts = param2;
         while(_loc10_ < 1000 && _loc11_.width <= gtr && _loc11_.height <= gts)
         {
            if(_loc10_ * (gtr / _loc11_.width - 1) > 1 && _loc10_ * (gts / _loc11_.height - 1) > 1)
            {
               if(gtr / _loc11_.width > gts / _loc11_.height)
               {
                  _loc10_ = int(Math.floor(_loc10_ * (gts / _loc11_.height)));
               }
               else
               {
                  _loc10_ = int(Math.floor(_loc10_ * (gtr / _loc11_.width)));
               }
            }
            else
            {
               _loc10_ += 1;
            }
            _loc9_.size = _loc10_;
            _loc11_.defaultTextFormat = _loc9_;
            _loc11_.setTextFormat(_loc9_);
         }
         while(_loc10_ > 5 && (_loc11_.width > gtr || _loc11_.height > gts))
         {
            _loc10_--;
            _loc9_.size = _loc10_;
            _loc11_.defaultTextFormat = _loc9_;
            _loc11_.setTextFormat(_loc9_);
         }
         return _loc11_;
      }
   }
}

