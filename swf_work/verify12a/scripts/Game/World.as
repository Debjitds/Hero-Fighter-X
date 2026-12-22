package Game
{
   import Data.*;
   import NetworkData.*;
   import Storys.DramaA;
   import Storys.DramaAction;
   import Storys.DramaObj;
   import Storys.DramaTalk;
   import Storys.StoryBar;
   import Storys.StoryObj;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.Shape;
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.filters.*;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   
   public class World
   {
      
      internal static var last_command_ai:int;
      
      internal static var last_command_x:int;
      
      internal static var last_command_y:int;
      
      internal static var last_command_r:int;
      
      internal static var last_command_ai_half:int;
      
      internal static var last_command_x_half:int;
      
      internal static var last_command_y_half:int;
      
      internal static var last_command_r_half:int;
      
      public static var keypoint:Array;
      
      public static var region:Array;
      
      public static var team_ai:Array;
      
      public static var ta:Bg_team_ai;
      
      public static var bt_soldier_lev:Number;
      
      public static var playerLabel:Bitmap;
      
      public static var tempbm:Bitmap;
      
      public static var tempbmp:BitmapData;
      
      public static var temptext:TextField;
      
      public static var temptf:TextFormat;
      
      public static var outline:GlowFilter;
      
      public static var talktext:String;
      
      public static var di:int;
      
      public static var curFsr:Number;
      
      public static var tempSpt:Spt;
      
      public static var temps:String;
      
      public static var tempName:String;
      
      public static var tempTalk:DramaTalk;
      
      public static var bm2:BitmapData;
      
      public static var matrix2:Matrix;
      
      private static var newHorse:ObjH;
      
      private static var victimB:Body;
      
      private static var tempAI:int;
      
      private static var tempObj:ObjI;
      
      public static var aoi:int;
      
      // method body index: 417 method index: 417
      public static var player_time:int = // method body index: 417 method index: 417
      0;
      
      public static var player_c:int = // method body index: 417 method index: 417
      0;
      
      internal static const effectdur:int = // method body index: 417 method index: 417
      15;
      
      internal static const effectdurfast:int = // method body index: 417 method index: 417
      5;
      
      public static var showAD:int = // method body index: 417 method index: 417
      0;
      
      public static const showAD0:int = // method body index: 417 method index: 417
      165;
      
      public static var talkBm:BitmapData = // method body index: 417 method index: 417
      null;
      
      public static var dummyWorld:World = // method body index: 417 method index: 417
      null;
      
      public static var dummyObj:ObjH = // method body index: 417 method index: 417
      null;
      
      public static var talkLang:String = // method body index: 417 method index: 417
      "";
      
      public static var talkSpt:Spt = // method body index: 417 method index: 417
      null;
      
      public static var talkApp:String = // method body index: 417 method index: 417
      null;
      
      public static var talkTeam:int = // method body index: 417 method index: 417
      -1;
      
      public static var talkHalfRes:Boolean = // method body index: 417 method index: 417
      false;
      
      public static var talkString:String = // method body index: 417 method index: 417
      "";
      
      public static var sfx_rand:Number = // method body index: 417 method index: 417
      0;
      
      public static const hac0:Number = // method body index: 417 method index: 417
      1;
      
      public static const cac0:Number = // method body index: 417 method index: 417
      1 / 2.6;
      
      public static const cah0:Number = // method body index: 417 method index: 417
      1 / 1.2;
      
      public static var hac:Number = // method body index: 417 method index: 417
      hac0;
      
      public static var tac:Number = // method body index: 417 method index: 417
      cac0;
      
      public static var cat:Number = // method body index: 417 method index: 417
      cac0;
      
      public static var cah:Number = // method body index: 417 method index: 417
      cah0;
      
      public static var blinktext:String = // method body index: 417 method index: 417
      "";
      
      public static var blinkcolor:uint = // method body index: 417 method index: 417
      16777215;
      
      public static var blinkhtml:Boolean = // method body index: 417 method index: 417
      false;
      
      public static var teamColor:Array = // method body index: 417 method index: 417
      [4294967295,4283407359,4294932343,4278246656,4294955852];
      
      private static var goGoGo_LeftBm:BitmapData = // method body index: 417 method index: 417
      new G_Assets.goGoGo_LeftCls().bitmapData;
      
      private static var goGoGo_RightBm:BitmapData = // method body index: 417 method index: 417
      new G_Assets.goGoGo_RightCls().bitmapData;
      
      private static var clear1Bm:BitmapData = // method body index: 417 method index: 417
      new G_Assets.clear1Cls().bitmapData;
      
      private static var clear2Bm:BitmapData = // method body index: 417 method index: 417
      new G_Assets.clear2Cls().bitmapData;
      
      private static var clear3Bm:BitmapData = // method body index: 417 method index: 417
      new G_Assets.clear3Cls().bitmapData;
      
      private static var clear4Bm:BitmapData = // method body index: 417 method index: 417
      new G_Assets.clear4Cls().bitmapData;
      
      private static var clear5Bm:BitmapData = // method body index: 417 method index: 417
      new G_Assets.clear5Cls().bitmapData;
      
      private static const NotDefined:int = // method body index: 417 method index: 417
      -99999;
      
      public static var hitF:int = // method body index: 417 method index: 417
      0;
      
      public static var guardF:int = // method body index: 417 method index: 417
      0;
      
      public static var dustF:int = // method body index: 417 method index: 417
      0;
      
      public static var magicF:int = // method body index: 417 method index: 417
      0;
      
      public static var gopointF:int = // method body index: 417 method index: 417
      0;
      
      public static var icePieceF:int = // method body index: 417 method index: 417
      0;
      
      public static var plusoneF:int = // method body index: 417 method index: 417
      0;
      
      public static var plusfiveF:int = // method body index: 417 method index: 417
      0;
      
      public static var plusthreeF:int = // method body index: 417 method index: 417
      0;
      
      public static var burnSmokeF:int = // method body index: 417 method index: 417
      0;
      
      private static var effectFrameIsInit:Boolean = // method body index: 417 method index: 417
      false;
      
      public static const hitBlend:String = // method body index: 417 method index: 417
      "screen";
      
      public static const guardBlend:String = // method body index: 417 method index: 417
      "screen";
      
      public static const dustBlend:String = // method body index: 417 method index: 417
      null;
      
      public static const magicBlend:String = // method body index: 417 method index: 417
      "screen";
      
      public static const gopointBlend:String = // method body index: 417 method index: 417
      null;
      
      public static const hitZ:Boolean = // method body index: 417 method index: 417
      false;
      
      public static const guardZ:Boolean = // method body index: 417 method index: 417
      false;
      
      public static const dustZ:Boolean = // method body index: 417 method index: 417
      true;
      
      public static const magicZ:Boolean = // method body index: 417 method index: 417
      false;
      
      public static const gopointZ:Boolean = // method body index: 417 method index: 417
      false;
      
      private static const sfxTypeSword:int = // method body index: 417 method index: 417
      0;
      
      private static const sfxTypeFist:int = // method body index: 417 method index: 417
      1;
      
      private static const sfxTypeCatch:int = // method body index: 417 method index: 417
      2;
      
      private static const sfxTypeBat:int = // method body index: 417 method index: 417
      3;
      
      public static const sfxTypeIceGuard:int = // method body index: 417 method index: 417
      4;
      
      private static const sfxTypeIce:int = // method body index: 417 method index: 417
      100;
      
      private static const sfxTypeFire:int = // method body index: 417 method index: 417
      101;
      
      private static const sfxTypeThunder:int = // method body index: 417 method index: 417
      102;
      
      private static const sfxTypeFireInfect:int = // method body index: 417 method index: 417
      111;
      
      private static const sfxTypeThunderInfect:int = // method body index: 417 method index: 417
      112;
      
      public static var dig24:int = // method body index: 417 method index: 417
      0;
      
      public static var dig12:int = // method body index: 417 method index: 417
      0;
      
      public static var dig6:int = // method body index: 417 method index: 417
      0;
      
      public static var dig:int = // method body index: 417 method index: 417
      0;
      
      public static var teamHasHuman:Array = // method body index: 417 method index: 417
      [];
      
      public static var mapC_:int = // method body index: 417 method index: 417
      12;
      
      public static var mapX:int = // method body index: 417 method index: 417
      0;
      
      public static var mapBottom:int = // method body index: 417 method index: 417
      0;
      
      public static var mapScale:Number = // method body index: 417 method index: 417
      1;
      
      public static var bt_battle_scale:Number = // method body index: 417 method index: 417
      1;
      
      public static var bt_max_troop_no:int = // method body index: 417 method index: 417
      12;
      
      public static var bt_soldier_num:int = // method body index: 417 method index: 417
      12;
      
      public static var bt_soldier_onfield_num:int = // method body index: 417 method index: 417
      4;
      
      public static var bt_autohire:Boolean = // method body index: 417 method index: 417
      true;
      
      public static var bt_home_danger:Boolean = // method body index: 417 method index: 417
      false;
      
      public static var bt_com_no:int = // method body index: 417 method index: 417
      0;
      
      public static var bt_q:Array = // method body index: 417 method index: 417
      [0,0,0,0];
      
      public static var bt_with_human:Array = // method body index: 417 method index: 417
      [false,false,false,false];
      
      public static var bt_reg_q:Array = // method body index: 417 method index: 417
      [[0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0]];
      
      public static var bt_reg_qa:Array = // method body index: 417 method index: 417
      [[0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0]];
      
      public static var bt_rand_q:Array = // method body index: 417 method index: 417
      [0,0,0,0];
      
      public static var bt_money:Array = // method body index: 417 method index: 417
      [0,0,0,0];
      
      public static var bt_at:Array = // method body index: 417 method index: 417
      [0,0,0,0];
      
      public static var bt_half:Array = // method body index: 417 method index: 417
      [false,false,false,false];
      
      public static var bt_tg:Array = // method body index: 417 method index: 417
      [-1,-1,-1,-1];
      
      public static var bt_af:Array = // method body index: 417 method index: 417
      [-1,-1,-1,-1];
      
      public static var bt_tr:Array = // method body index: 417 method index: 417
      [-1,-1,-1,-1];
      
      public static var bt_wp:Array = // method body index: 417 method index: 417
      [-1,-1,-1,-1];
      
      public static var bt_tg0:Array = // method body index: 417 method index: 417
      [-1,-1,-1,-1];
      
      public static var bt_tr0:Array = // method body index: 417 method index: 417
      [-1,-1,-1,-1];
      
      public static var bt_wp0:Array = // method body index: 417 method index: 417
      [-1,-1,-1,-1];
      
      public static var bt_atk_def:Array = // method body index: 417 method index: 417
      [1,1,1,1];
      
      public static var bt_kill:Array = // method body index: 417 method index: 417
      [0,0,0,0];
      
      public static var bt_cn:Array = // method body index: 417 method index: 417
      [0,0,0,0];
      
      public static var bt_troop:Array = // method body index: 417 method index: 417
      [[],[],[],[]];
      
      public static var bt_exist:Array = // method body index: 417 method index: 417
      [false,false,false,false];
      
      public static var bt_out_of_path:Boolean = // method body index: 417 method index: 417
      false;
      
      public static var bt_at_order:Array = // method body index: 417 method index: 417
      [0,0,0,0];
      
      public static var bt_team:Array = // method body index: 417 method index: 417
      [];
      
      public static var bt_at_path_end:Array = // method body index: 417 method index: 417
      [false,false,false,false];
      
      public static var bt_ambush_troop:Array = // method body index: 417 method index: 417
      [[],[],[],[]];
      
      public static var bt_ambush:Array = // method body index: 417 method index: 417
      [false,false,false,false];
      
      public static var bt_finalblow:Array = // method body index: 417 method index: 417
      [false,false,false,false];
      
      public static var bt_ally_green:int = // method body index: 417 method index: 417
      0;
      
      public static var bt_ally_money:int = // method body index: 417 method index: 417
      0;
      
      public static var bt_ally_time:int = // method body index: 417 method index: 417
      0;
      
      public static var bt_mine_earn:int = // method body index: 417 method index: 417
      3;
      
      public static var bt_castle_earn:int = // method body index: 417 method index: 417
      3;
      
      public static const bt_earn_time:int = // method body index: 417 method index: 417
      10 * 33;
      
      public static var bt_castle_obj:Array = // method body index: 417 method index: 417
      [null,null,null,null];
      
      public static var bt_lose:Array = // method body index: 417 method index: 417
      [false,false,false,false];
      
      public static var bt_hire_id:Array = // method body index: 417 method index: 417
      new Array();
      
      public static var bt_hired_no:Array = // method body index: 417 method index: 417
      new Array();
      
      public static var bt_hire_price:Array = // method body index: 417 method index: 417
      new Array();
      
      public static var bt_hire_h:Array = // method body index: 417 method index: 417
      new Array();
      
      public static const kill_earn:int = // method body index: 417 method index: 417
      0;
      
      public static const kill_earn2:int = // method body index: 417 method index: 417
      0;
      
      public static var ztage:Stage = // method body index: 417 method index: 417
      null;
      
      public static var bmp:Array = // method body index: 417 method index: 417
      [];
      
      public static var text:Array = // method body index: 417 method index: 417
      [];
      
      public static var talktextsize:int = // method body index: 417 method index: 417
      -1;
      
      public static var gamepad_y:int = // method body index: 417 method index: 417
      -1;
      
      public static var drawdig2:int = // method body index: 417 method index: 417
      0;
      
      public static var drawdig4:int = // method body index: 417 method index: 417
      0;
      
      public static var skipEff:int = // method body index: 417 method index: 417
      0;
      
      public static var skipEff0:int = // method body index: 417 method index: 417
      150;
      
      public static var tempX0:int = // method body index: 417 method index: 417
      0;
      
      public static var tempY0:int = // method body index: 417 method index: 417
      0;
      
      public static var tempX:int = // method body index: 417 method index: 417
      0;
      
      public static var tempY:int = // method body index: 417 method index: 417
      0;
      
      public static var tempZ:int = // method body index: 417 method index: 417
      0;
      
      public static var matrix:Matrix = // method body index: 417 method index: 417
      new Matrix();
      
      public static var stageW:int = // method body index: 417 method index: 417
      960;
      
      public static var stageH:int = // method body index: 417 method index: 417
      640;
      
      private static const mirThes:int = // method body index: 417 method index: 417
      20;
      
      public static const brkGuard:int = // method body index: 417 method index: 417
      180;
      
      private static const brkNotGuardable:int = // method body index: 417 method index: 417
      500;
      
      private static const fallStrong:int = // method body index: 417 method index: 417
      300;
      
      private static const fallSuperAtk:int = // method body index: 417 method index: 417
      500;
      
      public static const brkStart:int = // method body index: 417 method index: 417
      120;
      
      public static const brkStart2:int = // method body index: 417 method index: 417
      180;
      
      public static const brkStart3:int = // method body index: 417 method index: 417
      150;
      
      private static const fallUpLim:int = // method body index: 417 method index: 417
      240;
      
      private static const fallhit1:int = // method body index: 417 method index: 417
      60;
      
      private static const fallhit2:int = // method body index: 417 method index: 417
      120;
      
      public static const fallhit3:int = // method body index: 417 method index: 417
      180;
      
      public static const allowBreakFall:int = // method body index: 417 method index: 417
      170;
      
      private static const noFallBeforeHit2:int = // method body index: 417 method index: 417
      120;
      
      private static const defVy:int = // method body index: 417 method index: 417
      -38;
      
      private static const defVy2:int = // method body index: 417 method index: 417
      -25;
      
      private static const spin1Thes:int = // method body index: 417 method index: 417
      80;
      
      private static const spin3Thes:int = // method body index: 417 method index: 417
      -89;
      
      private static var nextObjID:uint = // method body index: 417 method index: 417
      1;
      
      public var last_hire_t:int = -1;
      
      public var last_ambush:int = -99999;
      
      public var ff:Boolean = false;
      
      public var mapsyr:Number = 1;
      
      public var last_play_sfx_77:int = 0;
      
      public var last_red_potion:int = 0;
      
      public var last_blue_potion:int = 0;
      
      public var last_puppet_hp:int = 0;
      
      public var total_dragon:int = 0;
      
      public var last_dragon_time:int = 0;
      
      public var enemyKilledCount:int = 0;
      
      public var topy2:int;
      
      public var boty2:int;
      
      public var boty_topy_2:int;
      
      public var bgh2:int;
      
      public var left:int;
      
      public var right:int;
      
      public var leftFrom:int;
      
      public var rightFrom:int;
      
      public var leftTarget:int;
      
      public var rightTarget:int;
      
      public var leftTarget2:int;
      
      public var rightTarget2:int;
      
      public var bar_i:int;
      
      public var enemy_exist:Boolean;
      
      public var need_check_enemy:Boolean;
      
      public var need_check_human:Boolean;
      
      public var drama_hit_a:Boolean = false;
      
      public var drama_hit_g:Boolean = false;
      
      public var boss_num:int;
      
      public var human_num:Number = -1;
      
      public var curBar:StoryBar = null;
      
      public var prevBar:StoryBar = null;
      
      public var grpReserved_total_begin:int = 0;
      
      public var grpReserved_total:int = 0;
      
      public var grpReserved:Array = // method body index: 419 method index: 419
      [0,0,0,0,0,0];
      
      public var grpForBoss:Array = // method body index: 419 method index: 419
      [false,false,false,false,false,false];
      
      public var grpAlive:Array = // method body index: 419 method index: 419
      [false,false,false,false,false,false];
      
      public var objRecy:Array = // method body index: 419 method index: 419
      new Array();
      
      public var storyWalk:int = 0;
      
      public var inputIgnored:Boolean = false;
      
      public const goGoGoStart:int = 159;
      
      public var goGoGo:int = 0;
      
      public var goGoGoLeft:Boolean = false;
      
      public var goGoGoRight:Boolean = false;
      
      public var storyEffect:int = 0;
      
      public var yellowEffect:Boolean = false;
      
      public var dark:Boolean = false;
      
      public var alertT:Array = null;
      
      public var alertB:Array = null;
      
      public var alertC:Array = null;
      
      public var alertH:Array = null;
      
      private var quickSkip:Boolean = false;
      
      public var playingDrama:Boolean = false;
      
      public var actionPerforming:Boolean = false;
      
      public var assignDramaA:Boolean = false;
      
      public var actionI:int = 0;
      
      public var total_num_bar_with_enemy:int = 0;
      
      public var passed_num_bar_with_enemy:int = 0;
      
      public var sentLevelUpMsg:Boolean = false;
      
      public var fixScale:Number = -1;
      
      public var id:String;
      
      public var obj_are_backuped:Boolean = false;
      
      public var objZ_backup:Array = // method body index: 419 method index: 419
      new Array();
      
      public var obj_backup:Array = // method body index: 419 method index: 419
      new Array();
      
      public var obj_drama:Array = // method body index: 419 method index: 419
      new Array();
      
      public var objHash:Array = // method body index: 419 method index: 419
      new Array();
      
      public var obj:Array = // method body index: 419 method index: 419
      new Array();
      
      public var objZ:Array = // method body index: 419 method index: 419
      new Array();
      
      public var objComputerBackup:Array = // method body index: 419 method index: 419
      new Array();
      
      public var mliOurBackup:Array = // method body index: 419 method index: 419
      new Array();
      
      public var objT:Array = // method body index: 419 method index: 419
      new Array();
      
      public var sw:uint;
      
      public var sh:uint;
      
      public var sclCX:Number = -99999;
      
      public var sclCY:Number = 0;
      
      public var sclX:Number = -99999;
      
      public var sclY:Number = 0;
      
      public var sclX2:Number = // method body index: 419 method index: 419
      -NotDefined;
      
      public var sclY2:Number = 0;
      
      public var scale:Number = 0.5;
      
      public var sclObj:Obj = null;
      
      public var clock:int = 0;
      
      public var fightclock:int = 0;
      
      public var lastpauseclock:int = 0;
      
      public var friction:Number = 1.6;
      
      public var frictionZ:Number = 1.05;
      
      public var gravity:Number = 7;
      
      public var stunDx:int = 6;
      
      public var bg:Bg = null;
      
      public var objBgGened:Boolean = false;
      
      public var vib:int = 0;
      
      private var sfxType:int = 0;
      
      public var winTeam:int = -2;
      
      private var winMan:String = "";
      
      public var winWaitC:int = 0;
      
      public var checkRuleC:int = 0;
      
      public var drawMapC:int = 1;
      
      public var endMessage:String = "";
      
      private var p1Obj:ObjH = null;
      
      private var p2Obj:ObjH = null;
      
      private var p3Obj:ObjH = null;
      
      private var p1DefH:int = 0;
      
      private var p2DefH:int = 0;
      
      private var p3DefH:int = 0;
      
      private var p1Label:BitmapData = null;
      
      private var p2Label:BitmapData = null;
      
      private var p3Label:BitmapData = null;
      
      private var p1LabelH:BitmapData = null;
      
      private var p2LabelH:BitmapData = null;
      
      private var p3LabelH:BitmapData = null;
      
      private var teamNum:Array = // method body index: 419 method index: 419
      [];
      
      private var teamReserved:Array = // method body index: 419 method index: 419
      [];
      
      private var teamHasHero:Array = // method body index: 419 method index: 419
      [false,false,false,false];
      
      public var mapC:int = 1;
      
      private var mapBm:BitmapData;
      
      private var mapRect:Rectangle;
      
      private var mapRect2:Rectangle;
      
      private var mapRect2f:Rectangle;
      
      private var mapRect3:Rectangle;
      
      private var mapRect3f:Rectangle;
      
      private var mapRect4:Rectangle;
      
      private var mapRect4f:Rectangle;
      
      private var mapShape:Shape;
      
      private var mapRect2v:Rectangle;
      
      private var mapRect2h:Rectangle;
      
      public var rebornQueueTime:Array = // method body index: 419 method index: 419
      [0,0,0,0];
      
      private var tobje:ObjE;
      
      private var rssof_i:int;
      
      private var rssof_oi:ObjI;
      
      private var rssof_oh:ObjH;
      
      private var kso_i:int;
      
      private var kso_o:Obj;
      
      private var agpp_i:int;
      
      private var agpp_o:Obj;
      
      private var buo_i:int;
      
      private var rbo_i:int;
      
      private var rbo_o:Obj;
      
      public var tempreg:Bg_region;
      
      public var too_slow_lowres_suggested:Boolean = false;
      
      private var draw_o:Obj;
      
      private var drawCombineDig:int = 0;
      
      private var standedO:Obj;
      
      public var r0:int;
      
      private var r1:int;
      
      private var r2:int;
      
      private var r3:int;
      
      private var r4:int;
      
      private var r5:int;
      
      private var ro:Obj;
      
      private var ro1:Obj;
      
      private var ro2:Obj;
      
      private var sclcx:int;
      
      private var sclcy:int;
      
      private var tdistx:int;
      
      private var tdisty:int;
      
      private var sclW_2:int;
      
      private var sclH_2:int;
      
      private var sclx1:int;
      
      private var scly1:int;
      
      private var sclx2:int;
      
      private var scly2:int;
      
      private var allx1:int;
      
      private var ally1:int;
      
      private var allx2:int;
      
      private var ally2:int;
      
      private var sclNo:int;
      
      private var scaleX:Number;
      
      private var scaleY:Number;
      
      private var pi:int;
      
      private var plen:Number;
      
      private var mLen:Number;
      
      private var minPt:Bg_obsPt;
      
      private var pIn:Boolean = true;
      
      private var pt0:Bg_obsPt;
      
      private var targetSclCX:Number;
      
      private var targetSclCY:Number;
      
      private var targetSclX:Number;
      
      private var targetSclY:Number;
      
      private var targetScale:Number;
      
      private var obs:Bg_obs;
      
      private var sclW:int;
      
      private var allW:int;
      
      private var allR:Number;
      
      private var sclH:int;
      
      private var allH:int;
      
      private var stb:Number;
      
      public var latency:int;
      
      private var tempMsg:String;
      
      private var s1same:Boolean;
      
      private var s2same:Boolean;
      
      private var s3same:Boolean;
      
      private var tempVx6:Number;
      
      private var tempVy6:Number;
      
      private var time_180:int;
      
      private var past_ssf:int;
      
      private var bgcx:int;
      
      private var bgcy:int;
      
      private var tempi:int;
      
      private var tempj:int;
      
      private var tempk:int;
      
      private var tempn:int;
      
      private var tempR:int;
      
      private var tempKP:Bg_keypoint;
      
      private var command_i:int;
      
      private var gos_i:int;
      
      private var tg_i:int;
      
      private var reg_i:int;
      
      private var order_i:int;
      
      private var start_region_total_enemy_q:int;
      
      private var path_total_enemy_q:int;
      
      private var reg_total_enemy_q:int;
      
      private var reg_with_human:Boolean;
      
      private var reg_total_friend_q:int;
      
      private var si:int;
      
      private var sj:int;
      
      private var sn:int;
      
      private var soH:ObjH;
      
      private var storyObj:StoryObj;
      
      private var dramaObj:DramaObj;
      
      private var dramaAction:DramaAction;
      
      private var checkrule_i:int;
      
      private var drama_dai:int;
      
      private var drama_dramaA:DramaA;
      
      private var drama_allDone:Boolean;
      
      private var bar_tl:int;
      
      private var bar_tr:int;
      
      private var mR:int;
      
      private var mR2:int;
      
      private var mR3:int;
      
      private var facing_camera_dx:int = 0;
      
      private var tempf:Number = 0;
      
      private var ViewLeft:Boolean = false;
      
      private var ViewRight:Boolean = false;
      
      private var chn_i:int;
      
      private var chn_objtemp:Obj;
      
      private var iai:int;
      
      private var ainfo:AttackingInfo;
      
      private var aList:Array;
      
      private var aForLen:int;
      
      private var victim:Obj;
      
      private var a1:Attack;
      
      private var a2:Attack;
      
      private var backAdd:int = 0;
      
      private var victimG:Number = 0;
      
      private var aFacing:int = 0;
      
      private var vrid:ObjH;
      
      private var vcau:ObjH;
      
      private var vhdr:ObjH;
      
      private var ahdr:ObjH;
      
      private var evx:Number = 0;
      
      private var evy:Number = 0;
      
      private var evz:Number = 0;
      
      private var attacker:Obj;
      
      private var ite_td:int;
      
      private var attackerH:ObjH;
      
      private var victimH:ObjH;
      
      private var victimI:ObjI;
      
      private var victimInFallAct:Boolean;
      
      private var victimInLieAct:Boolean;
      
      private var ao:ObjI;
      
      private var vo:ObjI;
      
      private var gpph_i:int;
      
      private var gpph_oh:ObjH;
      
      private var gpp_i:int;
      
      private var gpp_oh:ObjH;
      
      private var hpDeducted:int = 0;
      
      private var brk_to_add:int = 0;
      
      private var hero_victim_protect:Boolean = false;
      
      private var stun_to_set:int = 0;
      
      private var effStr:Number = 1;
      
      private var ai:int;
      
      private var f1:Frame;
      
      private var f2:Frame;
      
      private var atk2:Attack;
      
      private var atkBx2:Box;
      
      private var caa:Boolean;
      
      private var co1:Obj;
      
      private var co2:Obj;
      
      private var co1facing:int;
      
      private var co2facing:int;
      
      private var co1team:int;
      
      private var co2team:int;
      
      private var co1ateam:int;
      
      private var co2ateam:int;
      
      private var b1x1:int;
      
      private var b1x2:int;
      
      private var b1y1:int;
      
      private var b1y2:int;
      
      private var b1z1:int;
      
      private var b1z2:int;
      
      private var b2x1:int;
      
      private var b2x2:int;
      
      private var b2y1:int;
      
      private var b2y2:int;
      
      private var b2z1:int;
      
      private var b2z2:int;
      
      private var atkBx1:Box;
      
      private var atk1:Attack;
      
      private var bdy:Body;
      
      private var bi:int;
      
      private var aedi:int;
      
      private var found1:Boolean;
      
      private var found2:Boolean;
      
      private var diffZ:Number;
      
      private var diffX:Number;
      
      private var diffY:Number;
      
      private var diffS:Number;
      
      private var r:Number;
      
      private var tw:int;
      
      private var tt:int;
      
      private var th:int;
      
      private var w1:Number;
      
      private var w2:Number;
      
      private var oh1:ObjH;
      
      private var oh2:ObjH;
      
      private var of1:Frame;
      
      private var of2:Frame;
      
      private var ob1:Body;
      
      private var ob2:Body;
      
      private var preLandY:int;
      
      private var _o1FootY:int;
      
      private var _o1f:Frame;
      
      private var _o2f:Frame;
      
      private var tempID:String;
      
      private var lotfi:int;
      
      private var lotx:int = -1;
      
      private var loty:int;
      
      private var lotz:int;
      
      private var newObjE:ObjE;
      
      private var newObj:Obj;
      
      private var ri:int;
      
      private var keyI2C:Array = // method body index: 419 method index: 419
      [["u","d","l","r","a","j","g","c"],["u","d","r","l","a","j","g","c"]];
      
      private var kc:int;
      
      private var ppp:int;
      
      private var bbb:int;
      
      private var li:int;
      
      private var newO:ObjH;
      
      private var newO2:ObjH;
      
      private var mi:int;
      
      private var mj:int;
      
      private var ml:ManList;
      
      private var ki:int;
      
      private var con:int;
      
      private var len:int;
      
      private var mobj:ObjH;
      
      private var notSynched:Boolean = false;
      
      private var fkr:String = "";
      
      private var fk:String = "";
      
      private var fi:int;
      
      private var temptroop:Bt_troop;
      
      private var temptroop2:Bt_troop;
      
      private var mergetroop:Bt_troop;
      
      private var newtroop:Bt_troop;
      
      private var kn:int;
      
      private var templist:Array;
      
      public var drch:Obj = null;
      
      private var drch_id:String;
      
      public var keyi:int;
      
      private var ck_i:int;
      
      private var ck_ml:ManList;
      
      private var sfxToPlayI:Array = // method body index: 419 method index: 419
      [];
      
      private var sfxToPlayV:Array = // method body index: 419 method index: 419
      [];
      
      private var sfxToPlayP:Array = // method body index: 419 method index: 419
      [];
      
      private var sfxToPlayHash:Array = // method body index: 419 method index: 419
      [];
      
      private var dist:Number = 0;
      
      private var v:Number = 0;
      
      private var p:Number = 0;
      
      private var sfxIn:int;
      
      private var sfxN:int;
      
      private var sv:Number;
      
      public var gopointx:int;
      
      public var gopointz:int;
      
      public var gopointy:int;
      
      public var gopointObs:Boolean;
      
      private var ccsc_bar:StoryBar;
      
      private var ccsc_i:int;
      
      private var ccsc_using_char:Array;
      
      private var ccsc_key:String;
      
      public function World(param1:int, param2:int)
      {
         // method body index: 419 method index: 419
         var _loc3_:int = 0;
         super();
         ClearBmAndText();
         if(bmp[0] == null)
         {
            bmp[0] = new BitmapData(stageW * 0.1,stageH * 0.1,false,0);
         }
         if(bmp[1] == null)
         {
            bmp[1] = new BitmapData(stageW * 0.1,stageH * 0.1,false,16777215);
         }
         if(bmp[2] == null)
         {
            bmp[2] = new BitmapData(stageW * 0.1,stageH * 0.1,true,1996488704);
         }
         if(bmp[5] == null)
         {
            bmp[5] = new BitmapData(stageW * 0.1,stageH * 0.1,true,633970944);
         }
         if(param1 != 1000 || param2 != 1000)
         {
            stageW = param1;
            stageH = param2;
         }
         hac = hac0;
         tac = cac0;
         cat = cac0;
         cah = cah0;
         if(Global.playing_mode == C.mode_story || Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
         {
            tac = (tac + 1) / 2;
            cat = (cat + 1) / 2;
            cah = hac;
            tac *= Global.hp_mult;
            cat *= Global.hp_mult;
            cah *= Global.hp_mult;
            hac *= Global.hp_mult;
         }
         cat *= Global.enemy_attack_x;
         cah *= Global.enemy_attack_x;
         if(Global.playing_mode == C.mode_battle)
         {
            hac = tac = cat = cah = 1;
            if(Global.playing_act == 0)
            {
               hac = 1.3;
               tac = 1.3;
               cat = 0.8;
               cah = 0.8;
            }
            else if(Global.playing_act == 1)
            {
               hac = 1.2;
               tac = 1.2;
               cat = 0.85;
               cah = 0.85;
            }
            else if(Global.playing_act == 2)
            {
               hac = 1.1;
               tac = 1.1;
               cat = 0.9;
               cah = 0.9;
            }
         }
         this.enemyKilledCount = 0;
         if(bm2 == null)
         {
            bm2 = new BitmapData(480,270,false,0);
         }
         if(matrix2 == null)
         {
            matrix2 = new Matrix();
            matrix2.scale(2,2);
         }
         last_command_ai = ObjH.cmd_KeepClose;
         last_command_ai_half = ObjH.cmd_FreeMove;
         this.latency = Global.latency;
         this.mapRect = new Rectangle(0,0,4,4);
         this.mapRect2 = new Rectangle(0,0,8,8);
         this.mapRect2f = new Rectangle(0,0,8,6);
         this.mapRect2v = new Rectangle(0,0,8,2);
         this.mapRect2h = new Rectangle(0,0,2,8);
         this.mapRect3 = new Rectangle(0,0,12,12);
         this.mapRect3f = new Rectangle(0,0,12,9);
         this.mapRect4 = new Rectangle(0,0,16,16);
         this.mapRect4f = new Rectangle(0,0,20,16);
         this.mapBm = MapGadget.bmNew;
         mapScale = 0.7 * (stageW / 960 + stageH / 540) / 2;
         mapX = 0;
         if(Global.playing_mode == C.mode_battle)
         {
            mapBottom = Math.ceil(mapScale * MapGadget.this_height);
         }
         else
         {
            mapBottom = 0;
         }
         this.sw = stageW;
         this.sh = stageH;
         if(!effectFrameIsInit)
         {
            this.InitEffectFrame();
         }
         ObjH.diff = Global.diff;
         ObjH.diff02 = Global.diff * 0.2;
         ObjH.diff01 = Global.diff * 0.1;
         ObjH.diff30_add1 = Global.diff * 30 + 1;
         dig24 = 0;
         dig12 = 0;
         dig6 = 0;
         dig = 0;
         drawdig2 = 0;
         drawdig4 = 0;
         skipEff = 0;
         skipEff0 = 150;
         G.fs = 0;
         G.fs2 = 0;
         this.alertT = null;
         this.alertB = null;
         this.alertC = null;
         this.alertH = null;
         this.left = this.leftTarget = this.leftTarget2 = this.leftFrom = 0;
         this.right = this.rightTarget = this.rightTarget2 = this.rightFrom = 999999;
         this.bar_i = 0;
         this.need_check_enemy = false;
         this.need_check_human = false;
         this.enemy_exist = false;
         if(Global.storyMode)
         {
            this.total_num_bar_with_enemy = 0;
            _loc3_ = 0;
            while(_loc3_ < Global.storyChosen.bar.length)
            {
               this.curBar = Global.storyChosen.bar[_loc3_] as StoryBar;
               if(this.curBar.obj != null)
               {
                  ++this.total_num_bar_with_enemy;
               }
               _loc3_++;
            }
            this.passed_num_bar_with_enemy = 0;
         }
         this.boss_num = 0;
         this.human_num = -1;
         this.curBar = null;
         this.prevBar = null;
         Global.card_counter = 0;
         Global.card_timer = -1;
         Global.card_show_inuse = false;
         if(Global.gamesetup_card == C.card_6)
         {
            Global.has_drain_effect = true;
            Global.card_counter = 1;
         }
         if(Global.gamesetup_card == C.card_16)
         {
            Global.has_drain_effect = true;
            Global.card_counter = 1;
         }
         if(Global.gamesetup_card == C.card_7 || Global.gamesetup_card == C.card_8 || Global.gamesetup_card == C.card_9 || Global.gamesetup_card == C.card_10)
         {
            Global.card_timer = 0;
         }
         else if(Global.gamesetup_card >= 0)
         {
            Global.card_timer = 0;
            Global.card_show_inuse = true;
         }
         if(Global.gamesetup_card == C.card_17)
         {
            Global.card_timer = 33 * 60 * 4;
         }
         if(Global.gamesetup_card == C.card_18)
         {
            Global.card_timer = 33 * 60 * 3;
         }
         showAD = 0;
         if(Global.playing_act == 0 && Global.playing_mode == C.mode_mission && Global.playing_round == 0)
         {
            G.keyC_counter = 60;
         }
         if(Global.playing_act == 0 && Global.playing_mode == C.mode_battle && Global.playing_round == 2)
         {
            G.keyC_counter = 60;
         }
      }
      
      public static function ClearBmAndText() : void
      {
         // method body index: 418 method index: 418
         bmp = [];
         text = [];
         talktextsize = -1;
      }
      
      private function InitEffectFrame() : void
      {
         // method body index: 420 method index: 420
         var _loc1_:int = 0;
         var _loc3_:Action = null;
         var _loc2_:Spt = Global.sptHash["global"] as Spt;
         if(_loc2_ == null)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < _loc2_.action.length)
         {
            _loc3_ = _loc2_.action[_loc1_] as Action;
            switch(_loc3_.name)
            {
               case "HIT":
                  hitF = _loc3_.frameIndex;
                  break;
               case "GUARD":
                  guardF = _loc3_.frameIndex;
                  break;
               case "DUST":
                  dustF = _loc3_.frameIndex;
                  break;
               case "MAGICS":
                  magicF = _loc3_.frameIndex;
                  break;
               case "GOPOINT":
                  gopointF = _loc3_.frameIndex;
                  break;
               case "ICE_PIECE1":
                  icePieceF = _loc3_.frameIndex;
                  break;
               case "PLUSONE":
                  plusoneF = _loc3_.frameIndex;
                  break;
               case "PLUSFIVE":
                  plusfiveF = _loc3_.frameIndex;
                  break;
               case "PLUSTHREE":
                  plusthreeF = _loc3_.frameIndex;
                  break;
               case "BURNSMOKE":
                  burnSmokeF = _loc3_.frameIndex;
            }
            _loc1_++;
         }
         effectFrameIsInit = true;
      }
      
      private function DrawCombinedOnStageStandedBy(param1:Array) : void
      {
         // method body index: 421 method index: 421
         var _loc2_:Obj = null;
         for each(_loc2_ in param1)
         {
            _loc2_.DrawCombinedOnStage();
            if(_loc2_.standedBy != null)
            {
               this.DrawCombinedOnStageStandedBy(_loc2_.standedBy);
            }
         }
      }
      
      private function DrawStandedBy(param1:Array, param2:BitmapData) : void
      {
         // method body index: 422 method index: 422
         var _loc3_:Obj = null;
         for each(_loc3_ in param1)
         {
            _loc3_.Draw(param2);
            if(_loc3_.standedBy != null)
            {
               this.DrawStandedBy(_loc3_.standedBy,param2);
            }
         }
      }
      
      private function DrawStandedByH(param1:Array, param2:BitmapData) : void
      {
         // method body index: 423 method index: 423
         var _loc3_:Obj = null;
         for each(_loc3_ in param1)
         {
            _loc3_.DrawH(param2);
            if(_loc3_.standedBy != null)
            {
               this.DrawStandedByH(_loc3_.standedBy,param2);
            }
         }
      }
      
      private function SortStandedBy(param1:Array) : void
      {
         // method body index: 424 method index: 424
         var _loc2_:Obj = null;
         if(param1.length > 1)
         {
            Global.SortOnIz(param1,0,param1.length - 1);
         }
         for each(_loc2_ in param1)
         {
            if(_loc2_.standedBy != null)
            {
               this.SortStandedBy(_loc2_.standedBy);
            }
         }
      }
      
      public function RemoveSubStageObj() : void
      {
         // method body index: 425 method index: 425
         this.RemoveSubStageObjFrom(this.objZ);
         this.RemoveSubStageObjFrom(this.obj);
         this.RemoveSubStageObjFrom(this.objZ_backup);
      }
      
      public function RemoveSubStageObjFrom(param1:Array) : void
      {
         // method body index: 426 method index: 426
         this.rssof_i = param1.length - 1;
         while(this.rssof_i >= 0)
         {
            if(!(param1[this.rssof_i] is ObjBg))
            {
               this.rssof_oi = param1[this.rssof_i] as ObjI;
               this.rssof_oh = param1[this.rssof_i] as ObjH;
               if(this.rssof_oi != null && this.rssof_oi.hdr == null)
               {
                  this.rssof_oi.Delete();
               }
               else if(this.rssof_oh != null)
               {
                  if(this.rssof_oh.type == Spt.HORSE && this.rssof_oh.rod == null)
                  {
                     this.rssof_oh.Delete();
                  }
                  else if(this.rssof_oh.type == Spt.HUMAN && this.rssof_oh.team == 0 && this.rssof_oh.con < 0 && this.rssof_oh.ati == C._basic && this.rssof_oh.ai == C._kneel)
                  {
                     this.rssof_oh.Delete();
                  }
               }
            }
            --this.rssof_i;
         }
      }
      
      public function KillSoldiersObj() : void
      {
         // method body index: 427 method index: 427
         this.kso_i = this.objZ.length - 1;
         while(this.kso_i >= 0)
         {
            this.kso_o = this.objZ[this.kso_i] as Obj;
            if(!(this.kso_o is ObjBg) && this.kso_o.con == -1 && this.kso_o.type == Spt.HUMAN && this.kso_o.team == 0 && this.kso_o.ml == null && this.kso_o.storyO != null && this.kso_o.storyO.toHire && this.kso_o.spt.isSoldier)
            {
               this.kso_o.Delete();
               this.kso_o.ReleaseAll();
               this.RemoveObjFromObjAndObjZ(this.kso_o);
            }
            --this.kso_i;
         }
      }
      
      public function Min_2_Lives() : void
      {
         // method body index: 428 method index: 428
         this.kso_i = this.objZ.length - 1;
         while(this.kso_i >= 0)
         {
            this.kso_o = this.objZ[this.kso_i] as Obj;
            if(!(this.kso_o is ObjBg) && this.kso_o.type == Spt.HUMAN && this.kso_o.team == 0 && this.kso_o.cloneParent == null && this.kso_o.storyO != null && this.kso_o.storyO.toHire)
            {
               if(this.kso_o is ObjH && (this.kso_o as ObjH).horseLife < 2)
               {
                  (this.kso_o as ObjH).horseLife = 2;
               }
            }
            --this.kso_i;
         }
      }
      
      public function KillAllComTeammatesObj() : void
      {
         // method body index: 429 method index: 429
         this.kso_i = this.objZ.length - 1;
         while(this.kso_i >= 0)
         {
            this.kso_o = this.objZ[this.kso_i] as Obj;
            if(!(this.kso_o is ObjBg) && this.kso_o.con == -1 && this.kso_o.type == Spt.HUMAN && this.kso_o.team == 0 && this.kso_o.ml == null && (this.kso_o.storyO != null && this.kso_o.storyO.toHire || this.kso_o.cloneParent != null))
            {
               this.kso_o.Delete();
               this.kso_o.ReleaseAll();
               this.RemoveObjFromObjAndObjZ(this.kso_o);
            }
            --this.kso_i;
         }
      }
      
      public function StartAddHalfHp() : void
      {
         // method body index: 430 method index: 430
         this.kso_i = this.objZ.length - 1;
         while(this.kso_i >= 0)
         {
            this.kso_o = this.objZ[this.kso_i] as Obj;
            if(!(this.kso_o is ObjBg) && this.kso_o.type == Spt.HUMAN && this.kso_o.team == 0 && this.kso_o.cloneParent == null)
            {
               if(this.kso_o.hp < this.kso_o.mHp * 0.5)
               {
                  this.kso_o.hp = this.kso_o.mHp * 0.5;
               }
            }
            --this.kso_i;
         }
      }
      
      public function StartFullHp() : void
      {
         // method body index: 431 method index: 431
         this.kso_i = this.objZ.length - 1;
         while(this.kso_i >= 0)
         {
            this.kso_o = this.objZ[this.kso_i] as Obj;
            if(!(this.kso_o is ObjBg) && this.kso_o.type == Spt.HUMAN && this.kso_o.team == 0 && this.kso_o.cloneParent == null)
            {
               this.kso_o.hp = this.kso_o.mHp;
            }
            --this.kso_i;
         }
      }
      
      public function AutoGetPuppetPotion() : void
      {
         // method body index: 432 method index: 432
         this.agpp_i = this.objZ.length - 1;
         while(this.agpp_i >= 0)
         {
            this.agpp_o = this.objZ[this.agpp_i] as Obj;
            if(this.agpp_o is ObjI && (this.agpp_o as ObjI).ite_type == C._itemType_potion)
            {
               if((this.agpp_o as ObjI).sfxGuard == C._potion_puppet)
               {
                  if((this.agpp_o as ObjI).sfxBreak != -1)
                  {
                     this.PlaySfx((this.agpp_o as ObjI).sfxBreak,(this.agpp_o as ObjI).x,(this.agpp_o as ObjI).y,(this.agpp_o as ObjI).z,true);
                  }
                  this.GetPotionPuppet(this.agpp_o as ObjI,0);
                  (this.agpp_o as ObjI).dura = 0;
               }
               else if((this.agpp_o as ObjI).sfxGuard == C._potion_puppet_hp)
               {
                  if((this.agpp_o as ObjI).sfxBreak != -1)
                  {
                     this.PlaySfx((this.agpp_o as ObjI).sfxBreak,(this.agpp_o as ObjI).x,(this.agpp_o as ObjI).y,(this.agpp_o as ObjI).z,true);
                  }
                  this.GetPotionPuppetHp(this.agpp_o as ObjI,0);
                  (this.agpp_o as ObjI).dura = 0;
               }
            }
            --this.agpp_i;
         }
      }
      
      public function BackupObj() : void
      {
         // method body index: 433 method index: 433
         if(this.obj_are_backuped)
         {
            trace("error! obj are already backuped!!");
         }
         this.obj_are_backuped = true;
         this.buo_i = this.objZ.length - 1;
         while(this.buo_i >= 0)
         {
            if(!(this.objZ[this.buo_i] is ObjBg))
            {
               (this.objZ[this.buo_i] as Obj).inObjZ = false;
               this.objZ_backup.push(this.objZ[this.buo_i]);
               this.objZ.splice(this.buo_i,1);
            }
            --this.buo_i;
         }
         this.buo_i = this.obj.length - 1;
         while(this.buo_i >= 0)
         {
            (this.obj[this.buo_i] as Obj).inObj = false;
            this.obj_backup.push(this.obj[this.buo_i]);
            this.obj.splice(this.buo_i,1);
            --this.buo_i;
         }
      }
      
      public function RestoreBackupObj() : void
      {
         // method body index: 434 method index: 434
         G.keyC_hide = true;
         G.keyC_counter = 0;
         if(!this.obj_are_backuped)
         {
            trace("error! trying to restore obj while no objs already backuped!!");
         }
         this.rbo_i = this.objZ.length - 1;
         while(this.rbo_i >= 0)
         {
            this.rbo_o = this.objZ[this.rbo_i] as Obj;
            if(!(this.rbo_o is ObjBg) && (this.rbo_o.con == -2 || this.rbo_o.con == -3))
            {
               this.rbo_o.Delete();
               this.rbo_o.ReleaseAll();
               this.RemoveObjFromObjAndObjZ(this.rbo_o);
            }
            --this.rbo_i;
         }
         this.rbo_i = this.obj.length - 1;
         while(this.rbo_i >= 0)
         {
            this.rbo_o = this.obj[this.rbo_i] as Obj;
            if(!(this.rbo_o is ObjBg) && (this.rbo_o.con == -2 || this.rbo_o.con == -3))
            {
               this.rbo_o.Delete();
               this.rbo_o.ReleaseAll();
               this.RemoveObjFromObjAndObjZ(this.rbo_o);
            }
            --this.rbo_i;
         }
         this.rbo_i = this.objZ_backup.length - 1;
         while(this.rbo_i >= 0)
         {
            if(!(this.objZ_backup[this.rbo_i] is ObjBg))
            {
               (this.objZ_backup[this.rbo_i] as Obj).inObjZ = true;
               this.objZ.push(this.objZ_backup[this.rbo_i]);
               this.objZ_backup.splice(this.rbo_i,1);
            }
            --this.rbo_i;
         }
         this.rbo_i = this.obj_backup.length - 1;
         while(this.rbo_i >= 0)
         {
            if((this.obj_backup[this.rbo_i] as Obj).type == Spt.HORSE && this.obj_backup[this.rbo_i] is ObjH)
            {
               (this.obj_backup[this.rbo_i] as ObjH).invC = 0;
               (this.obj_backup[this.rbo_i] as ObjH).hp = (this.obj_backup[this.rbo_i] as ObjH).mHp;
               if((this.obj_backup[this.rbo_i] as ObjH).horseLife < 1)
               {
                  (this.obj_backup[this.rbo_i] as ObjH).horseLife = 1;
               }
            }
            (this.obj_backup[this.rbo_i] as Obj).inObj = true;
            this.obj.push(this.obj_backup[this.rbo_i]);
            this.obj_backup.splice(this.rbo_i,1);
            --this.rbo_i;
         }
         this.rbo_i = this.objZ.length - 1;
         while(this.rbo_i >= 0)
         {
            if(this.objZ[this.rbo_i] is ObjH && (this.objZ[this.rbo_i] as ObjH).team == 0 && (this.objZ[this.rbo_i] as ObjH).con < 0 && (this.objZ[this.rbo_i] as ObjH).spt.type == Spt.HUMAN)
            {
               G.keyC_hide = false;
               break;
            }
            --this.rbo_i;
         }
         this.obj_are_backuped = false;
      }
      
      public function SetRight(param1:int) : void
      {
         // method body index: 435 method index: 435
         this.right = this.rightTarget = this.rightTarget2 = this.rightFrom = param1;
      }
      
      public function SetLeft(param1:int) : void
      {
         // method body index: 436 method index: 436
         this.left = this.leftTarget = this.leftTarget2 = this.leftFrom = param1;
      }
      
      public function SetBg(param1:Bg) : void
      {
         // method body index: 437 method index: 437
         var _loc2_:* = 0;
         var _loc3_:Bg_region = null;
         this.bg = param1;
         _loc2_ = int(this.objZ.length - 1);
         while(_loc2_ >= 0)
         {
            if(this.objZ[_loc2_] is ObjBg || (this.objZ[_loc2_] as Obj).ite_type >= C._itemType_flag)
            {
               (this.objZ[_loc2_] as ObjBg).inObjZ = false;
               this.objZ.splice(_loc2_,1);
            }
            _loc2_--;
         }
         this.objBgGened = false;
         this.left = this.leftTarget = this.leftTarget2 = this.leftFrom = 0;
         this.right = this.rightTarget = this.rightTarget2 = this.rightFrom = this.bg.w * 2;
         this.topy2 = this.bg.topY2;
         this.boty2 = this.bg.botY2;
         this.boty_topy_2 = this.boty2 - this.topy2;
         this.bgh2 = this.bg.h * 2;
         _loc2_ = 0;
         while(_loc2_ < this.bg.region.length)
         {
            (this.bg.region[_loc2_] as Bg_region).x2 = (this.bg.region[_loc2_] as Bg_region).x + (this.bg.region[_loc2_] as Bg_region).w;
            (this.bg.region[_loc2_] as Bg_region).z2 = (this.bg.region[_loc2_] as Bg_region).z + (this.bg.region[_loc2_] as Bg_region).h;
            (this.bg.region[_loc2_] as Bg_region).mx = (this.bg.region[_loc2_] as Bg_region).x + (this.bg.region[_loc2_] as Bg_region).w / 2;
            (this.bg.region[_loc2_] as Bg_region).mz = (this.bg.region[_loc2_] as Bg_region).z + (this.bg.region[_loc2_] as Bg_region).h / 2;
            _loc2_++;
         }
         region = this.bg.region;
         Obj.region = this.bg.region;
         if(this.bg.region == null || this.bg.region.length == 0)
         {
            _loc3_ = new Bg_region();
            _loc3_.x = -9999;
            _loc3_.z = -9999;
            _loc3_.w = 999999;
            _loc3_.h = 999999;
            _loc3_.x2 = 999999;
            _loc3_.z2 = 999999;
            _loc3_.mx = 100;
            _loc3_.mz = 100;
            _loc3_.near = [true,false,false,false,false,false,false,false,false,false,false,false];
            _loc3_.to1 = [-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
            _loc3_.to2 = [-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
            region = [_loc3_];
            Obj.region = region;
         }
         keypoint = this.bg.keypoint;
         team_ai = this.bg.team_ai;
         Obj.keypoint = this.bg.keypoint;
         Obj.team_ai = this.bg.team_ai;
         this.bg.GenRealObjBg(this);
         this.mapsyr = this.bg.h / 2296;
      }
      
      public function GetRegionFromPoint(param1:int, param2:int) : int
      {
         // method body index: 438 method index: 438
         di = 0;
         while(di < region.length)
         {
            this.tempreg = region[di] as Bg_region;
            if(param1 >= this.tempreg.x && param1 <= this.tempreg.x2 && param2 >= this.tempreg.z && param2 <= this.tempreg.z2)
            {
               return di;
            }
            ++di;
         }
         return 0;
      }
      
      public function DrawOnStage() : void
      {
         // method body index: 439 method index: 439
         drawdig2 = (drawdig2 + 1) % 2;
         drawdig4 = (drawdig4 + 1) % 4;
         this.stunDx = -this.stunDx;
         if(this.bg != null)
         {
            this.bg.DrawOnStage(this.sw,this.sh,this.sclX / 2,this.sclY / 2,this.scale * 2,true,this.sh / 540);
            G.recording_bg_i = G.bm_i;
         }
         if(G.run_on_Mac)
         {
            if(!G.recording)
            {
               di = this.objZ.length - 1;
               while(di >= 0)
               {
                  this.draw_o = this.objZ[di] as Obj;
                  if(this.draw_o.standOn == null)
                  {
                     if(this.draw_o is ObjH)
                     {
                        (this.draw_o as ObjH).DrawOnStage();
                     }
                     else
                     {
                        this.draw_o.DrawCombinedOnStage();
                     }
                     if(this.draw_o.standedBy != null)
                     {
                        this.DrawCombinedOnStageStandedBy(this.draw_o.standedBy);
                     }
                  }
                  --di;
               }
               di = this.objT.length - 1;
               while(di >= 0)
               {
                  this.draw_o = this.objT[di] as Obj;
                  if(this.draw_o.standOn == null)
                  {
                     this.draw_o.DrawCombinedOnStage();
                  }
                  --di;
               }
            }
            else
            {
               di = this.objZ.length - 1;
               while(di >= 0)
               {
                  this.draw_o = this.objZ[di] as Obj;
                  if(this.draw_o.standOn == null)
                  {
                     this.draw_o.DrawCombinedOnStage();
                     if(this.draw_o.standedBy != null)
                     {
                        this.DrawCombinedOnStageStandedBy(this.draw_o.standedBy);
                     }
                  }
                  --di;
               }
               di = this.objT.length - 1;
               while(di >= 0)
               {
                  this.draw_o = this.objT[di] as Obj;
                  if(this.draw_o.standOn == null)
                  {
                     this.draw_o.DrawCombinedOnStage();
                  }
                  --di;
               }
            }
         }
         else if(G.draw_ren && G.fs2 > 0)
         {
            di = this.objZ.length - 1;
            while(di >= 0)
            {
               this.draw_o = this.objZ[di] as Obj;
               if(this.draw_o.standOn == null)
               {
                  if(this.draw_o.ren && (G.fs > 0 || this.draw_o.iz % 6 < 3))
                  {
                     (this.draw_o as ObjH).DrawOnStage();
                  }
                  else
                  {
                     this.draw_o.DrawCombinedOnStage();
                  }
                  if(this.draw_o.standedBy != null)
                  {
                     this.DrawCombinedOnStageStandedBy(this.draw_o.standedBy);
                  }
               }
               --di;
            }
            di = this.objT.length - 1;
            while(di >= 0)
            {
               this.draw_o = this.objT[di] as Obj;
               if(this.draw_o.standOn == null)
               {
                  if(this.draw_o.ren && (G.fs > 0 || this.draw_o.iz % 6 < 3))
                  {
                     (this.draw_o as ObjH).DrawOnStage();
                  }
                  else
                  {
                     this.draw_o.DrawCombinedOnStage();
                  }
               }
               --di;
            }
         }
         else
         {
            di = this.objZ.length - 1;
            while(di >= 0)
            {
               this.draw_o = this.objZ[di] as Obj;
               if(this.draw_o.standOn == null)
               {
                  this.draw_o.DrawCombinedOnStage();
                  if(this.draw_o.standedBy != null)
                  {
                     this.DrawCombinedOnStageStandedBy(this.draw_o.standedBy);
                  }
               }
               --di;
            }
            di = this.objT.length - 1;
            while(di >= 0)
            {
               this.draw_o = this.objT[di] as Obj;
               if(this.draw_o.standOn == null)
               {
                  this.draw_o.DrawCombinedOnStage();
               }
               --di;
            }
         }
         if(this.goGoGo > 0 && Math.floor(this.goGoGo / 20) % 2 == 0)
         {
            if(G.obm_i < G.obm_len)
            {
               tempbm = G.obm[G.obm_i] as Bitmap;
               tempbm.visible = true;
               tempbm.rotation = 0;
               tempbm.alpha = 1;
               if(this.goGoGoRight)
               {
                  tempbm.bitmapData = World.goGoGo_RightBm;
               }
               else
               {
                  tempbm.bitmapData = World.goGoGo_LeftBm;
               }
               tempbm.scaleX = (stageW / 960 + stageH / 540) / 2;
               tempbm.scaleY = (stageW / 960 + stageH / 540) / 2;
               if(this.goGoGoRight)
               {
                  tempbm.x = stageW * 940 / 960 - tempbm.width;
               }
               else
               {
                  tempbm.x = stageW * 20 / 960;
               }
               tempbm.y = gamepad_y == -1 ? stageH / 2 - tempbm.height / 2 : gamepad_y * 0.66 - tempbm.height / 2;
               tempbm.alpha = 1;
               tempbm = null;
               ++G.obm_i;
            }
         }
         if(this.actionPerforming)
         {
            if(talkBm == null || talkBm.height != 270 || Global.loadingLang_justdone)
            {
               Global.loadingLang_justdone = false;
               talkBm = new BitmapData(960,270,true,0);
               talkString = "";
            }
            if(dummyWorld == null)
            {
               dummyWorld = new World(stageW,stageH);
               dummyWorld.scale = 1;
               dummyWorld.sclX = 0;
               dummyWorld.sclY = 0;
               dummyWorld.sclX2 = 9999;
               dummyWorld.sclY2 = 9999;
            }
            if(this.dramaAction != null)
            {
               if(this.dramaAction.t != null)
               {
                  tempTalk = this.dramaAction.t;
                  tempSpt = Global.sptHash[tempTalk.s] as Spt;
                  if(G.bm_i < G.bm_len)
                  {
                     tempbm = G.bm[G.bm_i] as Bitmap;
                     tempbm.visible = true;
                     tempbm.bitmapData = bmp[2] as BitmapData;
                     tempbm.rotation = 0;
                     tempbm.blendMode = BlendMode.NORMAL;
                     tempbm.x = 0;
                     tempbm.y = stageH * 0.78;
                     tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                     tempbm.scaleY = stageH * 0.23 / tempbm.bitmapData.height;
                     tempbm = null;
                     ++G.bm_i;
                  }
                  if(tempSpt != null)
                  {
                     dummyWorld.scale = 1 * (stageW / 960 + stageH / 540) / 2;
                     dummyWorld.sclX = 0;
                     dummyWorld.sclY = 0;
                     dummyWorld.sclX2 = 99999;
                     dummyWorld.sclY2 = 99999;
                     dummyObj = new ObjH("dummy",dummyWorld,tempSpt,"",tempTalk.team);
                     dummyObj.x = dummyObj.ix = stageW * 0.09375 / dummyWorld.scale;
                     dummyObj.facing = 0;
                     dummyObj.isSoldier = true;
                     dummyObj.LabelBig = -1;
                     dummyObj.y = dummyObj.iy = 0;
                     dummyObj.z = stageH * 1.07 / dummyWorld.scale;
                     dummyObj.con = -2;
                     dummyObj.SetA(C._nor,C._basic,C._stand);
                     dummyObj.SetApp(tempTalk.a);
                     if(dummyObj != null)
                     {
                        dummyObj.DrawCombinedOnStage();
                     }
                  }
                  if(tempTalk.n != null)
                  {
                     tempName = tempTalk.n;
                  }
                  talkLang = Global.lang;
                  talkSpt = tempSpt;
                  talkString = tempTalk.txt[Global.lang];
                  talkApp = tempTalk.a;
                  talkTeam = tempTalk.team;
                  talkHalfRes = Global.halfres;
                  if(talktextsize == -1)
                  {
                     temptext = G.GenTextA(stageW * 0.74 * (stageH / stageW / 0.56 + 1) / 2,stageH * 0.1,"It\'s been over a month now...  Guarding the gate these days gets","Arial",16777215,null,true);
                     talktextsize = temptext.getTextFormat().size as int;
                     temptext = null;
                  }
                  if(bmp[3] == null || talktext != talkString)
                  {
                     this.ff = false;
                     temptext = new TextField();
                     temptext.multiline = true;
                     temptext.wordWrap = true;
                     temptext.autoSize = TextFieldAutoSize.LEFT;
                     temptext.mouseEnabled = false;
                     temptf = new TextFormat("Arial",talktextsize as Object,tempSpt == null ? 16777028 : 16777215);
                     temptext.defaultTextFormat = temptf;
                     temptext.setTextFormat(temptf);
                     temptext.width = tempSpt != null ? stageW * 0.65 : stageW * 0.72;
                     temptext.text = talkString;
                     talktext = talkString;
                     if(tempSpt == null && (temptext.numLines == 1 || temptext.width < stageW * 0.37))
                     {
                        temptf.align = TextFormatAlign.CENTER;
                        temptext.defaultTextFormat = temptf;
                        temptext.setTextFormat(temptf);
                     }
                     this.tempi = temptf.size as int;
                     while(temptext.height > stageH * 0.21)
                     {
                        this.tempi -= 2;
                        temptf.size = this.tempi;
                        temptext.defaultTextFormat = temptf;
                        temptext.setTextFormat(temptf);
                     }
                     bmp[3] = new BitmapData(temptext.width + stageH / 300 * 3,temptext.height + stageH / 300 * 3,true,0);
                     outline = new GlowFilter(0,0.75,stageH / 300,stageH / 300,6);
                     outline.quality = BitmapFilterQuality.MEDIUM;
                     temptext.filters = [outline];
                     tempbmp = bmp[3] as BitmapData;
                     matrix.identity();
                     matrix.translate(stageH / 300 * 1.5,stageH / 300 * 1.5);
                     tempbmp.draw(temptext,matrix,null,null,null,true);
                     if(tempSpt != null)
                     {
                        temptext = new TextField();
                        temptext.mouseEnabled = false;
                        temptf = new TextFormat("Arial",talktextsize as Object,16777215);
                        temptext.defaultTextFormat = temptf;
                        temptext.autoSize = TextFieldAutoSize.LEFT;
                        temptext.mouseEnabled = false;
                        temptf.align = TextFormatAlign.CENTER;
                        temptext.setTextFormat(temptf);
                        temptext.text = Global.GetWord(tempTalk.n);
                        this.tempi = temptf.size as int;
                        while(temptext.width > stageW * 0.15)
                        {
                           this.tempi -= 2;
                           temptf.size = this.tempi;
                           temptext.defaultTextFormat = temptf;
                           temptext.setTextFormat(temptf);
                        }
                        bmp[13] = new BitmapData(temptext.width + stageH / 300 * 3,temptext.height + stageH / 300 * 3,true,0);
                        outline = new GlowFilter(0,0.75,stageH / 300,stageH / 300,6);
                        outline.quality = BitmapFilterQuality.MEDIUM;
                        temptext.filters = [outline];
                        tempbmp = bmp[13] as BitmapData;
                        matrix.identity();
                        matrix.translate(stageH / 300 * 1.5,stageH / 300 * 1.5);
                        tempbmp.draw(temptext,matrix,null,null,null,true);
                     }
                     tempbmp = null;
                     temptext = null;
                     outline = null;
                  }
                  if(G.obm_i < G.obm_len)
                  {
                     tempbm = G.obm[G.obm_i] as Bitmap;
                     tempbm.visible = true;
                     tempbm.bitmapData = bmp[3] as BitmapData;
                     tempbm.rotation = 0;
                     tempbm.scaleX = 1;
                     tempbm.scaleY = 1;
                     tempbm.x = (tempSpt == null ? stageW * 0.5 : stageW * 0.535) - tempbm.width / 2;
                     tempbm.y = stageH * 0.89 - tempbm.height / 2;
                     tempbm.alpha = 1;
                     tempbm = null;
                     ++G.obm_i;
                  }
                  if(tempSpt != null)
                  {
                     if(G.obm_i < G.obm_len)
                     {
                        tempbm = G.obm[G.obm_i] as Bitmap;
                        tempbm.visible = true;
                        tempbm.bitmapData = bmp[13] as BitmapData;
                        tempbm.rotation = 0;
                        tempbm.scaleX = 1;
                        tempbm.scaleY = 1;
                        tempbm.x = stageW * 0.09 - tempbm.width / 2;
                        tempbm.y = stageH * 535 / 540 - tempbm.height;
                        tempbm.alpha = 1;
                        tempbm = null;
                        ++G.obm_i;
                     }
                  }
               }
            }
         }
         if(this.dark)
         {
            tempbm = G.obm[G.obm_i] as Bitmap;
            tempbm.visible = true;
            tempbm.bitmapData = bmp[0] as BitmapData;
            tempbm.rotation = 0;
            tempbm.x = 0;
            tempbm.y = 0;
            tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
            tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
            tempbm.alpha = 1;
            tempbm = null;
            ++G.obm_i;
         }
         if(this.yellowEffect)
         {
            tempbm = G.obm[G.obm_i] as Bitmap;
            tempbm.visible = true;
            tempbm.bitmapData = bmp[5] as BitmapData;
            tempbm.rotation = 0;
            tempbm.x = 0;
            tempbm.y = 0;
            tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
            tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
            tempbm.alpha = 1;
            tempbm = null;
            ++G.obm_i;
         }
         if(this.storyEffect > 0)
         {
            if(this.storyEffect >= 1000 && this.storyEffect < 2000)
            {
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = (1000 + effectdur - this.storyEffect) / effectdur;
                  tempbm = null;
                  ++G.obm_i;
               }
               if(this.storyEffect == 1001)
               {
                  this.dark = true;
               }
            }
            if(this.storyEffect >= 0 && this.storyEffect < 1000)
            {
               this.dark = false;
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = this.storyEffect / effectdur;
                  tempbm = null;
                  ++G.obm_i;
               }
            }
            if(this.storyEffect >= 3000 && this.storyEffect < 3100)
            {
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = (3000 + effectdur - this.storyEffect) / effectdur;
                  tempbm = null;
                  ++G.obm_i;
               }
               if(this.storyEffect == 3001)
               {
                  this.dark = true;
                  this.yellowEffect = false;
               }
            }
            if(this.storyEffect >= 2000 && this.storyEffect < 2100)
            {
               this.dark = false;
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = (this.storyEffect - 2000) / effectdur;
                  tempbm = null;
                  ++G.obm_i;
               }
            }
            if(this.storyEffect >= 3100 && this.storyEffect < 3200)
            {
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = (3100 + effectdurfast - this.storyEffect) / effectdurfast;
                  tempbm = null;
                  ++G.obm_i;
               }
               if(this.storyEffect == 3101)
               {
                  this.dark = true;
               }
            }
            if(this.storyEffect >= 2100 && this.storyEffect < 2200)
            {
               this.dark = false;
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = (this.storyEffect - 2100) / effectdurfast;
                  tempbm = null;
                  ++G.obm_i;
               }
            }
            if(this.storyEffect >= 4000 && this.storyEffect < 5000)
            {
               if(G.obm_i < G.obm_len && this.storyEffect > 4010)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 0.3 / tempbm.bitmapData.height;
                  if(this.storyEffect > 4025)
                  {
                     tempbm.alpha = 1;
                  }
                  else
                  {
                     tempbm.alpha = (this.storyEffect - 4010) / 15;
                  }
                  tempbm = null;
                  ++G.obm_i;
               }
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[1] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.alpha = 1;
                  tempbm.x = 0;
                  tempbm.y = stageH * 0.3;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 0.4 / tempbm.bitmapData.height;
                  if(this.storyEffect > 4015)
                  {
                     tempbm.alpha = 1;
                  }
                  else
                  {
                     tempbm.alpha = (this.storyEffect - 4000) / 15;
                  }
                  tempbm = null;
                  ++G.obm_i;
               }
               if(G.obm_i < G.obm_len && this.storyEffect > 4010)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.alpha = 1;
                  tempbm.x = 0;
                  tempbm.y = stageH * 0.7;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 0.3 / tempbm.bitmapData.height;
                  if(this.storyEffect > 4025)
                  {
                     tempbm.alpha = 1;
                  }
                  else
                  {
                     tempbm.alpha = (this.storyEffect - 4010) / 15;
                  }
                  tempbm = null;
                  ++G.obm_i;
               }
               if(bmp[4] == null)
               {
                  temptext = G.GenTextA(stageW * 0.8,stageH * 0.11,Global.storyChosen.storyname[Global.lang],"Arial",0,null,true);
                  bmp[4] = new BitmapData(temptext.width,temptext.height,true,0);
                  tempbmp = bmp[4] as BitmapData;
                  tempbmp.draw(temptext,null,null,null,null,true);
                  tempbmp = null;
                  temptext = null;
               }
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[4] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.alpha = 1;
                  tempbm.scaleX = 1;
                  tempbm.scaleY = 1;
                  tempbm.x = stageW / 2 - tempbm.width / 2;
                  tempbm.y = stageH / 2 - tempbm.height / 2;
                  if(this.storyEffect > 4015)
                  {
                     tempbm.alpha = 1;
                  }
                  else
                  {
                     tempbm.alpha = (this.storyEffect - 4000) / 15;
                  }
                  tempbm = null;
                  ++G.obm_i;
               }
            }
            if(this.storyEffect >= 5000 && this.storyEffect < 6000)
            {
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.rotation = 0;
                  tempbm.alpha = 1;
                  if(this.storyEffect < 5025)
                  {
                     tempbm.bitmapData = World.clear1Bm;
                  }
                  else if(this.storyEffect < 5050)
                  {
                     tempbm.bitmapData = World.clear2Bm;
                  }
                  else if(this.storyEffect < 5075)
                  {
                     tempbm.bitmapData = World.clear3Bm;
                  }
                  else if(this.storyEffect < 5100)
                  {
                     tempbm.bitmapData = World.clear4Bm;
                  }
                  else
                  {
                     tempbm.bitmapData = World.clear5Bm;
                  }
                  tempbm.scaleX = (stageW / 960 + stageH / 540) / 2;
                  tempbm.scaleY = (stageW / 960 + stageH / 540) / 2;
                  tempbm.x = stageW / 2 - tempbm.width / 2;
                  tempbm.y = stageH * 5 / 540;
                  tempbm.alpha = 1;
                  tempbm = null;
                  ++G.obm_i;
               }
            }
            if(this.storyEffect >= 6000 && this.storyEffect < 7000)
            {
               if(bmp[6] == null)
               {
                  bmp[6] = new BitmapData(stageW * 0.1,stageH * 0.1,false,16711680);
               }
               if(G.obm_i < G.obm_len && this.storyEffect < 6010)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[0] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = 1;
                  tempbm = null;
                  ++G.obm_i;
               }
               if(G.obm_i < G.obm_len)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[6] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = this.storyEffect > 6020 ? (6025 - this.storyEffect) / 5 : (this.storyEffect < 6005 ? (this.storyEffect - 6000) / 5 : 1);
                  tempbm = null;
                  ++G.obm_i;
               }
               if(G.obm_i < G.obm_len && this.storyEffect < 6020 && this.storyEffect > 6005)
               {
                  tempbm = G.obm[G.obm_i] as Bitmap;
                  tempbm.visible = true;
                  tempbm.bitmapData = bmp[1] as BitmapData;
                  tempbm.rotation = 0;
                  tempbm.x = 0;
                  tempbm.y = 0;
                  tempbm.scaleX = stageW * 1.01 / tempbm.bitmapData.width;
                  tempbm.scaleY = stageH * 1.01 / tempbm.bitmapData.height;
                  tempbm.alpha = this.storyEffect > 6015 ? (6020 - this.storyEffect) / 5 : (this.storyEffect < 6010 ? (this.storyEffect - 6005) / 5 : 1);
                  tempbm = null;
                  ++G.obm_i;
               }
               if(this.storyEffect == 6001)
               {
                  this.dark = true;
               }
            }
            if(this.storyEffect >= 7000 && this.storyEffect < 8000)
            {
               if(this.storyEffect % 40 >= 0)
               {
                  if(bmp[7] == null)
                  {
                     if(blinkhtml)
                     {
                        temptext = G.GenTextA(stageW * 0.8,this.storyEffect > 7250 ? int(stageH * 0.2) : int(stageH * 0.1),"<font color=\'#FFFFFF\'>" + blinktext + "</font>","Arial",blinkcolor,null,true,true);
                     }
                     else
                     {
                        temptext = G.GenTextA(stageW * 0.8,this.storyEffect > 7250 ? int(stageH * 0.2) : int(stageH * 0.1),blinktext,"Arial",blinkcolor,null,true);
                     }
                     bmp[7] = new BitmapData(temptext.width + stageH / 200 * 3,temptext.height + stageH / 200 * 3,true,0);
                     outline = new GlowFilter(0,0.75,stageH / 200,stageH / 200,6);
                     outline.quality = BitmapFilterQuality.MEDIUM;
                     temptext.filters = [outline];
                     tempbmp = bmp[7] as BitmapData;
                     matrix.identity();
                     matrix.translate(stageH / 200 * 1.5,stageH / 200 * 1.5);
                     tempbmp.draw(temptext,matrix,null,null,null,true);
                     tempbmp = null;
                     temptext = null;
                     outline = null;
                  }
                  if(G.obm_i < G.obm_len)
                  {
                     tempbm = G.obm[G.obm_i] as Bitmap;
                     tempbm.visible = true;
                     tempbm.bitmapData = bmp[7] as BitmapData;
                     tempbm.rotation = 0;
                     tempbm.alpha = 1;
                     tempbm.scaleX = 1;
                     tempbm.scaleY = 1;
                     tempbm.x = stageW / 2 - tempbm.width / 2;
                     if(Global.storyMode)
                     {
                        tempbm.y = stageH * 5 / 540;
                     }
                     else
                     {
                        tempbm.y = stageH * 0.35;
                     }
                     if(this.storyEffect > 4015)
                     {
                        tempbm.alpha = 1;
                     }
                     else
                     {
                        tempbm.alpha = (this.storyEffect - 4000) / 15;
                     }
                     tempbm = null;
                     ++G.obm_i;
                  }
               }
            }
         }
      }
      
      private function StandedAxy(param1:Obj, param2:Array) : void
      {
         // method body index: 440 method index: 440
         for each(this.standedO in param2)
         {
            if(this.standedO.hdr == null && this.standedO.rid == null)
            {
               this.standedO.x += param1.ax;
               this.standedO.z += param1.az;
            }
            if(this.standedO.standedBy != null)
            {
               this.StandedAxy(param1,this.standedO.standedBy);
            }
         }
      }
      
      public function Run() : void
      {
         // method body index: 441 method index: 441
         var _loc1_:int = 0;
         if(Global.storyMode)
         {
            this.drama_hit_a = false;
            if(this.playingDrama || this.storyEffect >= 4000 && this.storyEffect < 5000)
            {
               di = this.objZ_backup.length - 1;
               while(di >= 0)
               {
                  this.soH = this.objZ_backup[di] as ObjH;
                  if(this.soH != null && this.soH.con >= 0)
                  {
                     if(this.soH.keyP_changed)
                     {
                        this.soH.SetKeyP();
                        this.soH.keyP_changed = false;
                     }
                     if(this.soH.keyS_changed)
                     {
                        this.soH.SetKeyS();
                        this.soH.keyS_changed = false;
                     }
                     else
                     {
                        this.soH.CheckKeySTimeout();
                     }
                     if(this.soH.keyS1 == "a")
                     {
                        this.drama_hit_a = true;
                     }
                     if(this.soH.keyS1 == "g")
                     {
                        if(this.storyEffect >= 0 && this.storyEffect < 5000)
                        {
                           this.drama_hit_g = true;
                           this.soH.keyS1 = "";
                        }
                     }
                     else
                     {
                        this.soH.keyS1 = "";
                     }
                     this.soH.keyS2 = "";
                     this.soH.keyS3 = "";
                     this.soH.keyS4 = "";
                     this.soH.keyS5 = "";
                     this.soH.keyP = 0;
                     this.soH.pU = this.soH.pD = this.soH.pL = this.soH.pR = false;
                  }
                  --di;
               }
            }
         }
         dig24 = (dig24 + 1) % 24;
         dig12 = dig24 % 12;
         dig6 = dig12 % 6;
         dig = 1 - dig;
         ObjH.hp_recover = (ObjH.hp_recover + 1) % 36;
         ObjH.mp_recover = (ObjH.mp_recover + 1) % 3;
         if(Global.time_limit > 1 && this.winTeam < 0)
         {
            --Global.time_limit;
            Global.time1 = Math.floor(Global.time_limit / 1980);
            Global.time2 = Math.floor((Global.time_limit - Global.time1 * 1980) / 33);
            if(Global.time_limit == 1)
            {
               this.r0 = this.objZ.length - 1;
               while(this.r0 >= 0)
               {
                  this.ro = this.objZ[this.r0] as Obj;
                  if(this.ro.team == 0 && this.ro.hp > 0 && this.ro.type == Spt.HUMAN)
                  {
                     this.ro.hp = 0;
                     if(this.ro.ati != C._hurt || this.ro.ai != C._lie)
                     {
                        this.ro.SetA(C._nor,C._hurt,C._fall1);
                        if(this.ro.vy > -30)
                        {
                           this.ro.vy = -30;
                        }
                     }
                  }
                  --this.r0;
               }
            }
         }
         if(!this.playingDrama)
         {
            if(Global.time_count > 1)
            {
               if(this.winTeam < 0 || Global.time_count > 2)
               {
                  --Global.time_count;
               }
               Global.time1 = Math.floor((Global.time_count + 31) / 1980);
               Global.time2 = Math.floor((Global.time_count + 31 - Global.time1 * 1980) / 33);
            }
            if(Global.card_timer > 0)
            {
               --Global.card_timer;
               Global.cardtime1 = Math.floor((Global.card_timer + 32) / 1980);
               Global.cardtime2 = Math.floor((Global.card_timer + 32 - Global.cardtime1 * 1980) / 33);
            }
         }
         this.lotx = -999;
         ObjH.wobj = this.obj;
         ObjH.wobjZ = this.objZ;
         this.r0 = this.objZ.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.objZ[this.r0] as Obj;
            this.ro.Run();
            if(Global.battleMode && this.ro.mapC == this.drawMapC)
            {
               if(this.ro.type == Spt.HUMAN)
               {
                  if(!this.ro.die)
                  {
                     if(this.ro.con >= 0 || !this.ro.isSoldier)
                     {
                        this.mapRect3.x = (this.ro.x - this.left) / (this.right - this.left) * MapGadget.this_width - 6;
                        this.mapRect3.y = this.ro.z / this.boty2 * MapGadget.this_height_75 - 6 + MapGadget.this_height_25;
                        this.mapBm.fillRect(this.mapRect3,teamColor[this.ro.bt_team + 1] as uint);
                        this.mapRect2.x = this.mapRect3.x + 2;
                        this.mapRect2.y = this.mapRect3.y + 2;
                        if(this.ro.cid == Global.cid && this.ro.con >= 0)
                        {
                           this.mapBm.fillRect(this.mapRect2,4294967295);
                        }
                        else
                        {
                           this.mapRect.x = this.mapRect2.x + 2;
                           this.mapRect.y = this.mapRect2.y + 2;
                           this.mapBm.fillRect(this.mapRect,4294967295);
                        }
                     }
                     else
                     {
                        this.mapRect.x = (this.ro.x - this.left) / (this.right - this.left) * MapGadget.this_width - 2;
                        this.mapRect.y = this.ro.z / this.boty2 * MapGadget.this_height_75 - 2 + MapGadget.this_height_25;
                        this.mapBm.fillRect(this.mapRect,teamColor[this.ro.bt_team + 1] as uint);
                        if(this.ro.rid != null)
                        {
                           this.mapRect.y += 4;
                           this.mapBm.fillRect(this.mapRect,4283902208);
                        }
                     }
                  }
               }
               else if(this.ro.type == Spt.HORSE)
               {
                  if(!this.ro.die && this.ro.rod == null)
                  {
                     this.mapRect.x = (this.ro.x - this.left) / (this.right - this.left) * MapGadget.this_width - 2;
                     this.mapRect.y = this.ro.z / this.boty2 * MapGadget.this_height_75 - 2 + MapGadget.this_height_25;
                     this.mapBm.fillRect(this.mapRect,4283902208);
                  }
               }
               else if(this.ro.ite_type == C._itemType_column || this.ro.ite_type == C._itemType_heavy)
               {
                  if(this.ro.hdr == null)
                  {
                     this.mapRect.x = (this.ro.x - this.left) / (this.right - this.left) * MapGadget.this_width - 2;
                     this.mapRect.y = this.ro.z / this.boty2 * MapGadget.this_height_75 - 2 + MapGadget.this_height_25;
                     this.mapBm.fillRect(this.mapRect,4284835173);
                  }
               }
               else if(!(this.ro.ite_type == C._itemType_gate || this.ro.ite_type == C._itemType_fence))
               {
                  if(this.ro.ite_type >= C._itemType_mine)
                  {
                     this.mapRect2f.x = (this.ro.x - this.left) / (this.right - this.left) * MapGadget.this_width - 4;
                     this.mapRect2f.y = this.ro.z / this.boty2 * MapGadget.this_height_75 - 9 - (this.ro.ite_type == C._itemType_castle ? 2 : 8) * this.mapsyr + MapGadget.this_height_25;
                     if(this.ro.bt_team > -1)
                     {
                        this.mapBm.fillRect(this.mapRect2f,teamColor[this.ro.bt_team + 1] as uint);
                     }
                  }
                  else if(this.ro.ite_type == C._itemType_castle)
                  {
                     this.mapRect2f.x = (this.ro.x - this.left) / (this.right - this.left) * MapGadget.this_width - 6;
                     this.mapRect2f.y = this.ro.z / this.boty2 * MapGadget.this_height_75 - (this.ro.ite_type == C._itemType_castle ? 2 : 8) * this.mapsyr + MapGadget.this_height_25 - 6;
                     if(this.ro.bt_team > -1)
                     {
                        this.mapBm.fillRect(this.mapRect2f,teamColor[this.ro.bt_team + 1] as uint);
                     }
                  }
               }
            }
            --this.r0;
         }
         this.r0 = this.objT.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.objT[this.r0] as Obj;
            this.ro.Run();
            if(this.ro.deleted)
            {
               this.objT.splice(this.r0,1);
            }
            --this.r0;
         }
         if(this.obj.length > 1)
         {
            Global.SortOnBDesc(this.obj,0,this.obj.length - 1);
         }
         if(this.bg != null)
         {
            this.r1 = this.obj.length - 1;
            while(this.r1 >= 0)
            {
               this.ro1 = this.obj[this.r1] as Obj;
               if(this.ro1.ite_type < C._itemType_flag)
               {
                  this.r2 = this.bg.obs.length - 1;
                  while(this.r2 >= 0)
                  {
                     this.obs = this.bg.obs[this.r2] as Bg_obs;
                     if(this.ro1.x <= this.obs.x)
                     {
                        break;
                     }
                     if(this.ro1.x < this.obs.x2 && this.ro1.z > this.obs.y && this.ro1.z < this.obs.y2)
                     {
                        if(this.ro1.y >= -this.obs.h || this.obs.stand)
                        {
                           this.pIn = true;
                           this.mLen = -9999;
                           if(this.ro1.ite_type != C._itemType_blast)
                           {
                              this.pi = 1;
                              while(this.pi < this.obs.pt.length)
                              {
                                 this.pt0 = this.obs.pt[this.pi] as Bg_obsPt;
                                 this.plen = this.pt0.a * this.ro1.x + this.pt0.b * this.ro1.z + this.pt0.c;
                                 if(this.plen > 0)
                                 {
                                    this.pIn = false;
                                    break;
                                 }
                                 if(this.plen > this.mLen)
                                 {
                                    if(this.pt0.t != 3)
                                    {
                                       this.minPt = this.pt0;
                                       this.mLen = this.plen;
                                    }
                                 }
                                 ++this.pi;
                              }
                              if(this.pIn)
                              {
                                 if(this.obs.stand && this.ro1.y < -this.obs.h + 120)
                                 {
                                    this.ro1.landY = -this.obs.h;
                                 }
                                 else
                                 {
                                    this.ro1.ix = this.ro1.x = this.ro1.x - this.mLen * this.minPt.ra;
                                    this.ro1.iz = this.ro1.z = this.ro1.z - this.mLen * this.minPt.rb;
                                    this.ro1.obsx = this.minPt.ra;
                                    if(this.minPt.xro && this.ro1.ai == C._run && this.ro1.ati == C._basic && (this.ro1.facing == 0 && this.minPt.ra < 0 || this.ro1.facing == 1 && this.minPt.ra > 0))
                                    {
                                       if(this.ro1.type == Spt.HORSE || this.ro1.type == Spt.HUMAN)
                                       {
                                          if(this.ro1.type == Spt.HORSE && this.ro1.HQ > 0)
                                          {
                                             this.ro1.SetA(C._nor,C._hurt,C._getup);
                                          }
                                          else
                                          {
                                             this.ro1.SetA(this.ro1.agi,C._basic,C._run_stop);
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           else
                           {
                              this.pi = 1;
                              while(this.pi < this.obs.pt.length)
                              {
                                 this.pt0 = this.obs.pt[this.pi] as Bg_obsPt;
                                 this.plen = this.pt0.a * this.ro1.x + this.pt0.b * this.ro1.z + this.pt0.c;
                                 if(this.plen > 0)
                                 {
                                    this.pIn = false;
                                    break;
                                 }
                                 if(this.plen > this.mLen)
                                 {
                                    if(!(this.pt0.t == 2 || this.pt0.t == 3))
                                    {
                                       this.minPt = this.pt0;
                                       this.mLen = this.plen;
                                    }
                                 }
                                 ++this.pi;
                              }
                              if(this.pIn && this.mLen > -9999)
                              {
                                 if(this.obs.stand && this.ro1.y < -this.obs.h + 120)
                                 {
                                    this.ro1.landY = -this.obs.h;
                                 }
                                 else if(this.minPt.t == 1)
                                 {
                                    if(this.ro1.blastBreak && this.ro1.f.fSpec != C._fSpec_boomerang)
                                    {
                                       if(this.ro1.vy > 10)
                                       {
                                          (this.ro1 as ObjI).dura = -100;
                                       }
                                       else
                                       {
                                          (this.ro1 as ObjI).dura = 0;
                                       }
                                    }
                                    (this.ro1 as ObjI).repelVx = this.minPt.ra;
                                    this.ro1.vy = 0;
                                 }
                                 else if(this.ro1.f.fSpec < 50 && (this.mLen * this.minPt.rb < -1 && this.ro1.vz < -4 || this.mLen * this.minPt.rb > 1 && this.ro1.vz > 4))
                                 {
                                    (this.ro1 as ObjI).dura = 0;
                                    (this.ro1 as ObjI).repelVx = this.minPt.ra;
                                    this.ro1.vy = 0;
                                 }
                              }
                           }
                        }
                     }
                     --this.r2;
                  }
               }
               if(this.ro1.ite_type != C._itemType_blast)
               {
                  if(this.ro1.outerBound)
                  {
                     if(this.ro1.x < this.left)
                     {
                        if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
                        {
                           this.ro1.ix = this.ro1.x = this.left;
                        }
                        else if(this.ro1.x < this.left - 1500)
                        {
                           this.ro1.ix = this.ro1.x = this.left - 1500;
                        }
                     }
                     else if(this.ro1.x > this.right + 1500)
                     {
                        this.ro1.ix = this.ro1.x = this.right + 1500;
                     }
                  }
                  else if(this.ro1.x < this.left)
                  {
                     this.ro1.ix = this.ro1.x = this.left;
                  }
                  else if(this.ro1.x > this.right)
                  {
                     this.ro1.ix = this.ro1.x = this.right;
                  }
               }
               else if(this.ro1.x < this.left - 800)
               {
                  this.ro1.ix = this.ro1.x = this.left - 800;
                  if(this.ro1.f.fSpec != C._fSpec_boomerang)
                  {
                     (this.ro1 as ObjI).dura = 0;
                  }
               }
               else if(this.ro1.x > this.right + 800)
               {
                  this.ro1.ix = this.ro1.x = this.right + 800;
                  if(this.ro1.f.fSpec != C._fSpec_boomerang)
                  {
                     (this.ro1 as ObjI).dura = 0;
                  }
               }
               if(this.ro1.z < this.topy2)
               {
                  if(this.ro1.ite_type == C._itemType_blast && this.ro1.f.fSpec < 50 && this.ro1.vz < -4)
                  {
                     (this.ro1 as ObjI).dura = 0;
                  }
                  else
                  {
                     this.ro1.iz = this.ro1.z = this.topy2;
                  }
               }
               else if(this.ro1.z > this.boty2)
               {
                  if(this.ro1.ite_type == C._itemType_blast && this.ro1.f.fSpec < 50 && this.ro1.vz > 4)
                  {
                     (this.ro1 as ObjI).dura = 0;
                  }
                  else
                  {
                     this.ro1.iz = this.ro1.z = this.boty2;
                  }
               }
               --this.r1;
            }
         }
         this.r1 = this.obj.length - 1;
         while(this.r1 >= 1)
         {
            this.ro1 = this.obj[this.r1] as Obj;
            if(this.ro1.hp != 0)
            {
               this.r2 = this.r1 - 1;
               while(this.r2 >= 0)
               {
                  this.ro2 = this.obj[this.r2] as Obj;
                  if(this.ro2.hp != 0)
                  {
                     if(this.ro2.b < this.ro1.bx2)
                     {
                        if(this.ro1.b < this.ro2.bx2 && this.ro1.bz1 < this.ro2.bz2 && this.ro2.bz1 < this.ro1.bz2 && this.ro1.by1 < this.ro2.by2 && this.ro2.by1 < this.ro1.by2)
                        {
                           this.Interact(this.ro1,this.ro2);
                        }
                     }
                  }
                  --this.r2;
               }
            }
            --this.r1;
         }
         this.r0 = this.obj.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.obj[this.r0] as Obj;
            if(this.ro.aList.length > 0)
            {
               this.ImplementAttack(this.ro);
               this.ro.aList = [];
            }
            --this.r0;
         }
         this.r0 = this.obj.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.obj[this.r0] as Obj;
            if(this.ro.ax != 0 || this.ro.az != 0)
            {
               if(this.ro.hdr == null)
               {
                  this.ro.x += this.ro.ax;
                  this.ro.ix = this.ro.x;
                  this.ro.z += this.ro.az;
                  this.ro.iz = this.ro.z;
               }
               if(this.ro.standedBy != null)
               {
                  this.StandedAxy(this.ro,this.ro.standedBy);
               }
               this.ro.ax = 0;
               this.ro.az = 0;
            }
            --this.r0;
         }
         this.r0 = this.obj.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.obj[this.r0] as Obj;
            if(this.ro.cat != null)
            {
               this.ro.PosCatchee();
            }
            if(this.ro.rod != null)
            {
               this.ro.PosRider();
            }
            if(this.ro.ite != null)
            {
               this.ro.PosItem();
            }
            --this.r0;
         }
         this.sclx1 = -999;
         this.allx1 = -999;
         this.ro1 = null;
         this.r0 = this.obj.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.obj[this.r0] as Obj;
            if(this.ro.con == -2 || this.ro.con >= 0 && this.ro.cid == Global.cid || this.ro == this.ro1)
            {
               if(this.ro.rid != null)
               {
                  this.tempVx6 = this.ro.rid.vx * 4;
                  this.tempVy6 = (this.ro.rid.vy + this.ro.rid.vz) * 4;
               }
               else if(this.ro.cau != null)
               {
                  this.tempVx6 = this.ro.cau.vx * 4;
                  this.tempVy6 = (this.ro.cau.vy + this.ro.cau.vz) * 4;
               }
               else
               {
                  this.tempVx6 = this.ro.vx * 4;
                  this.tempVy6 = (this.ro.vy + this.ro.vz) * 4;
               }
               if(this.ro.con == -2)
               {
                  this.tempi = 0;
               }
               else if(this.ViewRight && !this.ViewLeft)
               {
                  if(this.ro.facing == 0)
                  {
                     this.tempi = (600 - 375 * (this.scale / (this.sw / 1600))) * 2;
                  }
                  else
                  {
                     this.tempi = 0;
                  }
               }
               else if(!this.ViewRight && this.ViewLeft)
               {
                  if(this.ro.facing == 1)
                  {
                     this.tempi = (600 - 375 * (this.scale / (this.sw / 1600))) * 2;
                  }
                  else
                  {
                     this.tempi = 0;
                  }
               }
               else
               {
                  this.tempi = 600 - 375 * (this.scale / (this.sw / 1600));
               }
               if(this.ro.facing == 0)
               {
                  this.facing_camera_dx = (this.tempi - this.facing_camera_dx) / 12 + this.facing_camera_dx;
               }
               else
               {
                  this.facing_camera_dx = (-this.tempi - this.facing_camera_dx) / 12 + this.facing_camera_dx;
               }
               if(this.sclx1 == -999)
               {
                  this.sclx1 = this.ro.ix - 300 + this.tempVx6 + this.facing_camera_dx;
                  this.sclx2 = this.ro.ix + 300 + this.tempVx6 + this.facing_camera_dx;
                  if(this.ro.rid == null)
                  {
                     this.scly1 = this.ro.iz + this.ro.iy - 300 + this.tempVy6;
                     this.scly2 = this.ro.iz + 100 + this.tempVy6;
                  }
                  else
                  {
                     this.scly1 = this.ro.iz + this.ro.iy - 250 + this.tempVy6;
                     this.scly2 = this.ro.iz + 150 + this.tempVy6;
                  }
               }
               else
               {
                  if(this.sclx1 > this.ro.ix - 300 + this.tempVx6 + this.facing_camera_dx)
                  {
                     this.sclx1 = this.ro.ix - 300 + this.tempVx6 + this.facing_camera_dx;
                  }
                  if(this.sclx2 < this.ro.ix + 300 + this.tempVx6 + this.facing_camera_dx)
                  {
                     this.sclx2 = this.ro.ix + 300 + this.tempVx6 + this.facing_camera_dx;
                  }
                  if(this.ro.rid == null)
                  {
                     if(this.scly1 > this.ro.iz + this.ro.iy - 300 + this.tempVy6)
                     {
                        this.scly1 = this.ro.iz + this.ro.iy - 300 + this.tempVy6;
                     }
                     if(this.scly2 < this.ro.iz + 100 + this.tempVy6)
                     {
                        this.scly2 = this.ro.iz + 100 + this.tempVy6;
                     }
                  }
                  else
                  {
                     if(this.scly1 > this.ro.iz + this.ro.iy - 250 + this.tempVy6)
                     {
                        this.scly1 = this.ro.iz + this.ro.iy - 250 + this.tempVy6;
                     }
                     if(this.scly2 < this.ro.iz + 150 + this.tempVy6)
                     {
                        this.scly2 = this.ro.iz + 150 + this.tempVy6;
                     }
                  }
               }
            }
            --this.r0;
         }
         if(this.sclx1 == -999 && !this.playingDrama)
         {
            this.r0 = this.obj.length - 1;
            while(this.r0 >= 0)
            {
               this.ro = this.obj[this.r0] as Obj;
               if(this.ro.type == Spt.HUMAN && this.ro.ix > this.sclX - this.sw * this.sh / 540 - 150 && this.ro.ix < this.sclX2 + this.sw * this.sh / 540 + 150 && this.ro.iz > this.sclY2 - this.sh * this.sh / 540 - 240 && this.ro.iz < this.sclY2 + this.sh * this.sh / 540 + 80)
               {
                  if(this.ro.rid != null)
                  {
                     this.tempVx6 = this.ro.rid.vx * 4;
                     this.tempVy6 = (this.ro.rid.vy + this.ro.rid.vz) * 4;
                  }
                  else if(this.ro.cau != null)
                  {
                     this.tempVx6 = this.ro.cau.vx * 4;
                     this.tempVy6 = (this.ro.cau.vy + this.ro.cau.vz) * 4;
                  }
                  else
                  {
                     this.tempVx6 = this.ro.vx * 4;
                     this.tempVy6 = (this.ro.vy + this.ro.vz) * 4;
                  }
                  if(this.sclx1 == -999)
                  {
                     this.sclx1 = this.ro.ix - 300 + this.tempVx6;
                     this.sclx2 = this.ro.ix + 300 + this.tempVx6;
                     if(this.ro.rid == null)
                     {
                        this.scly1 = this.ro.iz + this.ro.iy - 300 + this.tempVy6;
                        this.scly2 = this.ro.iz + 100 + this.tempVy6;
                     }
                     else
                     {
                        this.scly1 = this.ro.iz + this.ro.iy - 250 + this.tempVy6;
                        this.scly2 = this.ro.iz + 150 + this.tempVy6;
                     }
                  }
                  else
                  {
                     if(this.sclx1 > this.ro.ix - 300 + this.tempVx6)
                     {
                        this.sclx1 = this.ro.ix - 300 + this.tempVx6;
                     }
                     if(this.sclx2 < this.ro.ix + 300 + this.tempVx6)
                     {
                        this.sclx2 = this.ro.ix + 300 + this.tempVx6;
                     }
                     if(this.ro.rid == null)
                     {
                        if(this.scly1 > this.ro.iz + this.ro.iy - 300 + this.tempVy6)
                        {
                           this.scly1 = this.ro.iz + this.ro.iy - 300 + this.tempVy6;
                        }
                        if(this.scly2 < this.ro.iz + 100 + this.tempVy6)
                        {
                           this.scly2 = this.ro.iz + 100 + this.tempVy6;
                        }
                     }
                     else
                     {
                        if(this.scly1 > this.ro.iz + this.ro.iy - 250 + this.tempVy6)
                        {
                           this.scly1 = this.ro.iz + this.ro.iy - 250 + this.tempVy6;
                        }
                        if(this.scly2 < this.ro.iz + 150 + this.tempVy6)
                        {
                           this.scly2 = this.ro.iz + 150 + this.tempVy6;
                        }
                     }
                  }
               }
               --this.r0;
            }
         }
         if(this.sclx1 == -999 && !this.playingDrama)
         {
            this.r0 = this.obj.length - 1;
            while(this.r0 >= 0)
            {
               this.ro = this.obj[this.r0] as Obj;
               if(this.ro.type == Spt.HUMAN)
               {
                  if(this.ro.rid != null)
                  {
                     this.tempVx6 = this.ro.rid.vx * 4;
                     this.tempVy6 = (this.ro.rid.vy + this.ro.rid.vz) * 4;
                  }
                  else if(this.ro.cau != null)
                  {
                     this.tempVx6 = this.ro.cau.vx * 4;
                     this.tempVy6 = (this.ro.cau.vy + this.ro.cau.vz) * 4;
                  }
                  else
                  {
                     this.tempVx6 = this.ro.vx * 4;
                     this.tempVy6 = (this.ro.vy + this.ro.vz) * 4;
                  }
                  if(this.sclx1 == -999)
                  {
                     this.sclx1 = this.ro.ix - 300 + this.tempVx6;
                     this.sclx2 = this.ro.ix + 300 + this.tempVx6;
                     if(this.ro.rid == null)
                     {
                        this.scly1 = this.ro.iz + this.ro.iy - 300 + this.tempVy6;
                        this.scly2 = this.ro.iz + 100 + this.tempVy6;
                     }
                     else
                     {
                        this.scly1 = this.ro.iz + this.ro.iy - 250 + this.tempVy6;
                        this.scly2 = this.ro.iz + 150 + this.tempVy6;
                     }
                  }
                  else
                  {
                     if(this.sclx1 > this.ro.ix - 300 + this.tempVx6)
                     {
                        this.sclx1 = this.ro.ix - 300 + this.tempVx6;
                     }
                     if(this.sclx2 < this.ro.ix + 300 + this.tempVx6)
                     {
                        this.sclx2 = this.ro.ix + 300 + this.tempVx6;
                     }
                     if(this.ro.rid == null)
                     {
                        if(this.scly1 > this.ro.iz + this.ro.iy - 300 + this.tempVy6)
                        {
                           this.scly1 = this.ro.iz + this.ro.iy - 300 + this.tempVy6;
                        }
                        if(this.scly2 < this.ro.iz + 100 + this.tempVy6)
                        {
                           this.scly2 = this.ro.iz + 100 + this.tempVy6;
                        }
                     }
                     else
                     {
                        if(this.scly1 > this.ro.iz + this.ro.iy - 250 + this.tempVy6)
                        {
                           this.scly1 = this.ro.iz + this.ro.iy - 250 + this.tempVy6;
                        }
                        if(this.scly2 < this.ro.iz + 150 + this.tempVy6)
                        {
                           this.scly2 = this.ro.iz + 150 + this.tempVy6;
                        }
                     }
                  }
               }
               --this.r0;
            }
         }
         if(this.sclx1 < this.left)
         {
            this.sclx1 = this.left;
         }
         if(this.scly1 < 0)
         {
            this.scly1 = 0;
         }
         if(this.bgh2 != 0)
         {
            if(this.scly2 > this.bgh2)
            {
               this.scly2 = this.bgh2;
            }
         }
         if(this.sclx2 > this.right)
         {
            this.sclx2 = this.right;
         }
         this.sclW_2 = (this.sclx2 - this.sclx1) / 2;
         this.sclH_2 = (this.scly2 - this.scly1) / 2;
         this.sclcx = this.sclx1 + this.sclW_2;
         this.sclcy = this.scly1 + this.sclH_2;
         this.tdistx = -999;
         this.ViewLeft = true;
         this.ViewRight = true;
         this.oh1 = (Global.manlist[0] as ManList).mlo;
         if(this.oh1.hp == 0)
         {
            this.oh1 = null;
         }
         this.r0 = this.obj.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.obj[this.r0] as Obj;
            if(this.ro.con == -1 && this.ro.type == Spt.HUMAN || this.ro.con >= 0 && this.ro.cid != Global.cid)
            {
               this.tdistx = Math.abs(this.ro.ix - this.sclcx) + 150;
               if(this.tdistx > this.sclW_2)
               {
                  this.sclW_2 = this.tdistx;
               }
               if(this.ro.iz > this.sclcy + 160)
               {
                  this.tdisty = this.ro.iz - this.sclcy + 80;
               }
               else
               {
                  this.tdisty = this.sclcy - this.ro.iz + 240;
               }
               if(this.tdisty > this.sclH_2)
               {
                  this.sclH_2 = this.tdisty;
               }
               if(this.oh1 != null)
               {
                  if(this.ViewLeft && this.ro.ix > this.oh1.ix - 300 && this.ro.iz > this.oh1.iz - 900 && this.ro.iz < this.oh1.iz + 900)
                  {
                     this.ViewLeft = false;
                  }
                  if(this.ViewRight && this.ro.ix < this.oh1.ix + 300 && this.ro.iz > this.oh1.iz - 900 && this.ro.iz < this.oh1.iz + 900)
                  {
                     this.ViewRight = false;
                  }
               }
            }
            --this.r0;
         }
         if(this.tdistx == -999 && Global.storyMode)
         {
            this.sclW_2 = 1080 * this.sw / this.sh;
            this.sclH_2 = 1080;
         }
         this.oh1 = null;
         if(this.sclW_2 < 1080 * this.sw / this.sh)
         {
            this.sclx1 = this.sclcx - this.sclW_2;
            this.sclx2 = this.sclcx + this.sclW_2;
         }
         else
         {
            this.sclx1 = this.sclcx - 1080 * this.sw / this.sh;
            this.sclx2 = this.sclcx + 1080 * this.sw / this.sh;
         }
         if(this.sclH_2 < 1080)
         {
            this.scly1 = this.sclcy - this.sclH_2;
            this.scly2 = this.sclcy + this.sclH_2;
         }
         else
         {
            this.scly1 = this.sclcy - 1080;
            this.scly2 = this.sclcy + 1080;
         }
         this.allx1 = this.sclx1;
         this.ally1 = this.scly1;
         this.allx2 = this.sclx2;
         this.ally2 = this.scly2;
         if(this.allx1 != -999 && this.sclx1 == -999)
         {
            this.sclx1 = this.allx1;
            this.scly1 = this.ally1;
            this.sclx2 = this.allx2;
            this.scly2 = this.ally2;
         }
         if(this.sclx1 != -999)
         {
            this.sclW = this.sclx2 - this.sclx1;
            if(this.sclW <= 1080 * this.sw / this.sh)
            {
               this.allW = this.allx2 - this.allx1;
               if(this.allW > this.sclW && this.allW > 1080 * this.sw / this.sh)
               {
                  this.allR = (1080 * this.sw / this.sh - this.sclW) / (this.allW - this.sclW);
                  this.sclx2 = (this.allx2 - this.sclx2) * this.allR + this.sclx2;
                  this.sclx1 = (this.allx1 - this.sclx1) * this.allR + this.sclx1;
               }
               else
               {
                  this.sclx2 = this.allx2;
                  this.sclx1 = this.allx1;
               }
            }
            this.sclH = this.scly2 - this.scly1;
            if(this.sclH <= 1080)
            {
               this.allH = this.ally2 - this.ally1;
               if(this.allH > this.sclH && this.allH > 1080)
               {
                  this.allR = (1080 - this.sclH) / (this.allH - this.sclH);
                  this.scly2 = (this.ally2 - this.scly2) * this.allR + this.scly2;
                  this.scly1 = (this.ally1 - this.scly1) * this.allR + this.scly1;
               }
               else
               {
                  this.scly2 = this.ally2;
                  this.scly1 = this.ally1;
               }
            }
            this.scaleX = this.sw / (this.sclx2 - this.sclx1);
            this.scaleY = this.sh / (this.scly2 - this.scly1);
            if(this.scaleX < this.scaleY)
            {
               this.targetScale = this.scaleX;
            }
            else
            {
               this.targetScale = this.scaleY;
            }
            if(!Global.autoZoom || this.playingDrama)
            {
               this.targetScale = (this.sw / 1920 + this.sh / 1080) / 2;
               if(this.targetScale < this.sh / (this.bg.h * 2))
               {
                  this.targetScale = this.sh / (this.bg.h * 2);
               }
               this.scale = this.targetScale;
            }
            else
            {
               if(this.targetScale < this.sw / 1600 * 0.666 + this.sh / 920 / 3)
               {
                  this.targetScale = this.sw / 1600 * 0.666 + this.sh / 920 / 3;
               }
               if(this.targetScale < this.sh / (this.bg.h * 2))
               {
                  this.targetScale = this.sh / (this.bg.h * 2);
               }
               if(this.targetScale > this.sw / 1060 * 0.666 + this.sh / 600 / 3)
               {
                  this.targetScale = this.sw / 1060 * 0.666 + this.sh / 600 / 3;
               }
            }
            this.targetSclCX = (this.sclx2 + this.sclx1) / 2;
            this.targetSclCY = (this.scly2 + this.scly1) / 2;
            if(this.sclX == NotDefined)
            {
               this.sclCX = this.targetSclCX;
               this.sclCY = this.targetSclCY;
               this.scale = this.sh / 1080;
               this.sclX = this.sclCX - this.sw / this.scale / 2;
               this.sclY = this.sclCY - this.sh / this.scale / 2;
            }
            if(Global.battleMode)
            {
               if(Math.abs(this.targetSclCX - this.sclCX) < 1080 * this.sw / this.sh)
               {
                  this.sclCX += (this.targetSclCX - this.sclCX) / 9;
               }
               else
               {
                  this.sclCX = this.targetSclCX;
               }
               if(Math.abs(this.targetSclCY - this.sclCY) < 1080)
               {
                  this.sclCY += (this.targetSclCY - this.sclCY) / 9;
               }
               else
               {
                  this.sclCY = this.targetSclCY;
               }
            }
            else
            {
               this.sclCX += (this.targetSclCX - this.sclCX) / 9;
               this.sclCY += (this.targetSclCY - this.sclCY) / 9;
            }
            if(this.storyEffect == 0 || this.storyEffect >= 10000)
            {
               this.scale += (this.targetScale - this.scale) / (this.scale * 35 - 10);
            }
            this.sclX = this.sclCX - this.sw / this.scale / 2;
            this.sclY = this.sclCY - this.sh / this.scale / 2;
            if(this.sclX < this.left)
            {
               this.sclX = this.left;
            }
            if(this.sclY < 0)
            {
               this.sclY = 0;
            }
            if(this.bgh2 != 0)
            {
               if(this.sclY + this.sh / this.scale > this.bgh2)
               {
                  this.sclY = this.bgh2 - this.sh / this.scale;
               }
            }
            if(this.sclX + this.sw / this.scale > this.right)
            {
               this.sclX = this.right - this.sw / this.scale;
            }
            if(this.bg != null)
            {
               this.bgcx = this.sclX + this.sw / this.scale / 2;
               this.bgcy = this.sclY + this.sh / this.scale / 2;
               _loc1_ = 0;
               while(_loc1_ < 2)
               {
                  this.r2 = this.bg.obsCam.length - 1;
                  while(this.r2 >= 0)
                  {
                     this.obs = this.bg.obsCam[this.r2] as Bg_obs;
                     if(this.bgcx > this.obs.x)
                     {
                        if(this.bgcx < this.obs.x2 && this.bgcy > this.obs.y && this.bgcy < this.obs.y2)
                        {
                           this.pIn = true;
                           this.mLen = -9999;
                           this.pi = 1;
                           while(this.pi < this.obs.pt.length)
                           {
                              this.pt0 = this.obs.pt[this.pi] as Bg_obsPt;
                              this.plen = this.pt0.a * this.bgcx + this.pt0.b * this.bgcy + this.pt0.c;
                              if(this.plen > 0)
                              {
                                 this.pIn = false;
                                 break;
                              }
                              if(this.plen > this.mLen)
                              {
                                 this.minPt = this.pt0;
                                 this.mLen = this.plen;
                              }
                              ++this.pi;
                           }
                           if(this.pIn)
                           {
                              this.bgcx -= this.mLen * this.minPt.ra;
                              this.bgcy -= this.mLen * this.minPt.rb;
                              if(this.minPt.xro)
                              {
                                 if(this.bgcx > this.obs.x2)
                                 {
                                    this.bgcx = this.obs.x2;
                                 }
                                 else if(this.bgcx < this.obs.x)
                                 {
                                    this.bgcx = this.obs.x;
                                 }
                              }
                           }
                        }
                     }
                     --this.r2;
                  }
                  _loc1_++;
               }
               this.sclX = this.bgcx - this.sw / this.scale / 2;
               this.sclY = this.bgcy - this.sh / this.scale / 2;
            }
            this.sclX2 = this.sw / this.scale + this.sclX;
            this.sclY2 = this.sh / this.scale + this.sclY;
            this.sclCX = (this.sclX2 + this.sclX) / 2;
            this.sclCY = (this.sclY2 + this.sclY) / 2;
         }
         this.PlayQueuedSfx();
         if(Global.battleMode)
         {
            if(this.drawMapC == 0)
            {
               this.mapShape = new Shape();
               this.mapShape.graphics.lineStyle(1,16777215);
               this.mapShape.graphics.moveTo(Math.floor((this.sclX - this.left) / (this.right - this.left) * MapGadget.this_width),Math.floor(this.sclY / this.boty2 * MapGadget.this_height_75) + MapGadget.this_height_25);
               this.mapShape.graphics.lineTo(Math.floor((this.sclX2 - this.left) / (this.right - this.left) * MapGadget.this_width),Math.floor(this.sclY / this.boty2 * MapGadget.this_height_75) + MapGadget.this_height_25);
               this.mapShape.graphics.lineTo(Math.floor((this.sclX2 - this.left) / (this.right - this.left) * MapGadget.this_width),Math.floor(this.sclY2 / this.boty2 * MapGadget.this_height_75) + MapGadget.this_height_25);
               this.mapShape.graphics.lineTo(Math.floor((this.sclX - this.left) / (this.right - this.left) * MapGadget.this_width),Math.floor(this.sclY2 / this.boty2 * MapGadget.this_height_75) + MapGadget.this_height_25);
               this.mapShape.graphics.lineTo(Math.floor((this.sclX - this.left) / (this.right - this.left) * MapGadget.this_width),Math.floor(this.sclY / this.boty2 * MapGadget.this_height_75) + MapGadget.this_height_25);
               this.mapBm.draw(this.mapShape);
               MapGadget.ClearMap0();
            }
            this.drawMapC = (this.drawMapC + 1) % mapC_;
         }
         this.checkRuleC = (this.checkRuleC + 1) % 30;
         if(Global.battleMode)
         {
            if(this.clock == Global.bt_tl && this.winTeam < 0)
            {
               if((bt_castle_obj[0] as ObjI).dura0 > 0)
               {
                  this.AlertPush(7245,Global.GetWord("timesup") + "!",16777215,false,true);
                  (bt_castle_obj[0] as ObjI).dura = 0;
                  (bt_castle_obj[0] as ObjI).repair = 0;
                  World.bt_lose[0] = true;
                  this.r0 = this.obj.length - 1;
                  while(this.r0 >= 0)
                  {
                     this.ro = this.obj[this.r0] as Obj;
                     if(this.ro.type == Spt.HUMAN && this.ro.hp > 0 && this.ro.bt_team == 0)
                     {
                        this.ro.hp = 0;
                        if(this.ro.ati != C._hurt || this.ro.ai != C._lie)
                        {
                           if((this.ro as ObjH).have_fall_action)
                           {
                              this.ro.SetA(C._nor,C._hurt,C._fall1);
                           }
                        }
                        if(this.ro.vy > -30)
                        {
                           this.ro.vy = -30;
                        }
                     }
                     else if(this.ro.ite_type > C._itemType_castle && this.ro.bt_team == 0)
                     {
                        this.ro.team = -1;
                        this.ro.aTeam = -1;
                        this.ro.bt_team = -1;
                        if(this.ro.flagObj != null)
                        {
                           this.ro.flagObj.SetA(Global.iteHash["flag0"],C._basic,2);
                        }
                     }
                     --this.r0;
                  }
                  this.r0 = 0;
                  while(this.r0 < (World.bt_troop[0] as Array).length)
                  {
                     (World.bt_troop[0][this.r0] as Bt_troop).reserved = 0;
                     ++this.r0;
                  }
                  (bt_castle_obj[0] as ObjI).mapC = -1;
               }
            }
            if(this.checkRuleC % 5 == 0)
            {
               this.r0 = 0;
               while(this.r0 < Global.battleTeamNo)
               {
                  bt_q[this.r0] = 0;
                  this.tempi = 0;
                  while(this.tempi < 12)
                  {
                     bt_reg_q[this.r0][this.tempi] = 0;
                     bt_reg_qa[this.r0][this.tempi] = 0;
                     ++this.tempi;
                  }
                  bt_tg0[this.r0] = bt_tg[this.r0];
                  bt_tg[this.r0] = -1;
                  bt_af[this.r0] = -1;
                  bt_tr0[this.r0] = bt_tr[this.r0];
                  bt_wp0[this.r0] = bt_wp[this.r0];
                  bt_wp[this.r0] = -1;
                  bt_exist[this.r0] = false;
                  ++this.r0;
               }
               this.r0 = this.objZ.length - 1;
               while(this.r0 >= 0)
               {
                  this.ro = this.objZ[this.r0] as Obj;
                  if(this.ro.type == Spt.HUMAN && this.ro.hp > 0 && this.ro.bt_team >= 0)
                  {
                     if(this.ro.spt.soldierQ < 50)
                     {
                        bt_q[this.ro.bt_team] += this.ro.spt.soldierQ + 15;
                        bt_reg_qa[this.ro.bt_team][this.ro.bt_region] += this.ro.spt.soldierQ + 15;
                        bt_reg_q[this.ro.bt_team][(this.ro as ObjH).gor] += this.ro.spt.soldierQ + 15;
                     }
                     else
                     {
                        bt_q[this.ro.bt_team] += (this.ro.spt.soldierQ - 50) / 5 + 50 + 15;
                        bt_reg_qa[this.ro.bt_team][this.ro.bt_region] += (this.ro.spt.soldierQ - 50) / 5 + 50 + 15;
                        bt_reg_q[this.ro.bt_team][(this.ro as ObjH).gor] += (this.ro.spt.soldierQ - 50) / 5 + 50 + 15;
                     }
                  }
                  if(this.ro.ite_type >= C._itemType_castle && (this.ro as ObjI).dura0 > 0)
                  {
                     if(this.ro.bt_team == -1)
                     {
                        bt_reg_q[0][this.ro.bt_region] += 100;
                        bt_reg_q[1][this.ro.bt_region] += 100;
                        bt_reg_q[2][this.ro.bt_region] += 100;
                        bt_reg_q[3][this.ro.bt_region] += 100;
                     }
                     else
                     {
                        bt_q[this.ro.bt_team] += 1;
                        bt_reg_q[this.ro.bt_team][this.ro.bt_region] += 1;
                     }
                     if(this.ro.ite_type == C._itemType_castle && (this.ro as ObjI).dura0 > 0)
                     {
                        bt_exist[this.ro.bt_team] = true;
                     }
                  }
                  --this.r0;
               }
               bt_com_no = 0;
               this.r0 = 0;
               while(this.r0 < Global.battleTeamNo)
               {
                  if(!bt_with_human[this.r0] && Boolean(bt_exist[this.r0]))
                  {
                     ++bt_com_no;
                  }
                  if(bt_q[this.r0] > 0 && Boolean(bt_exist[this.r0]))
                  {
                     bt_q[this.r0] += bt_rand_q[this.r0];
                  }
                  ++this.r0;
               }
               this.oh1 = (Global.manlist[0] as ManList).mlo;
               if(this.oh1.hp == 0)
               {
                  this.oh1 = null;
               }
               this.r0 = 0;
               while(this.r0 < Global.battleTeamNo)
               {
                  if(!(!bt_exist[this.r0] || Boolean(bt_with_human[this.r0])))
                  {
                     if(!bt_lose[this.r0] && bt_team[this.r0] != 0)
                     {
                        if(bt_ambush[this.r0])
                        {
                           this.tempi = (World.bt_ambush_troop[this.r0] as Array)[0] as int;
                           if(this.clock > this.last_ambush + 3960 && this.oh1 != null && (this.oh1.x > (this.tempi % 100 - 5) / 100 * this.right && this.oh1.x < (this.tempi % 100 + 5) / 100 * this.right && (this.tempi < 100 || this.tempi >= 100 && this.tempi < 200 && this.oh1.z < this.boty2 / 2 || this.tempi > 200 && this.oh1.z > this.boty2 / 2)))
                           {
                              bt_ambush[this.r0] = false;
                              this.AmbushOut(this.r0);
                           }
                           else if(this.clock > this.last_ambush + 1980 && (bt_castle_obj[this.r0] as ObjI).dura < (bt_castle_obj[this.r0] as ObjI).duraFull * 0.6 && (bt_castle_obj[this.r0] as ObjI).repair < 990)
                           {
                              bt_ambush[this.r0] = false;
                              this.AmbushOut(this.r0,true);
                           }
                        }
                        if(Boolean(bt_finalblow[this.r0]) && (bt_castle_obj[this.r0] as ObjI).dura < (bt_castle_obj[this.r0] as ObjI).duraFull * 0.66)
                        {
                           bt_finalblow[this.r0] = false;
                           this.StrikeBack(this.r0);
                        }
                     }
                     this.mR = 9999;
                     this.mR2 = 0;
                     this.mR3 = 9999;
                     ta = team_ai[this.r0] as Bg_team_ai;
                     this.tempi = 0;
                     for(; this.tempi < Global.battleTeamNo; ++this.tempi)
                     {
                        if(this.tempi != this.r0 && (bt_team[this.tempi] != bt_team[this.r0] || !bt_exist[this.tempi]))
                        {
                           if(!bt_exist[this.tempi])
                           {
                              this.order_i = 0;
                              while(this.order_i < 12)
                              {
                                 if(ta.invade_order[this.tempi][this.order_i] as int == -1)
                                 {
                                    break;
                                 }
                                 ++this.order_i;
                              }
                              --this.order_i;
                              this.start_region_total_enemy_q = 0;
                              this.tempj = 0;
                              while(this.tempj < Global.battleTeamNo)
                              {
                                 if(this.tempj != this.r0)
                                 {
                                    if(bt_team[this.tempj] != bt_team[this.r0])
                                    {
                                       this.start_region_total_enemy_q += bt_reg_q[this.tempj][ta.invade_order[this.tempi][this.order_i] as int];
                                    }
                                 }
                                 ++this.tempj;
                              }
                              if(this.start_region_total_enemy_q <= 0)
                              {
                                 continue;
                              }
                           }
                           this.path_total_enemy_q = 0;
                           this.order_i = 0;
                           while(this.order_i < 12)
                           {
                              if(ta.invade_order[this.tempi][this.order_i] as int == -1)
                              {
                                 break;
                              }
                              if(bt_exist[this.tempi])
                              {
                                 this.path_total_enemy_q += bt_reg_q[this.tempi][ta.invade_order[this.tempi][this.order_i] as int];
                              }
                              else
                              {
                                 this.tempj = 0;
                                 while(this.tempj < Global.battleTeamNo)
                                 {
                                    if(this.tempj != this.r0)
                                    {
                                       this.path_total_enemy_q += bt_reg_q[this.tempj][ta.invade_order[this.tempi][this.order_i] as int];
                                    }
                                    ++this.tempj;
                                 }
                              }
                              ++this.order_i;
                           }
                           if(bt_q[this.tempi] < this.mR3 && bt_q[this.tempi] > 0)
                           {
                              this.mR3 = bt_q[this.tempi];
                           }
                           if(this.path_total_enemy_q < this.mR)
                           {
                              this.mR = this.path_total_enemy_q;
                              bt_tg[this.r0] = this.tempi;
                           }
                           if(bt_q[this.tempi] > this.mR2 && bt_q[this.tempi] > 0)
                           {
                              this.mR2 = bt_q[this.tempi];
                              bt_af[this.r0] = this.tempi;
                           }
                        }
                     }
                     if(Boolean(bt_tg[this.r0] > -1 && bt_exist[bt_tg[this.r0]] && this.mR2 > this.mR3 * 1.7) && Boolean(this.mR2 > bt_q[this.r0] * 1.7) && Boolean(bt_with_human[bt_af[this.r0]]))
                     {
                        bt_tg[this.r0] = bt_af[this.r0];
                        if(bt_with_human[bt_tg0[this.r0]])
                        {
                           if(Global.smart_defense)
                           {
                              bt_half[this.r0] = true;
                           }
                        }
                     }
                     if(Boolean(bt_tg0[this.r0] != -1) && Boolean(bt_exist[bt_tg0[this.r0]]) && bt_q[this.r0] > bt_q[bt_tg0[this.r0]] * 3)
                     {
                        bt_tg[this.r0] = bt_tg0[this.r0];
                     }
                     if(Boolean(bt_tg0[this.r0] != -1 && bt_exist[bt_tg0[this.r0]] && bt_tg[this.r0] != -1) && Boolean(bt_tg[this.r0] != bt_tg0[this.r0]) && Boolean(bt_with_human[bt_tg0[this.r0]]) && !bt_with_human[bt_tg[this.r0]])
                     {
                        if(Global.smart_defense)
                        {
                           bt_half[this.r0] = true;
                        }
                     }
                     if(this.clock > 115 && World.bt_hired_no[this.r0] < 6)
                     {
                        this.TryHireTroop(this.r0,Math.floor((World.bt_hire_id[this.r0] as Array).length * (Global.r[Global.rp++ % 5000] as Number)));
                     }
                     this.mR = 0;
                     this.tempi = bt_at[this.r0];
                     this.tempi = bt_reg_q[this.r0].length - 1;
                     while(this.tempi >= 0)
                     {
                        if(bt_reg_q[this.r0][this.tempi] > this.mR)
                        {
                           this.mR = bt_reg_q[this.r0][this.tempi];
                           bt_at[this.r0] = this.tempi;
                        }
                        --this.tempi;
                     }
                     if(this.tempi != bt_at[this.r0])
                     {
                        bt_cn[this.r0] = 0;
                     }
                     if(bt_tg[this.r0] != -1)
                     {
                        this.tg_i = bt_tg[this.r0];
                        this.tempi = 0;
                        bt_at_order[this.r0] = 0;
                        bt_out_of_path = true;
                        bt_at_path_end[this.r0] = false;
                        do
                        {
                           if(ta.invade_order[this.tg_i][this.tempi] == bt_at[this.r0])
                           {
                              bt_at_order[this.r0] = this.tempi;
                              bt_out_of_path = false;
                           }
                           ++this.tempi;
                        }
                        while(!(ta.invade_order[this.tg_i][this.tempi] as int == -1 || this.tempi >= 12));
                        if(bt_at_order[this.r0] == this.tempi - 1)
                        {
                           bt_at_path_end[this.r0] = true;
                        }
                        bt_home_danger = false;
                        this.order_i = 0;
                        while(this.order_i < 12)
                        {
                           if(ta.invade_order[this.tg_i][this.order_i] as int == -1)
                           {
                              break;
                           }
                           this.reg_i = ta.invade_order[this.tg_i][this.order_i];
                           this.reg_total_enemy_q = 0;
                           this.reg_with_human = false;
                           this.tempi = 0;
                           while(this.tempi < Global.battleTeamNo)
                           {
                              if(this.tempi != this.r0 && Boolean(bt_exist[this.tempi]))
                              {
                                 if(bt_team[this.tempi] != bt_team[this.r0])
                                 {
                                    if(bt_reg_q[this.tempi][this.reg_i] > 0)
                                    {
                                       this.reg_total_enemy_q += bt_reg_q[this.tempi][this.reg_i];
                                       if(!this.reg_with_human && Boolean(bt_with_human[this.tempi]))
                                       {
                                          this.reg_with_human = true;
                                       }
                                    }
                                 }
                                 else
                                 {
                                    this.reg_total_enemy_q -= bt_reg_q[this.tempi][this.reg_i];
                                 }
                              }
                              ++this.tempi;
                           }
                           if(this.order_i == 0 && ((this.reg_total_enemy_q > 400 || (bt_castle_obj[this.r0] as ObjI).dura < (bt_castle_obj[this.r0] as ObjI).dura0 / 1.5) && Global.diff <= 1 || (this.reg_total_enemy_q > 400 || (bt_castle_obj[this.r0] as ObjI).dura < (bt_castle_obj[this.r0] as ObjI).dura0 / 1.3) && Global.diff == 2 || this.reg_total_enemy_q > 0 && Global.diff == 3))
                           {
                              bt_wp[this.r0] = 100 + this.reg_i;
                              bt_tr[this.r0] = this.reg_i;
                              this.gos_i = this.reg_i;
                              this.tempreg = region[this.reg_i] as Bg_region;
                              tempX = this.tempreg.mx;
                              tempZ = this.tempreg.mz;
                              this.tempR = this.GetRegionFromPoint(tempX,tempZ);
                              this.command_i = ObjH.cmd_GoThereThenFree;
                              bt_cn[this.r0] = 0;
                              if(Boolean(Global.smart_defense && (bt_castle_obj[this.r0] as ObjI).dura >= (bt_castle_obj[this.tg_i] as ObjI).dura) && Boolean(bt_exist[bt_tg[this.r0]]) && !(this.reg_with_human && !bt_with_human[bt_tg[this.r0]]))
                              {
                                 bt_half[this.r0] = true;
                              }
                              else
                              {
                                 bt_half[this.r0] = false;
                              }
                              bt_home_danger = true;
                              break;
                           }
                           if(this.reg_total_enemy_q > 0 && this.order_i == bt_at_order[this.r0])
                           {
                              bt_wp[this.r0] = 100 + this.reg_i;
                              bt_tr[this.r0] = this.reg_i;
                              this.gos_i = this.reg_i;
                              this.tempreg = region[this.reg_i] as Bg_region;
                              tempX = this.tempreg.mx;
                              tempZ = this.tempreg.mz;
                              this.tempR = this.GetRegionFromPoint(tempX,tempZ);
                              this.command_i = ObjH.cmd_GoThereThenFree;
                              bt_cn[this.r0] = 0;
                              break;
                           }
                           if(this.reg_total_enemy_q > bt_q[this.r0] / (this.reg_with_human ? 2 : 0.7) && this.order_i <= 1)
                           {
                              bt_wp[this.r0] = 100 + this.reg_i;
                              bt_tr[this.r0] = this.reg_i;
                              this.gos_i = this.reg_i;
                              this.tempreg = region[this.reg_i] as Bg_region;
                              tempX = this.tempreg.mx;
                              tempZ = this.tempreg.mz;
                              this.tempR = this.GetRegionFromPoint(tempX,tempZ);
                              this.command_i = ObjH.cmd_GoThereThenFree;
                              bt_cn[this.r0] = 0;
                              if(!bt_with_human[this.tg_i] && this.reg_with_human)
                              {
                                 bt_half[this.r0] = false;
                              }
                              else if(Global.smart_defense)
                              {
                                 if((bt_castle_obj[this.r0] as ObjI).dura > (bt_castle_obj[this.tg_i] as ObjI).dura * 0.9)
                                 {
                                    bt_half[this.r0] = true;
                                 }
                              }
                              break;
                           }
                           if(this.reg_total_enemy_q > bt_q[this.r0] / (this.reg_with_human ? 2 : 0.7) && this.order_i < bt_at_order[this.r0] && !(bt_at_path_end[this.r0] && this.order_i > 1))
                           {
                              bt_wp[this.r0] = 100 + this.reg_i;
                              bt_tr[this.r0] = this.reg_i;
                              this.gos_i = this.reg_i;
                              this.tempreg = region[this.reg_i] as Bg_region;
                              tempX = this.tempreg.mx;
                              tempZ = this.tempreg.mz;
                              this.tempR = this.GetRegionFromPoint(tempX,tempZ);
                              this.command_i = ObjH.cmd_GoThereThenFree;
                              bt_cn[this.r0] = 0;
                              if(Global.smart_defense)
                              {
                                 bt_half[this.r0] = true;
                              }
                              break;
                           }
                           if(this.reg_total_enemy_q > 0 && this.order_i > bt_at_order[this.r0] && bt_cn[this.r0] < 40)
                           {
                              if(this.order_i > bt_at_order[this.r0] + 1)
                              {
                                 this.gos_i = this.reg_i;
                                 bt_wp[this.r0] = ta.wait_pt[ta.invade_order[this.tg_i][bt_at_order[this.r0] + 2]];
                                 bt_tr[this.r0] = ta.invade_order[this.tg_i][bt_at_order[this.r0] + 1];
                                 this.tempKP = keypoint[bt_wp[this.r0]] as Bg_keypoint;
                                 tempX = this.tempKP.x;
                                 tempZ = this.tempKP.z;
                                 this.tempR = this.GetRegionFromPoint(tempX,tempZ);
                                 this.command_i = ObjH.cmd_GoThere;
                                 if(bt_exist[this.tg_i])
                                 {
                                    bt_cn[this.r0] = 0;
                                 }
                                 if(bt_out_of_path && !bt_with_human[this.tg_i])
                                 {
                                    bt_half[this.r0] = true;
                                 }
                                 else if(!bt_exist[this.tg_i])
                                 {
                                    bt_half[this.r0] = true;
                                 }
                                 else if(this.clock < 7920)
                                 {
                                    bt_half[this.r0] = false;
                                 }
                              }
                              else if(bt_q[this.r0] > this.reg_total_enemy_q / 1.3 && Global.diff <= 1 || bt_q[this.r0] > this.reg_total_enemy_q / 2 && Global.diff == 2 || bt_q[this.r0] > this.reg_total_enemy_q / 3 && Global.diff == 3 || !bt_exist[this.tg_i] || this.reg_total_enemy_q < 50 || this.clock < 1800)
                              {
                                 this.gos_i = this.reg_i;
                                 bt_wp[this.r0] = 100 + this.reg_i;
                                 bt_tr[this.r0] = this.reg_i;
                                 this.tempreg = region[this.reg_i] as Bg_region;
                                 tempX = this.tempreg.mx;
                                 tempZ = this.tempreg.mz;
                                 this.tempR = this.GetRegionFromPoint(tempX,tempZ);
                                 this.command_i = ObjH.cmd_GoThereThenFree;
                                 bt_cn[this.r0] = 0;
                              }
                              else if(this.order_i > bt_at_order[this.r0])
                              {
                                 this.gos_i = this.reg_i;
                                 bt_wp[this.r0] = ta.wait_pt[ta.invade_order[this.tg_i][bt_at_order[this.r0] + 1]];
                                 bt_tr[this.r0] = bt_at[this.r0];
                                 this.tempKP = keypoint[bt_wp[this.r0]] as Bg_keypoint;
                                 tempX = this.tempKP.x;
                                 tempZ = this.tempKP.z;
                                 this.tempR = this.GetRegionFromPoint(tempX,tempZ);
                                 this.command_i = ObjH.cmd_GoThere;
                                 if(bt_exist[this.tg_i])
                                 {
                                    bt_cn[this.r0] = 0;
                                 }
                                 if(bt_out_of_path && !bt_with_human[this.tg_i])
                                 {
                                    bt_half[this.r0] = true;
                                 }
                                 else if(!bt_exist[this.tg_i])
                                 {
                                    bt_half[this.r0] = true;
                                 }
                                 else if(this.clock < 7920)
                                 {
                                    bt_half[this.r0] = false;
                                 }
                              }
                              break;
                           }
                           ++this.order_i;
                        }
                        if(bt_com_no == 1 && bt_q[this.r0] > bt_q[0] * 0.5 && !bt_home_danger)
                        {
                           if(bt_q[this.r0] > bt_q[0] * 2)
                           {
                              this.command_i = ObjH.cmd_FreeMove;
                           }
                           bt_half[this.r0] = true;
                        }
                        if(bt_tr[this.r0] != bt_tr0[this.r0] && bt_tr[this.r0] != -1)
                        {
                           this.r1 = this.objZ.length - 1;
                           while(this.r1 >= 0)
                           {
                              this.ro = this.objZ[this.r1] as Obj;
                              if(this.ro.type == Spt.HUMAN && this.ro.bt_team == this.r0 && this.ro.con < 0 && (this.ro.ai != C._kneel || this.ro.ati != C._basic) && (this.ro.bt_troop != null || this.ro.cloneParent != null))
                              {
                                 if(this.ro.hp > 0)
                                 {
                                    bt_cn[this.r0] += this.ro.spt.soldierNumber + 15;
                                 }
                                 if(Boolean(bt_half[this.r0]) && (this.ro as ObjH).half_i == 1)
                                 {
                                    (this.ro as ObjH).goAI = ObjH.cmd_FreeMove;
                                 }
                                 else
                                 {
                                    (this.ro as ObjH).gox = tempX;
                                    (this.ro as ObjH).goz = tempZ;
                                    (this.ro as ObjH).gor = this.tempR;
                                    (this.ro as ObjH).gos = this.gos_i;
                                    (this.ro as ObjH).goAI = this.command_i;
                                 }
                              }
                              --this.r1;
                           }
                        }
                     }
                  }
                  ++this.r0;
               }
               this.oh1 = null;
            }
         }
         if(Global.vsMode || Global.battleMode)
         {
            if(this.storyEffect >= 7000 && this.storyEffect < 8000)
            {
               --this.storyEffect;
               if(this.storyEffect == 7000)
               {
                  bmp[7] = null;
                  this.storyEffect = 0;
               }
            }
            if(Global.vsMode && this.checkRuleC == 0)
            {
               this.checkrule_i = 0;
               while(this.checkrule_i < 4)
               {
                  this.teamNum[this.checkrule_i] = 0;
                  this.teamReserved[this.checkrule_i] = 0;
                  teamHasHuman[this.checkrule_i] = false;
                  this.teamHasHero[this.checkrule_i] = false;
                  ++this.checkrule_i;
               }
               this.r0 = this.obj.length - 1;
               while(this.r0 >= 0)
               {
                  this.ro = this.obj[this.r0] as Obj;
                  if(this.ro.type == Spt.HUMAN && this.ro.team >= 0 && this.ro.hp > 0 && this.ro.cloneParent == null)
                  {
                     ++this.teamNum[this.ro.team];
                     if(!this.ro.isSoldier)
                     {
                        this.teamHasHero[this.ro.team] = true;
                     }
                  }
                  --this.r0;
               }
               this.checkrule_i = 0;
               while(this.checkrule_i < Global.manlist.length)
               {
                  this.ml = Global.manlist[this.checkrule_i] as ManList;
                  if(this.ml.exist && this.ml.reserved_remain > 0)
                  {
                     this.teamReserved[this.ml.team] += this.ml.reserved_remain;
                  }
                  if(this.ml.exist && this.ml.con >= 0 && this.ml.team >= 0)
                  {
                     teamHasHuman[this.ml.team] = true;
                  }
                  ++this.checkrule_i;
               }
            }
            if(this.winWaitC == 0)
            {
               if(this.checkRuleC == 0)
               {
                  this.winTeam = -2;
                  this.winMan = "";
                  if(Global.vsMode)
                  {
                     this.r0 = this.obj.length - 1;
                     while(this.r0 >= 0)
                     {
                        this.ro = this.obj[this.r0] as Obj;
                        if(this.ro.type == Spt.HUMAN && this.ro.hp > 0)
                        {
                           if(this.winTeam == -2)
                           {
                              this.winTeam = this.ro.team;
                           }
                           else if(this.winTeam == -1 || this.winTeam != this.ro.team)
                           {
                              this.winTeam = -3;
                              break;
                           }
                        }
                        --this.r0;
                     }
                     if(this.objComputerBackup.length > 0 && (this.winTeam == 0 || this.winTeam == -2))
                     {
                        this.winTeam = -3;
                     }
                     if(this.mliOurBackup.length > 0 && (this.winTeam > 0 || this.winTeam == -2))
                     {
                        this.winTeam = -3;
                     }
                  }
                  else if(Global.battleMode)
                  {
                     if(this.winTeam == -2 && Boolean(World.bt_lose[0]))
                     {
                        this.winTeam = 1;
                     }
                     else
                     {
                        this.r0 = 0;
                        while(this.r0 < Global.battleTeamNo)
                        {
                           this.ro = bt_castle_obj[this.r0] as Obj;
                           if((this.ro as ObjI).dura0 > 0)
                           {
                              if(this.winTeam == -2)
                              {
                                 this.winTeam = this.ro.team;
                              }
                              else if(this.winTeam == -1 || this.winTeam != this.ro.team)
                              {
                                 this.winTeam = -3;
                                 break;
                              }
                           }
                           ++this.r0;
                        }
                     }
                  }
                  if(this.winTeam == -2)
                  {
                     this.winWaitC = 1;
                     this.endMessage = Global.GetWord("GameOver");
                  }
                  else if(this.winTeam != -3)
                  {
                     this.winWaitC = 1;
                     if(this.winTeam == 0)
                     {
                        this.endMessage = Global.GetWord("WinStage");
                     }
                     else
                     {
                        this.endMessage = Global.GetWord("GameOver");
                     }
                  }
                  if(this.winWaitC == 1)
                  {
                     if(this.winTeam == 0)
                     {
                        if(Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_mission)
                        {
                           (G.sfx[G.sfxGameWinBoss] as Sfx).Play(Global.soundVol,0);
                           G.PlayBGM("off");
                        }
                        else
                        {
                           (G.sfx[G.sfxGameWin] as Sfx).Play(Global.soundVol,0);
                        }
                     }
                     else
                     {
                        (G.sfx[G.sfxGameEnd] as Sfx).Play(Global.soundVol,0);
                     }
                     if(G.bgm_soundChannel != null && G.bgm_soundTransform != null && Global.soundVol / 5 < Global.musicVol)
                     {
                        G.bgm_soundTransform.volume = Global.soundVol / 5;
                        G.bgm_soundChannel.soundTransform = G.bgm_soundTransform;
                     }
                  }
               }
            }
            else
            {
               if(this.winWaitC < 80)
               {
                  ++this.winWaitC;
               }
               if(Global.test_fast_finish_stage)
               {
                  this.winWaitC = 80;
               }
               if(this.winWaitC == 80)
               {
                  this.winWaitC = 81;
                  this.ClearKey();
                  Global.ac_waiting_uplev = true;
                  this.sentLevelUpMsg = true;
               }
            }
         }
         else if(Global.storyMode)
         {
            if(this.checkRuleC == 0)
            {
               this.teamNum[0] = 0;
               this.r0 = this.objZ.length - 1;
               while(this.r0 >= 0)
               {
                  this.soH = this.objZ[this.r0] as ObjH;
                  if(this.soH != null && this.soH.type == Spt.HUMAN && this.soH.team == 0 && this.soH.storyO != null && this.soH.storyO.toHire && (this.soH.ai != C._kneel || this.soH.ati != C._basic))
                  {
                     if(this.soH.horseLife >= 1 || this.soH.hp > 0)
                     {
                        if(this.soH.horseLife > 0)
                        {
                           this.teamNum[0] += this.soH.horseLife;
                        }
                        else
                        {
                           this.teamNum[0] += 1;
                        }
                     }
                  }
                  --this.r0;
               }
            }
            if(this.leftTarget >= this.left)
            {
               if(this.grpReserved_total_begin > 0)
               {
                  this.leftTarget2 = this.leftFrom + (this.leftTarget - this.leftFrom) * (this.grpReserved_total_begin * 1.33 - this.grpReserved_total) / (this.grpReserved_total_begin * 1.33);
               }
               else
               {
                  this.leftTarget2 = this.leftTarget;
               }
               if(!(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training) || this.sclX > this.left + 500)
               {
                  if(this.leftTarget2 > this.left + 7)
                  {
                     this.left += 7;
                  }
                  else
                  {
                     this.left = this.leftTarget2;
                  }
               }
            }
            else
            {
               if(this.grpReserved_total_begin > 0)
               {
                  this.leftTarget2 = this.leftFrom + (this.leftTarget - this.leftFrom) * (this.grpReserved_total_begin * 1.33 - this.grpReserved_total) / (this.grpReserved_total_begin * 1.33);
               }
               else
               {
                  this.leftTarget2 = this.leftTarget;
               }
               this.left = this.leftTarget2;
            }
            if(this.rightTarget <= this.right)
            {
               if(this.grpReserved_total_begin > 0)
               {
                  this.rightTarget2 = this.rightFrom + (this.rightTarget - this.rightFrom) * (this.grpReserved_total_begin * 1.33 - this.grpReserved_total) / (this.grpReserved_total_begin * 1.33);
               }
               else
               {
                  this.rightTarget2 = this.rightTarget;
               }
               if(this.rightTarget2 < this.right - 7)
               {
                  this.right -= 7;
               }
               else
               {
                  this.right = this.rightTarget2;
               }
            }
            else
            {
               if(this.grpReserved_total_begin > 0)
               {
                  this.rightTarget2 = this.rightFrom + (this.rightTarget - this.rightFrom) * (this.grpReserved_total_begin * 1.33 - this.grpReserved_total) / (this.grpReserved_total_begin * 1.33);
               }
               else
               {
                  this.rightTarget2 = this.rightTarget;
               }
               this.right = this.rightTarget2;
            }
            if(this.winWaitC == 0)
            {
               if(this.need_check_human)
               {
                  this.winWaitC = 1;
                  if(this.mliOurBackup.length > 0)
                  {
                     this.winWaitC = 0;
                  }
                  else
                  {
                     this.r0 = this.obj.length - 1;
                     while(this.r0 >= 0)
                     {
                        this.ro = this.obj[this.r0] as Obj;
                        if(this.ro.type == Spt.HUMAN && this.ro.hp > 0 && this.ro.team == 0 && this.ro.con >= 0)
                        {
                           this.winWaitC = 0;
                           break;
                        }
                        --this.r0;
                     }
                  }
                  if(this.winWaitC == 1)
                  {
                     this.r0 = this.obj.length - 1;
                     while(this.r0 >= 0)
                     {
                        this.ro = this.obj[this.r0] as Obj;
                        if(this.ro.type == Spt.HUMAN && this.ro.hp > 0 && this.ro.team == 0 && this.ro.con < 0)
                        {
                           this.ro.hp = 0;
                           if(this.ro.ati != C._hurt || this.ro.ai != C._lie)
                           {
                              if((this.ro as ObjH).have_fall_action)
                              {
                                 this.ro.SetA(C._nor,C._hurt,C._fall1);
                              }
                           }
                           if(this.ro.vy > -30)
                           {
                              this.ro.vy = -30;
                           }
                        }
                        --this.r0;
                     }
                     this.endMessage = Global.GetWord("GameOverStage") + (Global.storyChosen_i + 1) + Global.GetWord("GameOverStage2") + "(" + (Global.diff == 3 ? Global.GetWord("easy_text") : (Global.diff == 2 ? Global.GetWord("normal_text") : (Global.diff == 1 ? Global.GetWord("hard_text") : Global.GetWord("crazy_text")))) + ") " + Global.GetWord("GameOver");
                     (G.sfx[G.sfxGameEnd] as Sfx).Play(Global.soundVol,0);
                     if(G.bgm_soundChannel != null && G.bgm_soundTransform != null && Global.soundVol / 5 < Global.musicVol)
                     {
                        G.bgm_soundTransform.volume = Global.soundVol / 5;
                        G.bgm_soundChannel.soundTransform = G.bgm_soundTransform;
                     }
                  }
                  this.need_check_human = false;
               }
            }
            else
            {
               if(this.winWaitC < 80)
               {
                  ++this.winWaitC;
               }
               if(this.winWaitC == 80)
               {
                  this.winWaitC = 81;
                  this.ClearKey();
                  Global.ac_waiting_uplev = true;
                  this.sentLevelUpMsg = true;
               }
            }
            if(this.storyEffect % 1000 > 0)
            {
               if(this.storyEffect > 10000)
               {
                  if(this.storyEffect < 11000)
                  {
                     --this.storyEffect;
                     if(Global.diff == 3)
                     {
                        if(this.storyEffect == 10200)
                        {
                           this.storyEffect = 10500;
                        }
                     }
                     else if(Global.diff == 2)
                     {
                        if(this.storyEffect == 10260)
                        {
                           this.storyEffect = 10500;
                        }
                     }
                     else if(this.storyEffect == 10290)
                     {
                        this.storyEffect = 10500;
                     }
                     if(this.storyEffect == 10499)
                     {
                        tempObj = null;
                        tempSpt = Global.sptHash["item"] as Spt;
                        (G.sfx[82] as Sfx).Play(Global.soundVol,0);
                        this.r1 = -1;
                        this.r0 = 0;
                        while(this.r0 < tempSpt.actionGroup.length)
                        {
                           if((tempSpt.actionGroup[this.r0] as ActionGroup).name.toUpperCase() == "AUTO_THUNDER")
                           {
                              this.r1 = this.r0;
                              break;
                           }
                           ++this.r0;
                        }
                        if(this.r1 != -1)
                        {
                           this.r0 = this.objZ.length - 1;
                           while(this.r0 >= 0)
                           {
                              this.ro = this.objZ[this.r0] as Obj;
                              if(this.ro is ObjH && this.ro.type == Spt.HUMAN && this.ro.team == 0)
                              {
                                 tempObj = this.AddObjI(this.r1,2,this.ro.x,this.ro.z,0,1 - this.ro.facing,-1);
                                 tempObj.con = -1;
                                 tempObj.team = tempObj.aTeam = 1;
                              }
                              --this.r0;
                           }
                        }
                     }
                  }
               }
               else
               {
                  if(this.storyWalk >= 0 && this.storyWalk % 1000 <= 30 || -this.storyWalk > 0 && -this.storyWalk % 1000 <= 30)
                  {
                     --this.storyEffect;
                     if(this.storyEffect == 0 || this.storyEffect == 2000 || this.storyEffect == 2100)
                     {
                        this.quickSkip = false;
                     }
                     if(this.storyEffect == 4000)
                     {
                        bmp[4] = null;
                     }
                     if(this.storyEffect == 6000)
                     {
                        bmp[6] = null;
                     }
                     if(this.storyEffect == 7000)
                     {
                        bmp[7] = null;
                     }
                     if(this.storyEffect == 2000 || this.storyEffect == 4000 || this.storyEffect == 5000 || this.storyEffect == 6000 || this.storyEffect == 7000 || this.storyEffect == 2100 || this.storyEffect == 3100)
                     {
                        this.storyEffect = 0;
                     }
                  }
                  if(this.drama_hit_a || this.drama_hit_g || this.quickSkip)
                  {
                     if(this.storyEffect > 4015 && this.storyEffect < 5000)
                     {
                        this.storyEffect = 4015;
                     }
                     else if(this.storyEffect % 100 > 9)
                     {
                        this.storyEffect -= 4;
                     }
                     else if(this.storyEffect % 100 > 0)
                     {
                        this.storyEffect = this.storyEffect - this.storyEffect % 100 + 1;
                     }
                  }
               }
            }
            if(this.enemy_exist)
            {
               if(this.goGoGo > 0)
               {
                  --this.goGoGo;
               }
               if(this.need_check_enemy)
               {
                  this.CheckEnemyAlive();
                  this.CheckBossEffect();
                  this.need_check_enemy = false;
               }
            }
            else if(this.storyWalk != 0)
            {
               if(this.goGoGo > 0)
               {
                  --this.goGoGo;
               }
               if(this.storyWalk > 0)
               {
                  --this.storyWalk;
               }
               else if(this.storyWalk < 0)
               {
                  ++this.storyWalk;
               }
               if(this.storyWalk == 1000 || this.storyWalk == -1000)
               {
                  this.storyWalk = 0;
               }
               if(this.storyWalk == 0)
               {
                  this.inputIgnored = false;
                  this.goGoGo = 0;
               }
            }
            else if(this.drama_hit_g)
            {
               while(Global.storyChosen.bar[this.bar_i] as StoryBar != null && ((Global.storyChosen.bar[this.bar_i] as StoryBar).drama == null || (Global.storyChosen.bar[this.bar_i] as StoryBar).drama.state != "end") && ((Global.storyChosen.bar[this.bar_i] as StoryBar).effect == null || (Global.storyChosen.bar[this.bar_i] as StoryBar).effect != "storyend" && (Global.storyChosen.bar[this.bar_i] as StoryBar).effect != "shutterClose" && (Global.storyChosen.bar[this.bar_i] as StoryBar).effect != "fadeToBlack"))
               {
                  if((Global.storyChosen.bar[this.bar_i] as StoryBar).bgm != null && (Global.music != (Global.storyChosen.bar[this.bar_i] as StoryBar).bgm || Global.musicC == null))
                  {
                  }
                  ++this.bar_i;
                  this.total_dragon = 0;
                  this.curBar = null;
               }
               this.drama_hit_g = false;
               this.actionPerforming = false;
               this.quickSkip = true;
               this.ff = true;
            }
            else if(this.actionPerforming)
            {
               if(this.actionI >= this.prevBar.drama.a.length)
               {
                  this.actionPerforming = false;
               }
               else
               {
                  this.dramaAction = this.prevBar.drama.a[this.actionI] as DramaAction;
                  if(this.dramaAction.a != null)
                  {
                     if(!this.assignDramaA)
                     {
                        this.assignDramaA = true;
                        this.drama_dai = 0;
                        while(this.drama_dai < this.dramaAction.a.length)
                        {
                           this.drama_dramaA = this.dramaAction.a[this.drama_dai] as DramaA;
                           if(this.drama_dramaA.id == "sfx")
                           {
                              if(this.actionPerforming)
                              {
                                 (G.sfx[new int(this.drama_dramaA.ac)] as Sfx).Play(Global.soundVol,0);
                              }
                           }
                           else
                           {
                              this.r0 = this.objZ.length - 1;
                              while(this.r0 >= 0)
                              {
                                 this.ro = this.objZ[this.r0] as Obj;
                                 if(this.ro.dramaId == this.drama_dramaA.id)
                                 {
                                    if(this.ro is ObjH)
                                    {
                                       this.ro.dramaA = this.drama_dramaA;
                                    }
                                    else if(this.ro is ObjI)
                                    {
                                       if(this.drama_dramaA.x != -1)
                                       {
                                          this.ro.x = this.drama_dramaA.x;
                                          this.ro.z = this.drama_dramaA.z;
                                          this.ro.y = this.drama_dramaA.y;
                                          (this.ro as ObjI).attachO2 = null;
                                       }
                                       if(this.drama_dramaA.f != -1)
                                       {
                                          this.ro.facing = this.drama_dramaA.f;
                                       }
                                       if(this.drama_dramaA.wac != null)
                                       {
                                          if(this.drama_dramaA.wac == "selfkill")
                                          {
                                             (this.ro as ObjI).dura = 0;
                                          }
                                          else
                                          {
                                             this.tempi = 0;
                                             while(this.tempi < this.objZ.length)
                                             {
                                                this.ro1 = this.objZ[this.tempi] as Obj;
                                                if(this.ro1.dramaId == this.drama_dramaA.wac)
                                                {
                                                   (this.ro as ObjI).attachO2 = this.ro1;
                                                   if(this.ro1.f.onGround)
                                                   {
                                                      (this.ro as ObjI).attachy = (this.ro as ObjI).y - (this.ro1.y - this.ro1.f.footY);
                                                   }
                                                   else
                                                   {
                                                      (this.ro as ObjI).attachy = (this.ro as ObjI).y - this.ro1.y;
                                                   }
                                                   (this.ro as ObjI).attachx = (this.ro as ObjI).x - this.ro1.x;
                                                   (this.ro as ObjI).attachz = (this.ro as ObjI).z - this.ro1.z;
                                                   break;
                                                }
                                                ++this.tempi;
                                             }
                                          }
                                       }
                                    }
                                 }
                                 --this.r0;
                              }
                           }
                           ++this.drama_dai;
                        }
                     }
                     this.drama_allDone = true;
                     this.r0 = this.obj.length - 1;
                     while(this.r0 >= 0)
                     {
                        this.ro = this.obj[this.r0] as Obj;
                        if(this.ro.dramaA != null)
                        {
                           this.drama_allDone = false;
                           break;
                        }
                        --this.r0;
                     }
                     if(this.drama_allDone)
                     {
                        ++this.actionI;
                        this.assignDramaA = false;
                     }
                  }
                  if(this.drama_hit_a)
                  {
                     if(this.dramaAction != null && this.dramaAction.t != null)
                     {
                        G.PlaySfx(G._sfx_bubble,0.6);
                        ++this.actionI;
                        this.assignDramaA = false;
                     }
                     else
                     {
                        this.ff = true;
                     }
                  }
               }
            }
            else if(this.storyEffect % 1000 == 0 || this.storyEffect >= 10000)
            {
               if(this.curBar == null)
               {
                  if(this.prevBar != null)
                  {
                     if(this.prevBar.obj != null)
                     {
                        ++this.passed_num_bar_with_enemy;
                     }
                  }
                  this.curBar = Global.storyChosen.bar[this.bar_i] as StoryBar;
                  if(this.bar_i == Global.storyChosen.bar.length - 2 && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training))
                  {
                     G.AddGameLog(Global.GetWord("Thisislastwave"));
                  }
                  if(!this.playingDrama)
                  {
                     this.inputIgnored = false;
                  }
                  else
                  {
                     this.inputIgnored = true;
                  }
                  if(this.curBar != null)
                  {
                     if(this.curBar.walk != null)
                     {
                        if(this.curBar.walk == "right")
                        {
                           this.storyWalk = 45;
                           this.goGoGo = this.storyWalk;
                           this.goGoGoLeft = false;
                           this.goGoGoRight = true;
                        }
                        else if(this.curBar.walk == "left")
                        {
                           this.storyWalk = -45;
                           this.goGoGo = -this.storyWalk;
                           this.goGoGoLeft = true;
                           this.goGoGoRight = false;
                        }
                        else if(this.curBar.walk == "down")
                        {
                           this.storyWalk = 1045;
                        }
                        else if(this.curBar.walk == "up")
                        {
                           this.storyWalk = -1045;
                        }
                     }
                     if(this.storyWalk != 0)
                     {
                        this.inputIgnored = true;
                     }
                     if(this.curBar.effect != null)
                     {
                        if(this.curBar.effect == "shutterOpen")
                        {
                           this.storyEffect = effectdur;
                           this.CheckCleanSptCache(this.bar_i);
                        }
                        else if(this.curBar.effect == "shutterClose")
                        {
                           this.storyEffect = 1000 + effectdur;
                           this.AutoGetPuppetPotion();
                        }
                        else if(this.curBar.effect == "fadeFromBlack")
                        {
                           this.storyEffect = 2000 + effectdur;
                           this.CheckCleanSptCache(this.bar_i);
                        }
                        else if(this.curBar.effect == "fadeToBlack")
                        {
                           this.storyEffect = 3000 + effectdur;
                           this.AutoGetPuppetPotion();
                        }
                        else if(this.curBar.effect == "fadeFromBlackFast")
                        {
                           this.storyEffect = 2100 + effectdurfast;
                           this.CheckCleanSptCache(this.bar_i);
                        }
                        else if(this.curBar.effect == "fadeToBlackFast")
                        {
                           this.storyEffect = 3100 + effectdurfast;
                           this.AutoGetPuppetPotion();
                        }
                        else if(this.curBar.effect == "showTitle" || this.curBar.effect == "showTitleYellow")
                        {
                           this.storyEffect = 4120;
                           this.inputIgnored = true;
                           if(this.curBar.effect == "showTitleYellow")
                           {
                              this.yellowEffect = true;
                           }
                        }
                        else if(this.curBar.effect == "clearCount")
                        {
                           this.storyEffect = 5125;
                        }
                        else if(this.curBar.effect == "blink")
                        {
                           this.storyEffect = 6025;
                        }
                        else if(this.curBar.effect == "cavalry_coming")
                        {
                           this.storyEffect = 7159;
                           blinktext = Global.GetWord("cavalry_coming");
                           blinkcolor = 16777215;
                           blinkhtml = false;
                        }
                        else if(this.curBar.effect == "curse_of_thunder")
                        {
                           this.storyEffect = 10500;
                        }
                        else if(this.curBar.effect == "storyend")
                        {
                           this.drama_hit_g = false;
                           this.ff = false;
                           (G.sfx[G.sfxGameWinBoss] as Sfx).Play(Global.soundVol,0);
                           if(G.bgm_soundChannel != null && G.bgm_soundTransform != null && Global.soundVol / 5 < Global.musicVol)
                           {
                              G.bgm_soundTransform.volume = Global.soundVol / 5;
                              G.bgm_soundChannel.soundTransform = G.bgm_soundTransform;
                           }
                           Global.ac_waiting_uplev = true;
                           this.sentLevelUpMsg = true;
                           this.winWaitC = 81;
                           this.winTeam = 0;
                        }
                     }
                     if(this.curBar.drama != null)
                     {
                        if(this.curBar.drama.state == "start" || this.curBar.drama.state == "start_and_kill_soldiers" || this.curBar.drama.state == "start_and_kill_soldiers_full_hp_hero_min_2_lives" || this.curBar.drama.state == "start_and_kill_soldiers_full_hp_hero" || this.curBar.drama.state == "start_and_kill_all_com_teammates" || this.curBar.drama.state == "start_full_hp" || this.curBar.drama.state == "start_add_half_hp")
                        {
                           this.ff = false;
                           this.quickSkip = false;
                           this.goGoGo = 0;
                           this.sclX = NotDefined;
                           this.playingDrama = true;
                           this.inputIgnored = true;
                           if(this.curBar.drama.state == "start_and_kill_soldiers" || this.curBar.drama.state == "start_and_kill_soldiers_full_hp_hero_min_2_lives" || this.curBar.drama.state == "start_and_kill_soldiers_full_hp_hero")
                           {
                              this.KillSoldiersObj();
                           }
                           if(this.curBar.drama.state == "start_and_kill_soldiers_full_hp_hero_min_2_lives")
                           {
                              this.Min_2_Lives();
                           }
                           if(this.curBar.drama.state == "start_and_kill_all_com_teammates")
                           {
                              this.KillAllComTeammatesObj();
                           }
                           if(this.curBar.drama.state == "start_full_hp" || this.curBar.drama.state == "start_and_kill_soldiers_full_hp_hero_min_2_lives" || this.curBar.drama.state == "start_and_kill_soldiers_full_hp_hero")
                           {
                              this.StartFullHp();
                           }
                           if(this.curBar.drama.state == "start_add_half_hp")
                           {
                              this.StartAddHalfHp();
                           }
                           this.BackupObj();
                           if(!Global.smoo_backuped)
                           {
                              Global.smoo_backuped = true;
                              Global.smoo_backup = Global.smoo;
                           }
                        }
                        else if(this.curBar.drama.state == "end")
                        {
                           this.drama_hit_g = false;
                           this.sclX = NotDefined;
                           this.playingDrama = false;
                           this.inputIgnored = false;
                           this.quickSkip = false;
                           this.yellowEffect = false;
                           this.RestoreBackupObj();
                           if(Global.smoo_backuped)
                           {
                              Global.smoo = Global.smoo_backup;
                              Global.smoo_backuped = false;
                           }
                        }
                        if(this.curBar.drama.o != null)
                        {
                           this.si = 0;
                           while(this.si < this.curBar.drama.o.length)
                           {
                              this.dramaObj = this.curBar.drama.o[this.si] as DramaObj;
                              this.AddDramaObj(this.dramaObj);
                              ++this.si;
                           }
                        }
                        if(this.curBar.drama.a != null)
                        {
                           this.actionPerforming = true;
                           this.actionI = 0;
                           this.dramaAction = this.curBar.drama.a[0] as DramaAction;
                           this.assignDramaA = false;
                        }
                     }
                  }
                  this.grpReserved[0] = this.grpReserved[1] = this.grpReserved[2] = this.grpReserved[3] = this.grpReserved[4] = this.grpReserved[5] = 0;
                  this.grpForBoss[0] = this.grpForBoss[1] = this.grpForBoss[2] = this.grpForBoss[3] = this.grpForBoss[4] = this.grpForBoss[5] = false;
                  this.grpAlive[0] = this.grpAlive[1] = this.grpAlive[2] = this.grpAlive[3] = this.grpAlive[4] = this.grpAlive[5] = false;
                  this.ClearStoryO();
               }
               if(this.curBar != null)
               {
                  ++this.bar_i;
                  this.total_dragon = 0;
                  if(this.curBar.bgm != null && (Global.music != this.curBar.bgm || Global.musicC == null))
                  {
                     G.PlayBGM(this.curBar.bgm);
                  }
                  if(this.curBar.bg != null)
                  {
                     this.SetBg(Global.bg[this.curBar.bg.bgId]);
                     this.r1 = this.objZ.length - 1;
                     while(this.r1 >= 0)
                     {
                        this.ro1 = this.objZ[this.r1] as Obj;
                        if(this.ro1.team == 0 && this.ro1.con != -2 && this.ro1.con != -3)
                        {
                           this.ro1.ix = this.ro1.x = this.curBar.bg.x;
                           this.ro1.iy = this.ro1.y = this.curBar.bg.y;
                           this.ro1.iz = this.ro1.z = this.curBar.bg.z;
                           this.ro1.facing = this.curBar.bg.facing;
                           if(this.ro1 is ObjH && this.ro1.type == Spt.HUMAN && this.ro1.storyO != null && this.ro1.storyO.toHire)
                           {
                              (this.ro1 as ObjH).goAI = ObjH.cmd_KeepClose;
                           }
                           if(this.con >= 0)
                           {
                              if(this.ro1.hp <= this.ro1.mHp * 0.25)
                              {
                                 this.ro1.hp = this.ro1.mHp * 0.25;
                              }
                              this.ro1.mp = this.ro1.mMp;
                              if(this.ro1.dieCounter > 0)
                              {
                                 this.ro1.dieCounter = 9999;
                              }
                           }
                        }
                        --this.r1;
                     }
                     this.r1 = this.objZ_backup.length - 1;
                     while(this.r1 >= 0)
                     {
                        this.ro1 = this.objZ_backup[this.r1] as Obj;
                        if(this.ro1.team == 0 && this.ro1.con != -2 && this.ro1.con != -3)
                        {
                           this.ro1.ix = this.ro1.x = this.curBar.bg.x;
                           this.ro1.iy = this.ro1.y = this.curBar.bg.y;
                           this.ro1.iz = this.ro1.z = this.curBar.bg.z;
                           this.ro1.facing = this.curBar.bg.facing;
                           if(this.ro1 is ObjH && this.ro1.type == Spt.HUMAN && this.ro1.storyO != null && this.ro1.storyO.toHire)
                           {
                              (this.ro1 as ObjH).goAI = ObjH.cmd_KeepClose;
                           }
                           if(this.con >= 0)
                           {
                              if(this.ro1.hp <= this.ro1.mHp * 0.25)
                              {
                                 this.ro1.hp = this.ro1.mHp * 0.25;
                              }
                              if(this.ro1.dieCounter > 0)
                              {
                                 this.ro1.dieCounter = 9999;
                              }
                           }
                        }
                        --this.r1;
                     }
                     this.sclX = NotDefined;
                     this.RemoveSubStageObj();
                  }
                  this.grpReserved_total = 0;
                  this.grpReserved_total_begin = 0;
                  if(this.curBar.obj != null)
                  {
                     this.si = 0;
                     while(this.si < this.curBar.obj.length)
                     {
                        this.storyObj = this.curBar.obj[this.si] as StoryObj;
                        if(this.storyObj.bossGrp != -1)
                        {
                           this.grpForBoss[this.storyObj.bossGrp] = true;
                        }
                        ++this.si;
                     }
                     this.si = 0;
                     while(this.si < this.curBar.obj.length)
                     {
                        this.storyObj = this.curBar.obj[this.si] as StoryObj;
                        if(!this.storyObj.toHire)
                        {
                           if(this.storyObj.ratio == null)
                           {
                              this.sn = 1;
                           }
                           else
                           {
                              this.sn = 0;
                              this.sj = 0;
                              while(this.sj < this.storyObj.ratio.length)
                              {
                                 this.sn += Math.floor((this.storyObj.ratio[this.sj] as Number) * this.human_num);
                                 ++this.sj;
                              }
                           }
                           this.grpReserved[this.storyObj.grp] = (this.grpReserved[this.storyObj.grp] as int) + (this.storyObj.times * this.sn - this.sn) * (Global.sptHash[this.storyObj.id[0]] as Spt).soldierQ;
                           this.sj = 0;
                           while(this.sj < this.sn)
                           {
                              this.AddStoryObj(this.storyObj);
                              ++this.sj;
                           }
                        }
                        else
                        {
                           if(this.storyObj.ratio == null)
                           {
                              this.sn = 1;
                           }
                           else
                           {
                              this.sn = 0;
                              this.sj = 0;
                              while(this.sj < this.storyObj.ratio.length)
                              {
                                 this.sn += Math.floor((this.storyObj.ratio[this.sj] as Number) * this.human_num);
                                 ++this.sj;
                              }
                           }
                           this.sj = 0;
                           while(this.sj < this.sn)
                           {
                              this.AddStoryObj(this.storyObj);
                              ++this.sj;
                           }
                        }
                        ++this.si;
                     }
                     this.enemy_exist = true;
                     this.CheckEnemyAlive();
                     this.grpReserved_total_begin = this.grpReserved_total;
                  }
                  if(this.curBar.left != -1234 && this.curBar.left < this.left - 960 && this.curBar.right != -1234 && this.curBar.right > this.right + 960)
                  {
                     this.bar_tl = this.left - this.curBar.left;
                     this.bar_tr = this.curBar.right - this.right;
                     if(this.bar_tr >= this.bar_tl)
                     {
                        this.goGoGo = this.goGoGoStart;
                        this.goGoGoLeft = true;
                        this.goGoGoRight = false;
                     }
                     else
                     {
                        this.goGoGo = this.goGoGoStart;
                        this.goGoGoLeft = true;
                        this.goGoGoRight = false;
                     }
                  }
                  else if(this.curBar.left != -1234 && this.curBar.left < this.left - 960)
                  {
                     this.goGoGo = this.goGoGoStart;
                     this.goGoGoLeft = true;
                     this.goGoGoRight = false;
                  }
                  else if(this.curBar.right != -1234 && this.curBar.right > this.right + 960)
                  {
                     this.goGoGo = this.goGoGoStart;
                     this.goGoGoLeft = false;
                     this.goGoGoRight = true;
                  }
                  if(this.curBar.left != -1234)
                  {
                     if(this.curBar.bg != null)
                     {
                        this.leftFrom = this.left = this.leftTarget = this.curBar.left;
                     }
                     else
                     {
                        this.leftFrom = this.left;
                        this.leftTarget = this.curBar.left;
                        if(this.playingDrama)
                        {
                           this.leftFrom = this.left = this.leftTarget;
                        }
                     }
                  }
                  if(this.curBar.right != -1234)
                  {
                     if(this.curBar.bg != null)
                     {
                        this.rightFrom = this.right = this.rightTarget = this.curBar.right;
                     }
                     else
                     {
                        this.rightFrom = this.right;
                        this.rightTarget = this.curBar.right;
                        if(this.playingDrama)
                        {
                           this.rightFrom = this.right = this.rightTarget;
                        }
                     }
                  }
                  if(this.curBar.bot != -1234)
                  {
                     this.boty2 = this.curBar.bot - 60;
                     this.bgh2 = this.curBar.bot;
                  }
                  this.prevBar = this.curBar;
                  this.curBar = null;
               }
            }
         }
         if(this.objZ.length > 1)
         {
            Global.SortOnIzDesc(this.objZ,0,this.objZ.length - 1);
         }
         this.r0 = this.objZ.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.objZ[this.r0] as Obj;
            if(this.ro.standOn == null && this.ro.standedBy != null)
            {
               this.SortStandedBy(this.ro.standedBy);
            }
            --this.r0;
         }
         if(!this.playingDrama)
         {
            ++this.fightclock;
         }
         ++this.clock;
         if(this.storyEffect == 0 && this.alertT != null)
         {
            this.AlertShift();
         }
         if(World.bt_ally_green >= 10 && Boolean(bt_exist[2]))
         {
            if(!bt_exist[1] && !bt_exist[3])
            {
               World.bt_ally_green = 0;
            }
            else if(World.bt_ally_green == 13)
            {
               World.bt_ally_green = 14;
               this.AlertPush(7165,Global.GetWord("greenask900"),16777215,true);
               G.AddGameLog(Global.GetWord("greenask900"));
            }
            else
            {
               this.tempi = 0;
               if(Boolean(bt_exist[1] && (bt_castle_obj[1] as ObjI).dura < (bt_castle_obj[1] as ObjI).duraFull * 0.6) && Boolean(!bt_exist[3]) || Boolean(bt_exist[3] && (bt_castle_obj[3] as ObjI).dura < (bt_castle_obj[3] as ObjI).duraFull * 0.6) && Boolean(!bt_exist[1]))
               {
                  this.tempi = 1;
               }
               if(World.bt_ally_green == 12 && (World.bt_ally_time < this.clock - 3960 && World.bt_money[1] > 300 || this.tempi == 1) || World.bt_ally_green == 11 && this.tempi == 1 || World.bt_ally_green == 21 && this.tempi == 1 || World.bt_ally_green == 22 && this.tempi == 1)
               {
                  this.GreenTurn();
               }
            }
         }
         if(Global.playing_act <= 4 && Global.playing_mode == C.mode_duel)
         {
            this.ro2 = null;
            this.r0 = this.objZ.length - 1;
            while(this.r0 >= 0)
            {
               this.ro = this.objZ[this.r0] as Obj;
               if(this.ro.con >= 0)
               {
                  this.ro2 = this.ro;
                  break;
               }
               --this.r0;
            }
            if(this.ro2 != null)
            {
               if(Global.playing_act == 0)
               {
                  if(this.ro2.hp < this.ro2.mHp * 0.6 && World.hac < 1.1 || this.ro2.hp < this.ro2.mHp * 0.35 && World.hac < 1.2)
                  {
                     World.hac *= 1.15;
                     World.tac *= 1.15;
                     World.cat *= 0.7;
                     World.cah *= 0.7;
                  }
                  else if(this.ro2.hp < this.ro2.mHp * 0.15 && World.hac < 1.35)
                  {
                     World.hac *= 1.15;
                     World.tac *= 1.15;
                     World.cat *= 0.4;
                     World.cah *= 0.3;
                  }
                  else if(Global.playing_round <= 1 && (this.ro2.hp < this.ro2.mHp * 0.08 && World.cah > 0))
                  {
                     World.hac *= 1.15;
                     World.tac *= 1.15;
                     World.cat = 0;
                     World.cah = 0;
                  }
               }
               else if(Global.playing_act == 1)
               {
                  if(this.ro2.hp < this.ro2.mHp * 0.6 && World.hac < 1.1 || this.ro2.hp < this.ro2.mHp * 0.35 && World.hac < 1.2)
                  {
                     World.hac *= 1.1;
                     World.tac *= 1.1;
                     World.cat *= 0.9;
                     World.cah *= 0.9;
                  }
                  else if(this.ro2.hp < this.ro2.mHp * 0.15 && World.hac < 1.3)
                  {
                     World.hac *= 1.1;
                     World.tac *= 1.1;
                     World.cat *= 0.9;
                     World.cah *= 0.9;
                  }
               }
               else if(Global.playing_act == 2)
               {
                  if(this.ro2.hp < this.ro2.mHp * 0.6 && World.hac < 1.07 || this.ro2.hp < this.ro2.mHp * 0.35 && World.hac < 1.1)
                  {
                     World.hac *= 1.08;
                     World.tac *= 1.08;
                     World.cat *= 0.92;
                     World.cah *= 0.92;
                  }
                  else if(this.ro2.hp < this.ro2.mHp * 0.15 && World.hac < 1.2)
                  {
                     World.hac *= 1.08;
                     World.tac *= 1.08;
                     World.cat *= 0.92;
                     World.cah *= 0.92;
                  }
               }
               else if(Global.playing_act == 3)
               {
                  if(this.ro2.hp < this.ro2.mHp * 0.6 && World.hac < 1.05 || this.ro2.hp < this.ro2.mHp * 0.35 && World.hac < 1.1)
                  {
                     World.hac *= 1.06;
                     World.tac *= 1.06;
                     World.cat *= 0.95;
                     World.cah *= 0.95;
                  }
                  else if(this.ro2.hp < this.ro2.mHp * 0.15 && World.hac < 1.18)
                  {
                     World.hac *= 1.06;
                     World.tac *= 1.06;
                     World.cat *= 0.95;
                     World.cah *= 0.95;
                  }
               }
               else if(Global.playing_act == 4)
               {
                  if(this.ro2.hp < this.ro2.mHp * 0.6 && World.hac < 1.02 || this.ro2.hp < this.ro2.mHp * 0.35 && World.hac < 1.05)
                  {
                     World.hac *= 1.03;
                     World.tac *= 1.03;
                     World.cat *= 0.97;
                     World.cah *= 0.97;
                  }
                  else if(this.ro2.hp < this.ro2.mHp * 0.15 && World.hac < 1.08)
                  {
                     World.hac *= 1.03;
                     World.tac *= 1.03;
                     World.cat *= 0.97;
                     World.cah *= 0.97;
                  }
               }
               this.ro2 = null;
            }
         }
         if(this.clock % 1980 == 0 && Global.battleMode)
         {
            if(Global.card_timer <= 0)
            {
               if(Global.gamesetup_card == C.card_17)
               {
                  temps = Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s");
                  G.AddGameLog(temps);
                  this.AlertPush(7099,temps,16777215,true);
                  temps = null;
                  (G.sfx[G.sfxDizzy] as Sfx).Play(Global.soundVol,0);
                  this.r0 = this.objZ.length - 1;
                  while(this.r0 >= 0)
                  {
                     this.ro = this.objZ[this.r0] as Obj;
                     if(this.ro.type == Spt.HUMAN && this.ro.bt_team > 0 && World.bt_team[this.ro.bt_team] != 0)
                     {
                        this.ro.dizzy = -33 * 30;
                     }
                     --this.r0;
                  }
                  Global.card_timer = 33 * 60 * 4;
               }
               if(Global.gamesetup_card == C.card_18 && this.clock > 0 && this.clock % (1980 * 3) == 0 && Boolean(bt_exist[0]))
               {
                  World.bt_money[0] += 120;
                  (G.sfx[G.sfxMoney] as Sfx).Play(Global.soundVol,0);
                  temps = Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s");
                  G.AddGameLog(temps);
                  this.AlertPush(7099,temps,16777215,true);
                  temps = null;
                  Global.card_timer = 33 * 60 * 3;
               }
            }
            if(Global.enemy_up_ad > 0 && this.clock > 0 && this.clock % (1980 * Global.enemy_up_ad) == 0)
            {
               this.r0 = 0;
               while(this.r0 < Global.battleTeamNo)
               {
                  if(Boolean(World.bt_exist[this.r0]) && World.bt_team[this.r0] != 0)
                  {
                     World.bt_atk_def[this.r0] += 0.1;
                  }
                  ++this.r0;
               }
               this.AlertPush(7099,Global.GetWord("enemy_up_ad"),16777215,false);
               G.AddGameLog(Global.GetWord("enemy_up_ad"));
               if(this.last_hire_t != this.clock)
               {
                  (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
                  this.last_hire_t = this.clock;
               }
               World.showAD = World.showAD0;
            }
            if(Global.enemy_up_money > 0 && this.clock > 0 && this.clock % (1980 * Global.enemy_up_money) == 0)
            {
               this.r0 = 0;
               while(this.r0 < Global.battleTeamNo)
               {
                  if(Boolean(World.bt_exist[this.r0]) && World.bt_team[this.r0] != 0)
                  {
                     World.bt_money[this.r0] += 200;
                  }
                  ++this.r0;
               }
               (G.sfx[G.sfxMoney] as Sfx).Play(Global.soundVol,0);
               this.AlertPush(7099,Global.GetWord("enemy_up_money"),16777215,false);
               G.AddGameLog(Global.GetWord("enemy_up_money"));
            }
            if(Global.bt_tl - this.clock == 3960)
            {
               this.AlertPush(7099,Global.GetWord("2minshurry"),16777215,true);
            }
            if(Global.bt_tl - this.clock == 9900)
            {
               this.AlertPush(7099,Global.GetWord("5minshurry"),16777215,true);
            }
            if(this.clock == 11880 && Global.enemy_will_ally_at_middle)
            {
               if(Global.battleTeamNo == 3 && !bt_lose[1] && !bt_lose[2])
               {
                  this.AlertPush(7159,Global.GetWord("ally_soon3"),16777215,true);
               }
               else if(Global.battleTeamNo == 3 && !bt_lose[1] && !bt_lose[3])
               {
                  this.AlertPush(7159,Global.GetWord("ally_soon4"),16777215,true);
               }
            }
            else if(this.clock == 15840 && Global.enemy_will_ally_at_middle)
            {
               if(Global.battleTeamNo == 3 && !bt_lose[1] && !bt_lose[2])
               {
                  this.tempi = 2;
                  this.tempj = 1;
                  this.AlertPush(7159,Global.GetWord("ally_now3"),16777215,true);
                  G.AddGameLog(Global.GetWord("ally_now3"));
                  World.bt_team[this.tempi] = this.tempj;
                  this.r0 = this.objZ.length - 1;
                  while(this.r0 >= 0)
                  {
                     this.ro = this.objZ[this.r0] as Obj;
                     if(this.ro.team == this.tempi)
                     {
                        this.ro.team = this.tempj;
                     }
                     if(this.ro.aTeam == this.tempi)
                     {
                        this.ro.aTeam = this.tempj;
                     }
                     if(this.ro.rod != null && this.ro.rod.team == this.tempi)
                     {
                        this.ro.rod.team = this.tempj;
                     }
                     if(this.ro.rod != null && this.ro.rod.aTeam == this.tempi)
                     {
                        this.ro.rod.aTeam = this.tempj;
                     }
                     --this.r0;
                  }
                  if(this.last_hire_t != this.clock)
                  {
                     (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
                     this.last_hire_t = this.clock;
                  }
               }
               else if(Global.battleTeamNo == 3 && !bt_lose[1] && !bt_lose[3])
               {
                  this.tempi = 3;
                  this.tempj = 1;
                  this.AlertPush(7159,Global.GetWord("ally_now4"),16777215,true);
                  G.AddGameLog(Global.GetWord("ally_now4"));
                  World.bt_team[this.tempi] = this.tempj;
                  this.r0 = this.objZ.length - 1;
                  while(this.r0 >= 0)
                  {
                     this.ro = this.objZ[this.r0] as Obj;
                     if(this.ro.team == this.tempi)
                     {
                        this.ro.team = this.tempj;
                     }
                     if(this.ro.aTeam == this.tempi)
                     {
                        this.ro.aTeam = this.tempj;
                     }
                     if(this.ro.rod != null && this.ro.rod.team == this.tempi)
                     {
                        this.ro.rod.team = this.tempj;
                     }
                     if(this.ro.rod != null && this.ro.rod.aTeam == this.tempi)
                     {
                        this.ro.rod.aTeam = this.tempj;
                     }
                     --this.r0;
                  }
                  if(this.last_hire_t != this.clock)
                  {
                     (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
                     this.last_hire_t = this.clock;
                  }
               }
            }
         }
         this.FillKeys();
      }
      
      public function AddDramaObj(param1:DramaObj) : void
      {
         // method body index: 442 method index: 442
         var _loc2_:int = 0;
         if(param1.ite != null)
         {
            tempObj = null;
            tempSpt = Global.sptHash["item"] as Spt;
            _loc2_ = 0;
            while(_loc2_ < tempSpt.actionGroup.length)
            {
               if((tempSpt.actionGroup[_loc2_] as ActionGroup).name.toUpperCase() == param1.ite.toUpperCase())
               {
                  tempObj = this.AddObjI(_loc2_,2,param1.x,param1.z,param1.y,param1.f,-1);
                  tempObj.dramaId = param1.id;
                  tempObj.con = -3;
                  tempObj.team = tempObj.aTeam = param1.t;
                  break;
               }
               _loc2_++;
            }
            if(param1.att != null && tempObj != null)
            {
               this.tempi = 0;
               while(this.tempi < this.objZ.length)
               {
                  this.ro = this.objZ[this.tempi] as Obj;
                  if(this.ro.dramaId == param1.att)
                  {
                     tempObj.attachO2 = this.ro;
                     if(this.ro.f.onGround)
                     {
                        tempObj.attachy = tempObj.y - (this.ro.y - this.ro.f.footY);
                     }
                     else
                     {
                        tempObj.attachy = tempObj.y - this.ro.y;
                     }
                     tempObj.attachx = tempObj.x - this.ro.x;
                     tempObj.attachz = tempObj.z - this.ro.z;
                     break;
                  }
                  ++this.tempi;
               }
            }
            return;
         }
         if(Global.sptHash[param1.s] == null)
         {
            trace("Error! 20932427 Sprite: \'" + param1.s + "\' undefined.");
            return;
         }
         this.soH = this.CreateObjH(param1.s,param1.t,param1.c,-1,param1.x,param1.z,param1.f,"");
         this.soH.outerBound = true;
         this.soH.ix = this.soH.x = param1.x;
         this.soH.iz = this.soH.z = param1.z;
         this.soH.iy = this.soH.y = param1.y;
         this.soH.dramaId = param1.id;
         if(param1.a != null)
         {
            this.soH.SetApp(param1.a);
         }
         if(param1.rid != null)
         {
            this.tempi = 0;
            while(this.tempi < this.objZ.length)
            {
               this.ro = this.objZ[this.tempi] as Obj;
               if(this.ro.dramaId == param1.rid && this.ro.type == Spt.HORSE)
               {
                  this.soH.rid = this.ro as ObjH;
                  this.ro.rod = this.soH;
                  this.ro.team = this.soH.team;
                  this.soH.SetA(C._rid,C._basic,C._stand);
                  break;
               }
               ++this.tempi;
            }
         }
      }
      
      public function AddStoryObj(param1:StoryObj) : void
      {
         // method body index: 443 method index: 443
         if(param1.bossGrp != -1 && !this.grpAlive[param1.bossGrp])
         {
            return;
         }
         this.tempi = 0;
         while(this.tempi < param1.id.length)
         {
            if(Global.sptHash[param1.id[this.tempi]] == null)
            {
               trace("Error! 2093152 Sprite: \'" + param1.id[this.tempi] + "\' undefined.");
               return;
            }
            if(this.tempi == param1.id.length - 1)
            {
               this.tempID = param1.id[this.tempi];
               break;
            }
            this.found1 = false;
            this.tempj = this.objZ.length - 1;
            while(this.tempj >= 0)
            {
               this.ro1 = this.objZ[this.tempj] as Obj;
               if((Boolean(this.ro1.team == 0 || this.ro1.storyO != null && this.grpForBoss[this.ro1.storyO.grp])) && Boolean(this.ro1 is ObjH) && this.ro1.type == Spt.HUMAN)
               {
                  if(this.ro1.spt.id == param1.id[this.tempi])
                  {
                     this.found1 = true;
                     break;
                  }
               }
               --this.tempj;
            }
            if(!this.found1)
            {
               this.tempj = 0;
               while(this.tempj < Global.manlist.length)
               {
                  Global.tempManList = Global.manlist[this.tempj] as ManList;
                  if(Global.tempManList.exist && Global.tempManList.team == 0 && Global.tempManList.mlo != null && Global.tempManList.mlo.dieCounter == 0 && Global.tempManList.mlo.spt.id == param1.id[this.tempi])
                  {
                     this.found1 = true;
                     break;
                  }
                  ++this.tempj;
               }
            }
            if(!this.found1)
            {
               this.tempID = param1.id[this.tempi];
               break;
            }
            ++this.tempi;
         }
         if(this.objRecy.length > 0)
         {
            this.soH = this.objRecy[0] as ObjH;
            this.soH.SetSpt(Global.sptHash[this.tempID]);
            this.soH.recy = false;
            this.soH.deleted = false;
            this.objRecy.splice(0,1);
            this.obj.push(this.soH);
            this.soH.inObj = true;
            this.objZ.push(this.soH);
            this.soH.inObjZ = true;
            this.objHash[this.soH.id] = this.soH;
         }
         else
         {
            this.soH = this.CreateObjH(this.tempID,1,-1,-1,0,0,0,"");
         }
         this.soH.storyO = param1;
         this.soH.StoryObjReborn(true);
         this.grpAlive[param1.grp] = true;
      }
      
      public function CountHumanNum() : void
      {
         // method body index: 444 method index: 444
         this.human_num = 0;
         this.chn_i = this.objZ.length - 1;
         while(this.chn_i >= 0)
         {
            this.chn_objtemp = this.objZ[this.chn_i] as Obj;
            if(this.chn_objtemp.con >= 0 && this.chn_objtemp.hp > 0 && this.chn_objtemp.type == Spt.HUMAN)
            {
               ++this.human_num;
            }
            --this.chn_i;
         }
      }
      
      private function ImplementAttack(param1:Obj) : void
      {
         // method body index: 445 method index: 445
         this.attacker = param1;
         this.aList = this.attacker.aList;
         if(this.attacker.facing0 == 0)
         {
            if(this.aList.length > 1)
            {
               Global.AInfoSortOnX1(this.aList,0,this.aList.length - 1);
            }
         }
         else if(this.aList.length > 1)
         {
            Global.AInfoSortOnX2Desc(this.aList,0,this.aList.length - 1);
         }
         this.aForLen = this.aList.length;
         this.iai = 0;
         for(; this.iai < this.aForLen; ++this.iai)
         {
            this.ainfo = this.attacker.aList[this.iai] as AttackingInfo;
            if(this.attacker.aEnd && this.ainfo.a2 == -1)
            {
               return;
            }
            this.a1 = Global.attack[this.ainfo.a1];
            this.a2 = Global.attack[this.ainfo.a2];
            this.victim = this.ainfo.o;
            this.vhdr = this.victim.hdr;
            this.vrid = this.victim.rid;
            this.vcau = this.victim.cau;
            this.ahdr = this.attacker.hdr;
            this.sfxType = this.a1.type;
            if(!(this.a1.effect == Attack.effectAttackItemOnly && this.victim.ite_type != C._itemType_blast))
            {
               if(!(this.a1.effect == Attack.effectAttackNonBlastOnly && this.victim.ite_type == C._itemType_blast))
               {
                  if(!(this.a1.type == sfxTypeFireInfect && (this.attacker.fire <= 1 && this.attacker.type == Spt.HUMAN || this.victim.ati == C._hurt && (this.victim.ai == C._fall_fire || this.victim.ai == C._fall5 || this.victim.ai == C._fall6 || this.victim.ai == C._lie) || this.victim.type != Spt.HUMAN)))
                  {
                     if(!(this.a1.type == sfxTypeThunderInfect && (this.attacker.thunder <= 1 && this.attacker.type == Spt.HUMAN || this.victim.ati == C._hurt && (this.victim.ai == C._fall_thunder || this.victim.ai == C._fall5 || this.victim.ai == C._fall6 || this.victim.ai == C._lie) || this.victim.type != Spt.HUMAN)))
                     {
                        if(this.attacker.ite_type == C._itemType_blast && this.a2 != null && (this.a2.type == sfxTypeFireInfect || this.a2.type == sfxTypeThunderInfect) && this.victim.type == Spt.HUMAN)
                        {
                           this.a2 = null;
                        }
                        if(this.a1.effect == Attack.effectNormal || this.a1.effect == Attack.effectAttackToCatch && this.attacker.cat == null || this.a1.effect == Attack.effectAttackItemOnly || this.a1.effect == Attack.effectAttackNonBlastOnly)
                        {
                           this.evx = this.a1.vx / this.victim.weight;
                           this.evy = this.a1.vy / ((this.victim.weight + 1) / 2);
                           this.evz = this.a1.vz / this.victim.weight;
                           if(this.a1.dxMirror)
                           {
                              if(this.victim.ix > this.attacker.ix)
                              {
                                 this.aFacing = 0;
                              }
                              else
                              {
                                 this.aFacing = 1;
                              }
                           }
                           else if(this.attacker.facing0 == 0)
                           {
                              if(this.evx >= 0)
                              {
                                 this.aFacing = 0;
                              }
                              else
                              {
                                 this.aFacing = 1;
                              }
                           }
                           else if(this.evx >= 0)
                           {
                              this.aFacing = 1;
                           }
                           else
                           {
                              this.aFacing = 0;
                           }
                           if(this.victim.brkin0 > 0 && (this.a2 == null || this.a2.fall < fallSuperAtk) && (this.a2 == null || this.victim.f.fSpec != C._fSpec_no_aaa_breakhurt) && (this.a2 == null || this.attacker.x < this.victim.x + 400 && this.attacker.x > this.victim.x - 400) || this.a2 != null && this.a1.fall >= fallStrong && this.a1.brk > this.a2.brk && (this.victim.f.fSpec != C._fSpec_halfBrk || this.a1.fall >= fallSuperAtk) && (this.victim.f.fSpec != C._fSpec_no_aaa_breakhurt && this.attacker.x < this.victim.x + 400 && this.attacker.x > this.victim.x - 400))
                           {
                              this.victimG = 0;
                              if(this.victim.facing == this.aFacing)
                              {
                                 this.backAdd = 3;
                              }
                              else
                              {
                                 this.backAdd = 0;
                              }
                           }
                           else if(this.a2 != null)
                           {
                              this.victimG = 1;
                              if(this.victim.facing == this.aFacing)
                              {
                                 this.backAdd = 3;
                              }
                              else
                              {
                                 this.backAdd = 0;
                              }
                           }
                           else if(this.a1.dxMirror)
                           {
                              if(this.victim.g1 > this.victim.g0)
                              {
                                 this.victimG = this.victim.g1;
                              }
                              else
                              {
                                 this.victimG = this.victim.g0;
                              }
                              if(this.victim.facing == this.aFacing)
                              {
                                 this.backAdd = 3;
                              }
                              else
                              {
                                 this.backAdd = 0;
                              }
                           }
                           else if(this.victim.facing == this.aFacing)
                           {
                              this.backAdd = 3;
                              this.victimG = this.victim.g1;
                           }
                           else
                           {
                              this.backAdd = 0;
                              this.victimG = this.victim.g0;
                           }
                           if(this.victim.type == Spt.HUMAN && this.victim.ati == C._hurt)
                           {
                              if(this.victim.ai == C._lie)
                              {
                                 this.victimInLieAct = true;
                                 this.evx /= 2;
                                 this.evy /= 2;
                                 this.victimInFallAct = true;
                              }
                              else if(this.victim.ai >= C._fall1 && this.victim.ai <= C._fall_spin3 || this.victim.ai == C._fall_hit_wall)
                              {
                                 this.victimInLieAct = false;
                                 this.victimInFallAct = true;
                              }
                           }
                           else
                           {
                              this.victimInLieAct = false;
                              this.victimInFallAct = false;
                           }
                           if(this.attacker.type == Spt.ITEM)
                           {
                              if(this.attacker.ite_type == C._itemType_blast)
                              {
                                 this.ao = this.attacker as ObjI;
                                 this.vo = this.victim as ObjI;
                                 if(this.victim.ite_type == C._itemType_blast)
                                 {
                                    if(this.ao.blastBreak)
                                    {
                                       this.ao.dura -= this.vo.dura0 / 2;
                                    }
                                    if(this.vo.blastBreak)
                                    {
                                       this.vo.dura -= this.ao.dura0 / 2;
                                    }
                                    if(this.ao.dura <= 0 && this.vo.dura <= 0)
                                    {
                                       this.victim.x = this.attacker.x = (this.victim.x + this.attacker.x) / 2;
                                    }
                                 }
                                 else if(!this.attacker.aEnd && this.ao.blastBreak)
                                 {
                                    if(this.victim.weight >= 3)
                                    {
                                       if(this.a2 != null && this.a2.hp > this.ao.duraD * 3)
                                       {
                                          this.ao.dura -= this.a2.hp;
                                       }
                                       else
                                       {
                                          this.ao.dura -= this.ao.duraD * 3;
                                       }
                                    }
                                    else if(this.a2 != null && this.a2.hp > this.ao.duraD)
                                    {
                                       this.ao.dura -= this.a2.hp;
                                    }
                                    else
                                    {
                                       this.ao.dura -= this.ao.duraD;
                                    }
                                    if(this.ao.dura <= 0 && this.attacker.useAb || this.a2 != null && this.a2.fall >= fallSuperAtk)
                                    {
                                       if(this.a2 != null && this.ao.reboundable && this.victim.aOwner.type == Spt.HUMAN && (this.victim.brkin0 <= 0 || this.a2.fall >= fallSuperAtk))
                                       {
                                          this.ReboundBlast(this.ao,this.victim);
                                       }
                                       else
                                       {
                                          this.attacker.aEnd = true;
                                          if(this.victimG == 0 && this.victim.ite_type != C._itemType_blast)
                                          {
                                             this.ao.dura = 1;
                                          }
                                          else
                                          {
                                             this.ao.dura = 0;
                                          }
                                       }
                                    }
                                    else if(this.a1.brk >= brkNotGuardable)
                                    {
                                       this.victimG = 0;
                                    }
                                 }
                              }
                              else if(this.attacker.ite_type >= C._itemType_castle)
                              {
                                 this.attacker.aEnd = true;
                                 this.ao.dura = 0;
                              }
                              else
                              {
                                 (this.attacker as ObjI).dura -= this.a1.hp / 2;
                              }
                           }
                           if(this.victimG > 0)
                           {
                              this.sfxType = this.victim.sfxGuard;
                              if(this.evy > 0)
                              {
                                 this.evy = 0;
                              }
                           }
                           else if(this.a2 != null)
                           {
                           }
                           this.attacker.aedList.push(this.victim.id);
                           this.attacker.aedListT.push(this.clock);
                           if(this.victim.weight >= 3)
                           {
                              this.attacker.aedList.push(this.victim.id);
                              this.attacker.aedListT.push(this.clock);
                              this.attacker.aedList.push(this.victim.id);
                              this.attacker.aedListT.push(this.clock);
                           }
                           if(this.attacker.aedList.length >= this.attacker.f.attackMany)
                           {
                              this.attacker.aEnd = true;
                              if(this.attacker.ite_type == C._itemType_blast && this.attacker.useAb)
                              {
                                 if(this.victimG == 0 && this.victim.ite_type != C._itemType_blast)
                                 {
                                    (this.attacker as ObjI).dura = 1;
                                 }
                                 else
                                 {
                                    (this.attacker as ObjI).dura = 0;
                                 }
                              }
                           }
                           if(this.victim.classlevel - this.victim.fall > this.attacker.aOwner.classlevel && ((this.victim.ati == C._attack || this.victim.ati == C._custom) && this.victim.cat == null && this.sfxType < sfxTypeIce))
                           {
                              this.hero_victim_protect = true;
                           }
                           else
                           {
                              this.hero_victim_protect = false;
                           }
                           this.SetVictimCounters();
                           if(this.victim.invC == 0 || this.victim.hp == 0)
                           {
                              this.SetVictimVs();
                           }
                           if(this.attacker.a.special == C._spec_reboundVx)
                           {
                              if(this.victim.type == Spt.HUMAN)
                              {
                                 if(this.victim.x - this.victim.vx > this.attacker.x - this.attacker.vx && this.attacker.vx > 0 && !(this.attacker as ObjH).pR || this.victim.x - this.victim.vx < this.attacker.x - this.attacker.vx && this.attacker.vx < 0 && !(this.attacker as ObjH).pL)
                                 {
                                    this.attacker.vx = -this.attacker.vx;
                                 }
                              }
                              if(this.attacker.vx < -70 || this.attacker.vx > 70)
                              {
                                 this.attacker.vx /= 2;
                                 if(this.attacker.vy > -50)
                                 {
                                    this.attacker.vy = -50;
                                 }
                              }
                              else if(this.attacker.vx < -35 || this.attacker.vx > 35)
                              {
                                 this.attacker.vx /= 2;
                                 if(this.attacker.vy > -40)
                                 {
                                    this.attacker.vy = -40;
                                 }
                              }
                           }
                           if(this.victim.type == Spt.ITEM)
                           {
                              this.AttackItemVictim();
                           }
                           else if(this.victim.type == Spt.HUMAN)
                           {
                              if(this.victim.invC == 0 || this.victim.hp == 0)
                              {
                                 this.AttackHumanVictim();
                              }
                           }
                           else if(this.victim.type == Spt.HORSE)
                           {
                              this.AttackHorseVictim();
                           }
                           if(this.attacker.rid != null)
                           {
                              if(this.victim != this.attacker.cat && this.attacker.rid.selfStun < this.attacker.selfStun - 1)
                              {
                                 --this.attacker.selfStun;
                              }
                           }
                        }
                        else if(this.a1.effect == Attack.effectCanBePicked)
                        {
                           if(!(!(this.victim is ObjH) || this.victim.standOn == this.attacker || this.attacker as ObjI != null && (this.attacker as ObjI).repair > 0))
                           {
                              if(!(!(this.victim.con >= 0 || this.victim.rod != null && this.victim.rod.con >= 0) && this.attacker.ite_type == C._itemType_potion))
                              {
                                 if(!(this.attacker.sfxGuard == C._potion_HP && (this.victim.rod != null && this.victim.rod.hp == this.victim.rod.mHp || this.victim.rod == null && this.victim.hp == this.victim.mHp)))
                                 {
                                    if(this.victim.rod != null && this.victim.rod.con >= 0)
                                    {
                                       this.victim.rod.aList.push(new AttackingInfo(Global.atk_pick,this.attacker as ObjI,this.victim.rod.ix,this.victim.rod.ix,this.victim.rod.ix,this.victim.rod.iz,this.victim.rod.iy));
                                    }
                                    else
                                    {
                                       this.victim.aList.push(new AttackingInfo(Global.atk_pick,this.attacker as ObjI,this.victim.ix,this.victim.ix,this.victim.ix,this.victim.iz,this.victim.iy));
                                    }
                                 }
                              }
                           }
                        }
                        else if(this.a1.effect == Attack.effectCatch)
                        {
                           this.attackerH = this.attacker as ObjH;
                           this.victimH = this.victim as ObjH;
                           this.victimH.CheckIceBreak();
                           if((this.attackerH.catchAg.action[this.attackerH.ati] as Array)[this.attackerH.ai] == null)
                           {
                              this.attackerH.SetA(C._cat,C._basic,C._stand);
                           }
                           else
                           {
                              this.attackerH.SetA(C._cat,this.attackerH.ati,this.attackerH.ai);
                           }
                           this.victimH.stun = 2;
                           this.attackerH.selfStun = 2;
                           this.attackerH.o = 0;
                           this.victimH.o = 0;
                           if(this.victimH.have_fall_action)
                           {
                              this.attackerH.cat = this.victimH;
                              this.victimH.cau = this.attackerH;
                              this.victimH.fall = 0;
                              this.victimH.brkin = brkStart3;
                              this.victim.useAb = false;
                           }
                           this.PlaySfx(G.sfxCatch,this.victimH.ix,this.victimH.iy,this.victimH.iz,!this.attackerH.quiet || !this.victimH.quiet);
                        }
                        else if(this.a1.effect == Attack.effectRide)
                        {
                           this.attackerH = this.attacker as ObjH;
                           this.victimH = this.victim as ObjH;
                           if(this.attackerH.cat == null)
                           {
                              if(this.attackerH.vy > 5)
                              {
                                 this.attackerH.SetA(C._rid,C._basic,C._stand);
                              }
                              else
                              {
                                 this.attackerH.SetA(C._rid,C._basic,C._rid_get_on);
                              }
                           }
                           else
                           {
                              this.attackerH.SetA(C._rid,C._basic,C._basic_catch);
                           }
                           this.attackerH.o = 0;
                           this.victimH.o = 0;
                           this.victimH.facing = this.attacker.facing;
                           this.victimH.SetA(C._nor,C._hurt,C._getup);
                           this.attackerH.rid = this.victimH;
                           this.victimH.rod = this.attackerH;
                           this.victimH.str = this.attackerH.str;
                           this.victimH.team = this.attackerH.team;
                           this.victimH.aTeam = this.attackerH.team;
                           this.PlaySfx(G.sfxRun_stop,this.victimH.ix,this.victimH.iy,this.victimH.iz,!this.attackerH.quiet);
                        }
                        else if(this.a1.effect == Attack.effectPick)
                        {
                           this.attackerH = this.attacker as ObjH;
                           this.victimI = this.victim as ObjI;
                           if(!(this.victimI.hdr != null || this.attackerH.ite == this.victimI))
                           {
                              if(this.victimI.ite_type == C._itemType_potion)
                              {
                                 if(this.victimI.dura >= 1)
                                 {
                                    if(this.victimI.sfxBreak != -1)
                                    {
                                       this.PlaySfx(this.victimI.sfxBreak,this.victimI.x,this.victimI.y,this.victimI.z,true);
                                    }
                                    if(this.victimI.sfxGuard == C._potion_MP)
                                    {
                                       this.attackerH.mp = this.attackerH.mMp;
                                       if(this.attackerH.mpu < this.victimI.dura)
                                       {
                                          this.attackerH.mpu = this.victimI.dura;
                                       }
                                    }
                                    else if(this.victimI.sfxGuard == C._potion_HP)
                                    {
                                       if(this.victimI.dura > 25)
                                       {
                                          this.attackerH.hp += (this.victimI.dura - 25) * this.attackerH.mHpRed / 500;
                                          if(this.attackerH.hp > this.attacker.mHp)
                                          {
                                             this.attackerH.hp = this.attacker.mHp;
                                          }
                                          this.attackerH.hp_add += 25;
                                       }
                                       else
                                       {
                                          this.attackerH.hp_add += this.victimI.dura;
                                       }
                                    }
                                    else if(this.victimI.sfxGuard == C._potion_puppet)
                                    {
                                       this.GetPotionPuppet(this.victimI,this.attackerH.team);
                                    }
                                    else if(this.victimI.sfxGuard == C._potion_puppet_hp)
                                    {
                                       this.GetPotionPuppetHp(this.victimI,this.attackerH.team);
                                    }
                                    this.victimI.dura = 0;
                                    this.victimI.repair = 1;
                                 }
                              }
                              else
                              {
                                 this.attackerH.SetA(C._hea,C._basic,C._picked_item);
                                 if(this.attackerH.ite != null && this.attackerH.ite.hdr == this.attackerH)
                                 {
                                    this.attackerH.ite.hdr = null;
                                 }
                                 this.attackerH.ite = this.victimI;
                                 this.victimI.hdr = this.attackerH;
                                 this.victimI.str = this.attackerH.str;
                                 this.attackerH.brk = this.attackerH.brk0;
                                 this.attackerH.brkin = 0;
                                 this.PlaySfx(G.sfxCatch,this.victimI.ix,this.victimI.iy,this.victimI.iz);
                              }
                           }
                        }
                        else if(this.a1.effect == Attack.effectHeal)
                        {
                           this.attacker.aedList.push(this.victim.id);
                           this.attacker.aedListT.push(this.clock + 40);
                           if(this.a1.brk == 1)
                           {
                              if(this.victim != this.attacker.brkOwn)
                              {
                                 continue;
                              }
                           }
                           if(!(this.victim.team != this.attacker.team || this.victim.type != Spt.HUMAN))
                           {
                              this.tobje = this.AddObjT(magicF,this.victim.ix,this.victim.iz,this.victim.f.onGround ? -150 : this.victim.iy,0,1,magicBlend,magicZ);
                              this.tempf = this.a1.fall / 100 * this.victim.mHpRed;
                              this.tempk = this.a1.hp;
                              if(this.a1.brk == 1 && Boolean(teamHasHuman[this.victim.team]))
                              {
                                 this.tempk = this.a1.hp / 2;
                              }
                              if(this.victim.hp >= this.tempf)
                              {
                                 if(this.attacker.brkOwn.spt.id == "azrael")
                                 {
                                    if(teamHasHuman[this.victim.team])
                                    {
                                       if(this.victim.mp_add < 50)
                                       {
                                          this.victim.mp_add = 50;
                                       }
                                    }
                                    else if(this.victim.mp_add < 100)
                                    {
                                       this.victim.mp_add = 100;
                                    }
                                 }
                                 else if(this.victim.mp_add < 60 && this.victim == this.attacker.brkOwn)
                                 {
                                    if(this.victim.mp_add < 60)
                                    {
                                       this.victim.mp_add = 60;
                                    }
                                 }
                                 else if(this.victim.cloneParent == this.attacker.brkOwn)
                                 {
                                    if(this.victim.mp_add < 100)
                                    {
                                       this.victim.mp_add = 100;
                                    }
                                 }
                              }
                              else if(this.victim.hp >= this.tempf - this.victim.mHpRed * this.tempk / 500)
                              {
                                 this.tempj = this.tempf / this.victim.mHpRed * 500 - this.victim.hp / this.victim.mHpRed * 500 + 1;
                                 if(this.tempj > this.victim.hp_add)
                                 {
                                    this.victim.hp_add = this.tempj;
                                 }
                              }
                              else if(this.tempk > this.victim.hp_add)
                              {
                                 this.victim.hp_add = this.tempk;
                              }
                              if(this.attacker.brkOwn.spt.id == "vivian")
                              {
                                 if(this.victim.spt.id == "eason" || this.victim.spt.id == "eason0" || this.victim.spt.id == "eason2")
                                 {
                                    if(this.victim.mp_add < 100)
                                    {
                                       this.victim.mp_add = 100;
                                    }
                                 }
                              }
                           }
                        }
                        else if(this.a1.effect == Attack.effectBeHired)
                        {
                           if(!(this.victim.team != 0 || this.victim.con < 0 || this.attacker.aTeam == 0))
                           {
                              if(G.keyC_hide)
                              {
                                 G.keyC_hide = false;
                                 G.keyC_counter = 60;
                              }
                              this.attackerH = this.attacker as ObjH;
                              G.PlaySfx(G._sfx_hire,0.75);
                              this.attackerH.LabelBig = 40;
                              this.attackerH.tg = null;
                              this.attacker.team = this.attacker.aTeam = 0;
                              this.attacker.SetA(C._nor,C._basic,C._stand);
                              this.attacker.o = 0;
                              this.attackerH.listenAllHuman = true;
                              this.attackerH.goAI = ObjH.cmd_KeepClose;
                              this.attackerH.commanderObj = this.victim;
                              if(this.attacker.spt.hasHorse)
                              {
                                 if(this.objRecy.length > 0)
                                 {
                                    newHorse = this.objRecy[0] as ObjH;
                                    newHorse.Reset();
                                    newHorse.SetSpt(Global.sptHash["horse"]);
                                    newHorse.recy = false;
                                    newHorse.deleted = false;
                                    newHorse.displayName = "";
                                    newHorse.GenNameBitmap();
                                    this.objRecy.splice(0,1);
                                    this.obj.push(newHorse);
                                    newHorse.inObj = true;
                                    this.objZ.push(newHorse);
                                    newHorse.inObjZ = true;
                                    this.objHash[newHorse.id] = newHorse;
                                 }
                                 else
                                 {
                                    newHorse = this.CreateObjH("horse",-1,-1,-1,0,0,0,"");
                                 }
                                 newHorse.SetApp("a");
                                 this.attackerH.ownHorse = newHorse;
                                 newHorse.horseOwner = this.attackerH;
                                 newHorse.outerBound = true;
                                 newHorse.HorseRebornBeneathOwner();
                              }
                           }
                        }
                        else if(this.a1.effect == Attack.effectSinanCircle && this.iai < this.attacker.f.attackMany)
                        {
                           if(this.victim.float == 0 && this.victim.type == Spt.HUMAN)
                           {
                              (this.attacker as ObjI).dura -= (this.attacker as ObjI).duraD;
                              if((this.attacker as ObjI).dura < 0)
                              {
                                 (this.attacker as ObjI).dura = 0;
                              }
                              this.victim.float = 75;
                              if((this.victim as ObjH).have_fall_action)
                              {
                                 this.victim.ToActionFall(C._fall1);
                              }
                              this.victim.vx /= 3;
                              this.victim.vz /= 3;
                              if(this.victim.vy > -50)
                              {
                                 this.victim.vy = -50;
                              }
                              this.effStr = this.attacker.aOwner.str * this.attacker.aOwner.x_str / this.victim.x_def;
                              if(this.effStr > this.victim.str * 4)
                              {
                                 this.effStr = this.victim.str * 4 + (this.effStr - this.victim.str * 4) / 10;
                              }
                              else if(this.effStr < this.victim.str / 4)
                              {
                                 this.effStr = this.victim.str / 4 - (this.victim.str / 4 - this.effStr) / 10;
                              }
                              if(Global.battleMode && this.attacker.aOwner.bt_team >= 0 && this.victim.bt_team >= 0 && (this.victim.bt_troop == null || this.victim.bt_troop.troop_type == C._troopType_soldier))
                              {
                                 this.effStr = this.effStr * (World.bt_atk_def[this.attacker.aOwner.bt_team] as Number) / (World.bt_atk_def[this.victim.bt_team] as Number);
                              }
                              if(this.attacker.aOwner.con >= 0)
                              {
                                 this.effStr *= hac;
                              }
                              else if(this.attacker.aOwner.type == Spt.HUMAN && this.attacker.aOwner.con < 0 && this.victim.con < 0)
                              {
                                 this.effStr *= this.attacker.aOwner.team == 0 ? tac : cat;
                              }
                              else
                              {
                                 this.effStr *= cah;
                              }
                              if(this.victim.invC2 > 0)
                              {
                                 this.effStr = 0;
                              }
                              if(!Global.storyMode)
                              {
                                 if(this.victim.classlevel >= this.attacker.aOwner.classlevel + 900)
                                 {
                                    if(Global.diff <= 1 && !teamHasHuman[this.victim.team])
                                    {
                                       if(this.victim.hp < this.victim.mHp * 0.15)
                                       {
                                          this.hpDeducted = this.a1.hp * 0.44 * this.effStr;
                                       }
                                       else if(this.victim.hp < this.victim.mHp * 0.4)
                                       {
                                          this.hpDeducted = this.a1.hp * 0.6 * this.effStr;
                                       }
                                       else
                                       {
                                          this.hpDeducted = this.a1.hp * 0.8 * this.effStr;
                                       }
                                    }
                                    else
                                    {
                                       if(this.victim.hp < this.victim.mHp * 0.15)
                                       {
                                          this.hpDeducted = this.a1.hp * 0.6 * this.effStr;
                                       }
                                       if(this.victim.hp < this.victim.mHp * 0.4)
                                       {
                                          this.hpDeducted = this.a1.hp * 0.8 * this.effStr;
                                       }
                                       else
                                       {
                                          this.hpDeducted = this.a1.hp * this.effStr;
                                       }
                                    }
                                 }
                                 else if(Global.diff <= 1 && this.attacker.aOwner.classlevel >= this.victim.classlevel + 900 && !teamHasHuman[this.attacker.aOwner.team])
                                 {
                                    this.hpDeducted = this.a1.hp * 1.3 * this.effStr;
                                 }
                                 else
                                 {
                                    this.hpDeducted = this.a1.hp * this.effStr;
                                 }
                              }
                              else if(Global.storyMode)
                              {
                                 if(this.victim.team == 0 && this.victim.hp < this.victim.mHp * 0.3)
                                 {
                                    this.hpDeducted = this.a1.hp * (0.8 - Global.diff * 0.1) * this.effStr;
                                 }
                                 else
                                 {
                                    this.hpDeducted = this.a1.hp * this.effStr;
                                 }
                              }
                              if(!this.victim.isSoldier)
                              {
                                 if(this.victim.hsd > 1500)
                                 {
                                    this.hpDeducted = 0;
                                    this.victim.invC = -33 * 5;
                                    this.victim.float = 0;
                                    this.victim.stun = 0;
                                    this.victim.hsd = 0;
                                 }
                                 else if(this.victim.hsd > 450)
                                 {
                                    this.hpDeducted /= 8;
                                    this.victim.hsd += 500;
                                    this.victim.stun = 0;
                                 }
                                 else if(this.victim.hsd > 320)
                                 {
                                    this.hpDeducted /= 6;
                                    this.victim.hsd += 500;
                                    this.victim.stun = 0;
                                 }
                                 else if(this.victim.hsd > 220)
                                 {
                                    this.hpDeducted /= 4;
                                    this.victim.hsd += 500;
                                    this.victim.stun /= 2;
                                 }
                                 else if(this.victim.hsd > 120)
                                 {
                                    this.hpDeducted /= 2;
                                    this.victim.hsd += 300;
                                    this.victim.stun /= 2;
                                 }
                              }
                              if(this.victim.hp > 0)
                              {
                                 this.victim.hsd += this.a1.hp + 60;
                                 if(this.victim.type != Spt.HORSE)
                                 {
                                    this.victim.hp -= this.hpDeducted;
                                 }
                                 if(this.victim.type == Spt.HUMAN)
                                 {
                                    if(Global.has_drain_effect && this.attacker.aOwner.hp > 0)
                                    {
                                       if(this.victim.team == 0 && this.attacker.aOwner.team > 0)
                                       {
                                          if(Global.enemy_drain_blood)
                                          {
                                             this.attacker.aOwner.hp += this.attacker.aOwner.mHpRed / 500 * this.a1.hp / 2;
                                             if(this.attacker.aOwner.hp > this.attacker.aOwner.mHp)
                                             {
                                                this.attacker.aOwner.hp = this.attacker.aOwner.mHp;
                                             }
                                          }
                                          else if(Global.player_mp_lose_when_hit && this.victim.con >= 0)
                                          {
                                             this.victim.mp -= this.victim.mMp / 500 * this.a1.hp * 3;
                                             if(this.victim.mp < 0)
                                             {
                                                this.victim.mp = 0;
                                             }
                                          }
                                       }
                                       if(this.victim.team > 0 && this.attacker.aOwner.con >= 0)
                                       {
                                          if(Global.player_mp_stop_and_gain_by_attack)
                                          {
                                             this.attacker.aOwner.mp += this.attacker.aOwner.mMp / 500 * this.a1.hp;
                                             if(this.attacker.aOwner.mp > this.attacker.aOwner.mMp)
                                             {
                                                this.attacker.aOwner.mp = this.attacker.aOwner.mMp;
                                             }
                                          }
                                          else if(Global.player_hp_lose_if_no_hit_for_7s || Global.player_mp_stop_if_no_hit_for_7s || Global.player_mp_lose_if_no_hit_for_7s)
                                          {
                                             Global.time_count = 7 * 33;
                                          }
                                       }
                                       if(Global.gamesetup_card >= 0)
                                       {
                                          if(this.attacker.aOwner.con >= 0 && Global.card_counter > 0 && Global.gamesetup_card == C.card_6)
                                          {
                                             if(this.attacker.aOwner.invC > -33 * 30)
                                             {
                                                this.attacker.aOwner.invC = -33 * 30;
                                             }
                                             Global.card_counter = 0;
                                             Global.card_timer = -1;
                                             G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + this.attacker.aOwner.team) + Global.GetWordSN(this.attacker.aOwner.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                                          }
                                          if(this.attacker.aOwner.con >= 0 && Global.gamesetup_card == C.card_16)
                                          {
                                             this.attacker.aOwner.hp += this.attacker.aOwner.mHpRed / 500 * this.a1.hp / 4;
                                             if(this.attacker.aOwner.hp > this.attacker.aOwner.mHp)
                                             {
                                                this.attacker.aOwner.hp = this.attacker.aOwner.mHp;
                                             }
                                          }
                                       }
                                    }
                                 }
                                 if(this.attacker.aOwner.ml != null)
                                 {
                                    this.attacker.aOwner.ml.hpattack += this.a1.hp;
                                 }
                                 if(this.victim.hp <= 0)
                                 {
                                    if(this.attacker.aOwner.con >= 0 || this.victim.team == 0 || this.victim.storyO == null || !this.grpForBoss[this.victim.storyO.grp])
                                    {
                                       this.victim.hp = 0;
                                       this.victim.fall = fallUpLim;
                                       this.Killed(this.attacker.aOwner,this.victim);
                                    }
                                    else
                                    {
                                       this.victim.hp = 1;
                                       this.victim.outerBound = false;
                                       if(this.victimH != null && !this.victimH.lhw)
                                       {
                                          this.victimH.lhw = true;
                                          G.AddGameLog(Global.GetWord("boss") + Global.GetWord("font" + this.victim.team) + Global.GetWordSN(this.victim.spt.id) + Global.GetWord("fontc") + Global.GetWord("neardie"));
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
      }
      
      public function Killed(param1:Obj, param2:Obj) : void
      {
         // method body index: 446 method index: 446
         param2.invC = -100;
         if(param1.cloneParent != null)
         {
            param1 = param1.cloneParent;
         }
         if(param2.ml != null)
         {
            ++param2.ml.lost;
         }
         if(param2.type == Spt.HUMAN && param2.cloneParent == null)
         {
            if(!param2.isSoldier && Global.gamesetup_card == C.card_19 && param1.bt_team == 0 && param2.bt_team > 0 && bt_money[param1.bt_team] < bt_money[param2.bt_team])
            {
               G.AddGameLog("<font color=\'#ff77ff\'>" + (param1.isSoldier ? Global.GetWord(param1.spt.id) : Global.GetWordEn(param1.spt.id)) + Global.GetWord("stealing") + "</font>");
               bt_money[param1.bt_team] += 20;
               bt_money[param2.bt_team] -= 20;
               (G.sfx[G.sfxMoney] as Sfx).Play(Global.soundVol,0);
            }
            if(!param2.isSoldier && Global.pow[param2.spt.id] != null)
            {
               if(param2.team == 0)
               {
                  if(Global.playing_act == 0)
                  {
                     if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_vs)
                     {
                        World.hac *= 1.1;
                        World.tac *= 1.1;
                        World.cat *= 0.7;
                        World.cah *= 0.6;
                     }
                     else if(Global.playing_mode == C.mode_story && param2.con >= 0)
                     {
                        World.hac *= 1.1;
                        World.tac *= 1.1;
                        World.cat *= 0.85;
                        World.cah *= 0.5;
                     }
                     else if(Global.playing_mode == C.mode_battle)
                     {
                        World.hac *= 1.2;
                        World.tac *= 1.2;
                        World.cat *= 0.85;
                        World.cah *= 0.8;
                        if(World.hac > 3)
                        {
                           World.hac = 3;
                        }
                        if(World.tac > 3)
                        {
                           World.tac = 3;
                        }
                        if(World.cat < 0.65)
                        {
                           World.cat = 0.65;
                        }
                        if(World.cah < 0.5)
                        {
                           World.cah = 0.5;
                        }
                     }
                  }
                  else if(Global.playing_act <= 2)
                  {
                     if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_vs)
                     {
                        World.hac *= 1.1;
                        World.tac *= 1.1;
                        World.cat *= 0.8;
                        World.cah *= 0.75;
                     }
                     else if(Global.playing_mode == C.mode_story && param2.con >= 0)
                     {
                        World.hac *= 1.1;
                        World.tac *= 1.1;
                        World.cat *= 0.9;
                        World.cah *= 0.5;
                     }
                     else if(Global.playing_mode == C.mode_battle)
                     {
                        World.hac *= 1.05;
                        World.tac *= 1.05;
                        World.cat *= 0.95;
                        World.cah *= 0.9;
                        if(World.hac > 2)
                        {
                           World.hac = 2;
                        }
                        if(World.tac > 2)
                        {
                           World.tac = 2;
                        }
                        if(World.cat < 0.65)
                        {
                           World.cat = 0.65;
                        }
                        if(World.cah < 0.5)
                        {
                           World.cah = 0.5;
                        }
                     }
                  }
                  else if(Global.playing_act <= 4 || Global.playing_mode == C.mode_training)
                  {
                     if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_vs)
                     {
                        World.hac *= 1.05;
                        World.tac *= 1.05;
                        World.cat *= 0.95;
                        World.cah *= 0.95;
                     }
                     else if(Global.playing_mode == C.mode_story && param2.con >= 0)
                     {
                        World.hac *= 1.1;
                        World.tac *= 1.1;
                        World.cat *= 0.9;
                        World.cah *= 0.75;
                     }
                     else if(Global.playing_mode == C.mode_battle)
                     {
                        World.hac *= 1.015;
                        World.tac *= 1.015;
                        World.cat *= 0.98;
                        World.cah *= 0.97;
                        if(World.hac > 1.2)
                        {
                           World.hac = 1.2;
                        }
                        if(World.tac > 1.2)
                        {
                           World.tac = 1.2;
                        }
                        if(World.cat < 0.85)
                        {
                           World.cat = 0.85;
                        }
                        if(World.cah < 0.8)
                        {
                           World.cah = 0.8;
                        }
                     }
                  }
                  else if(Global.playing_act <= 5)
                  {
                     if(Global.playing_mode == C.mode_story && param2.con >= 0)
                     {
                        World.hac *= 1.05;
                        World.tac *= 1.05;
                        World.cat *= 0.95;
                        World.cah *= 0.83;
                     }
                  }
               }
               else if(param2.team != 0 && param1.team == 0)
               {
                  if(Global.playing_mode == C.mode_battle)
                  {
                     if(Global.playing_act == 0)
                     {
                        if(World.hac > 1.2)
                        {
                           World.hac /= 1.03;
                           World.tac /= 1.03;
                        }
                        World.cat /= 0.97;
                        World.cah /= 0.92;
                     }
                     else if(Global.playing_act <= 2)
                     {
                        if(World.hac > 1.15)
                        {
                           World.hac /= 1.025;
                           World.tac /= 1.025;
                        }
                        World.cat /= 0.985;
                        World.cah /= 0.97;
                     }
                     else if(Global.playing_act <= 4)
                     {
                        if(World.hac > 1.1)
                        {
                           World.hac /= 1.008;
                           World.tac /= 1.008;
                        }
                        World.cat /= 0.99;
                        World.cah /= 0.985;
                     }
                     if(World.cat > 1)
                     {
                        World.cat = 1;
                     }
                     if(World.cah > 1)
                     {
                        World.cah = 1;
                     }
                  }
               }
            }
            if(param1.ml != null)
            {
               if(Global.storyMode)
               {
                  if(!param2.isSoldier && param2.storyO != null && Boolean(this.grpForBoss[param2.storyO.grp]))
                  {
                     ++param1.ml.herokill;
                  }
                  else
                  {
                     ++param1.ml.soldierkill;
                  }
               }
               else
               {
                  if(param2.isSoldier)
                  {
                     ++param1.ml.soldierkill;
                  }
                  else
                  {
                     ++param1.ml.herokill;
                  }
                  if(Global.battleMode)
                  {
                     if((param1.ml.soldierkill + param1.ml.herokill) % 50 == 0 && param1.bt_troop != null)
                     {
                        ++param1.bt_troop.reserved;
                        if(param1.bt_troop.reserved > 29)
                        {
                           param1.bt_troop.reserved = 29;
                        }
                        if(param1.hp < param1.mHp - param1.mHpRed * 0.1)
                        {
                           param1.hp = param1.mHp - param1.mHpRed * 0.1;
                        }
                        if(param1.hp_add < 50)
                        {
                           param1.hp_add = 50;
                        }
                        if(param1.mpu < 18 * 33 && param1.mp_add < 200)
                        {
                           param1.mpu = 20 * 33;
                        }
                        if(param1.con >= 0)
                        {
                           World.bt_money[param1.bt_team] += 50;
                           if(this.last_hire_t != this.clock)
                           {
                              (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
                              this.last_hire_t = this.clock;
                           }
                           G.AddGameLog(Global.GetWord("killbonus0") + Global.GetWordEn(param1.spt.id) + Global.GetWord("killbonus1") + (param1.ml.soldierkill + param1.ml.herokill) + Global.GetWord("killbonus2"));
                        }
                        param1.invC = -60;
                        this.AddObjT(magicF,param1.ix,param1.iz,param1.f.onGround ? -150 : param1.iy,0,1,magicBlend,magicZ);
                        this.PlaySfx(G.sfxHeal,param1.ix,param1.iy,param1.iz,true);
                     }
                  }
               }
            }
            if(Global.battleMode)
            {
               if(param1.bt_team >= 0)
               {
                  ++World.bt_kill[param1.bt_team];
                  if(World.bt_kill[param1.bt_team] % 50 == 0 && World.bt_kill[param1.bt_team] <= 1000)
                  {
                     World.bt_atk_def[param1.bt_team] = (World.bt_atk_def[param1.bt_team] as Number) + 0.2;
                     World.bt_money[param1.bt_team] += 50;
                     G.AddGameLog("<font color=\'#" + (param1.bt_team == 0 ? "4f9bff" : (param1.bt_team == 1 ? "FF7777" : (param1.bt_team == 2 ? "99FF99" : "FFDD99"))) + "\'>" + Global.GetWord(param1.bt_team == Global.battleLocalTeam ? "_you_" : (Global.battleLocalTeam >= 0 && World.bt_team[param1.bt_team] == World.bt_team[Global.battleLocalTeam] ? "_ally_" : "_enemy_")) + "</font>" + Global.GetWord("teamkillbonus1") + World.bt_kill[param1.bt_team] + Global.GetWord("teamkillbonus2") + Global.GetWord("teamkillbonus3") + Math.round(100 * World.bt_atk_def[param1.bt_team] as Number) + Global.GetWord("teamkillbonus4"));
                     World.showAD = World.showAD0;
                     if(param1.bt_team == Global.battleLocalTeam)
                     {
                        if(this.last_hire_t != this.clock)
                        {
                           (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
                           this.last_hire_t = this.clock;
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function GetPotionPuppetHp(param1:ObjI, param2:int) : void
      {
         // method body index: 447 method index: 447
         this.gpph_i = this.objZ.length - 1;
         while(this.gpph_i >= 0)
         {
            this.gpph_oh = this.objZ[this.gpph_i] as ObjH;
            if(this.gpph_oh != null && this.gpph_oh.type == Spt.HUMAN && this.gpph_oh.team == param2 && this.gpph_oh.cloneParent == null && this.gpph_oh.con < 0)
            {
               if(this.gpph_oh.dieCounter == 0)
               {
                  if(param1.dura > 25)
                  {
                     this.gpph_oh.hp += (param1.dura - 25) * this.gpph_oh.mHpRed / 500;
                     if(this.gpph_oh.hp > this.gpph_oh.mHp)
                     {
                        this.gpph_oh.hp = this.gpph_oh.mHp;
                     }
                     this.gpph_oh.hp_add += 25;
                  }
                  else
                  {
                     this.gpph_oh.hp_add += param1.dura;
                  }
                  this.tobje = this.AddObjT(magicF,this.gpph_oh.ix,this.gpph_oh.iz,this.gpph_oh.f.onGround ? -150 : this.gpph_oh.iy,0,1,magicBlend,magicZ);
               }
               this.gpph_oh.GenNameBitmap();
            }
            --this.gpph_i;
         }
      }
      
      public function GetPotionPuppet(param1:ObjI, param2:int) : void
      {
         // method body index: 448 method index: 448
         this.gpp_i = this.objZ.length - 1;
         while(this.gpp_i >= 0)
         {
            this.gpp_oh = this.objZ[this.gpp_i] as ObjH;
            if(this.gpp_oh != null && this.gpp_oh.type == Spt.HUMAN && this.gpp_oh.team == param2 && this.gpp_oh.storyO != null && this.gpp_oh.storyO.toHire)
            {
               if(this.gpp_oh.horseLife == 0)
               {
                  this.gpp_oh.horseLife = 1;
               }
               if(param1 == null)
               {
                  ++this.gpp_oh.horseLife;
               }
               else
               {
                  this.gpp_oh.horseLife += param1.dura;
               }
               if(this.gpp_oh.horseLife > 30)
               {
                  this.gpp_oh.horseLife = 30;
                  this.gpp_oh.hp = this.gpp_oh.mHp;
                  this.tobje = this.AddObjT(magicF,this.gpp_oh.ix,this.gpp_oh.iz,this.gpp_oh.f.onGround ? -150 : this.gpp_oh.iy,0,1,magicBlend,magicZ);
               }
               else
               {
                  this.tobje = this.AddObjT(plusoneF,this.gpp_oh.ix,this.gpp_oh.iz,this.gpp_oh.f.onGround ? -150 : this.gpp_oh.iy,0,1,null,false);
               }
               this.gpp_oh.GenNameBitmap();
            }
            --this.gpp_i;
         }
      }
      
      public function PlusLifesAfterDead(param1:int) : void
      {
         // method body index: 449 method index: 449
         this.gpp_i = this.objZ.length - 1;
         while(this.gpp_i >= 0)
         {
            this.gpp_oh = this.objZ[this.gpp_i] as ObjH;
            if(this.gpp_oh != null && this.gpp_oh.type == Spt.HUMAN && this.gpp_oh.team == param1 && this.gpp_oh.storyO != null && this.gpp_oh.storyO.toHire)
            {
               if(this.gpp_oh.horseLife == 0)
               {
                  this.gpp_oh.horseLife = 1;
                  if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
                  {
                     if(this.gpp_oh.ix > this.sclX - 600)
                     {
                        this.gpp_oh.ix = this.sclX - 600;
                     }
                     if(this.gpp_oh.ix < this.left + 200)
                     {
                        this.gpp_oh.ix = this.left + 200;
                     }
                     this.gpp_oh.x = this.gpp_oh.ix;
                  }
               }
               if(this.gpp_oh.spt.isSoldier)
               {
                  this.gpp_oh.horseLife += 5;
               }
               else if(Global.pow[this.gpp_oh.spt.id] == null)
               {
                  this.gpp_oh.horseLife += 3;
               }
               else
               {
                  ++this.gpp_oh.horseLife;
               }
               if(this.gpp_oh.horseLife > 30)
               {
                  this.gpp_oh.horseLife = 30;
                  this.gpp_oh.hp = this.gpp_oh.mHp;
                  this.tobje = this.AddObjT(magicF,this.gpp_oh.ix,this.gpp_oh.iz,this.gpp_oh.f.onGround ? -150 : this.gpp_oh.iy,0,1,magicBlend,magicZ);
               }
               else if(this.gpp_oh.spt.isSoldier)
               {
                  this.tobje = this.AddObjT(plusfiveF,this.gpp_oh.ix,this.gpp_oh.iz,this.gpp_oh.f.onGround ? -150 : this.gpp_oh.iy,0,1,null,false);
               }
               else if(Global.pow[this.gpp_oh.spt.id] == null)
               {
                  this.tobje = this.AddObjT(plusthreeF,this.gpp_oh.ix,this.gpp_oh.iz,this.gpp_oh.f.onGround ? -150 : this.gpp_oh.iy,0,1,null,false);
               }
               else
               {
                  this.tobje = this.AddObjT(plusoneF,this.gpp_oh.ix,this.gpp_oh.iz,this.gpp_oh.f.onGround ? -150 : this.gpp_oh.iy,0,1,null,false);
               }
               this.gpp_oh.GenNameBitmap();
            }
            --this.gpp_i;
         }
      }
      
      private function SetVictimVs() : void
      {
         // method body index: 450 method index: 450
         if(this.victim.ite_type == C._itemType_blast || this.victim.type == Spt.HORSE)
         {
            return;
         }
         if(this.victim != this.attacker.standOn)
         {
            if(!(this.victim is ObjH) || (this.victim as ObjH).have_fall_action)
            {
               if(this.victimG == 0 && this.victim.fall >= fallhit3 || this.victim.y < this.victim.landY && (this.a2 == null || this.victim.vy < 0) && this.victim.cat == null)
               {
                  if(this.evy <= 0)
                  {
                     if(this.victim.vy > this.evy)
                     {
                        this.victim.vy = this.evy;
                     }
                  }
               }
               if(this.evy > 0)
               {
                  if(this.victim.vy < this.evy)
                  {
                     this.victim.vy = this.evy;
                  }
               }
            }
            if(this.attacker.rid == null)
            {
               if(this.victim.iz > this.attacker.iz + mirThes)
               {
                  if(this.victim.vz < this.evz)
                  {
                     this.victim.vz = this.evz;
                  }
               }
               else if(this.victim.iz < this.attacker.iz - mirThes)
               {
                  if(this.victim.vz > -this.evz)
                  {
                     this.victim.vz = -this.evz;
                  }
               }
            }
            else if(this.victim.iz > this.attacker.iz)
            {
               if(this.victim.vz < this.evz)
               {
                  this.victim.vz = this.evz;
               }
            }
            else if(this.victim.vz > -this.evz)
            {
               this.victim.vz = -this.evz;
            }
         }
         if(this.victimG > 0)
         {
            this.victim.lastGuard = this.clock;
            this.evy /= 1.5;
            this.evx /= 2;
         }
         if(this.victim is ObjH && !(this.victim as ObjH).have_fall_action && this.evy > 0)
         {
            this.evx /= 2;
         }
         if(this.a1.dxMirror)
         {
            if(this.victim.ix > this.attacker.ix + mirThes)
            {
               if(this.victim.vx < 0)
               {
                  this.victim.vx += this.evx;
               }
               else if(this.victim.vx < this.evx)
               {
                  this.victim.vx = this.evx;
               }
            }
            else if(this.victim.ix < this.attacker.ix - mirThes)
            {
               if(this.victim.vx > 0)
               {
                  this.victim.vx -= this.evx;
               }
               else if(this.victim.vx > -this.evx)
               {
                  this.victim.vx = -this.evx;
               }
            }
         }
         else
         {
            if(this.attacker.facing0 == 1)
            {
               this.evx = -this.evx;
            }
            if(this.evx > 0)
            {
               if(this.victim.vx < 0)
               {
                  this.victim.vx += this.evx;
               }
               else if(this.victim.vx < this.evx)
               {
                  this.victim.vx = this.evx;
               }
            }
            else if(this.victim.vx > 0)
            {
               this.victim.vx += this.evx;
            }
            else if(this.victim.vx > this.evx)
            {
               this.victim.vx = this.evx;
            }
         }
         if(this.vrid != null)
         {
            if(this.vrid.ati == C._basic && this.vrid.ai <= C._walk)
            {
               this.vrid.vx = this.victim.vx;
               this.vrid.vz = this.victim.vz;
            }
         }
      }
      
      private function SetVictimCounters() : void
      {
         // method body index: 451 method index: 451
         if(this.victim.type == Spt.ITEM)
         {
            this.victim.fall = 0;
            if(this.victim.team != this.attacker.aTeam)
            {
               if(this.victim.stun < this.a1.stun - 1)
               {
                  --this.a1.stun;
               }
               if(this.vhdr != null)
               {
                  this.vhdr.stun = this.victim.stun;
                  this.vhdr.brk += this.a1.brk;
               }
            }
            if(this.attacker.selfStun < this.a1.selfStun - 1)
            {
               --this.a1.selfStun;
            }
            if(this.victim.ite_type < C._itemType_castle)
            {
               this.victim.hp -= this.a1.hp;
            }
            if(this.victim.hp <= 0)
            {
               this.victim.hp = 0;
            }
         }
         else
         {
            if(this.victimG == 0)
            {
               if(this.a1.fall < noFallBeforeHit2 && this.victim.fall < fallhit2)
               {
                  if(this.hero_victim_protect)
                  {
                     this.victim.fall += this.a1.fall * 0.6;
                  }
                  else
                  {
                     this.victim.fall += this.a1.fall;
                  }
                  if(this.victim.fall > fallhit3)
                  {
                     this.victim.fall = fallhit3;
                  }
               }
               else if(this.hero_victim_protect)
               {
                  this.victim.fall += this.a1.fall * 0.6;
               }
               else
               {
                  this.victim.fall += this.a1.fall;
               }
               if(this.victim.stun < this.a1.stun - 1)
               {
                  --this.a1.stun;
               }
               this.effStr = this.attacker.aOwner.str * this.attacker.aOwner.x_str / this.victim.x_def;
               if(this.effStr > this.victim.str * 4)
               {
                  this.effStr = this.victim.str * 4 + (this.effStr - this.victim.str * 4) / 10;
               }
               else if(this.effStr < this.victim.str / 4)
               {
                  this.effStr = this.victim.str / 4 - (this.victim.str / 4 - this.effStr) / 10;
               }
               if(Global.battleMode && this.attacker.aOwner.bt_team >= 0 && this.victim.bt_team >= 0 && (this.victim.bt_troop == null || this.victim.bt_troop.troop_type == C._troopType_soldier))
               {
                  this.effStr = this.effStr * (World.bt_atk_def[this.attacker.aOwner.bt_team] as Number) / (World.bt_atk_def[this.victim.bt_team] as Number);
               }
               if(this.attacker.aOwner.con >= 0)
               {
                  this.effStr *= hac;
               }
               else if(this.attacker.aOwner.type == Spt.HUMAN && this.attacker.aOwner.con < 0 && this.victim.con < 0)
               {
                  this.effStr *= this.attacker.aOwner.team == 0 ? tac : cat;
               }
               else
               {
                  this.effStr *= cah;
               }
               if(this.victim.invC2 > 0)
               {
                  this.effStr = 0;
               }
               if(!Global.storyMode)
               {
                  if(this.victim.classlevel >= this.attacker.aOwner.classlevel + 900)
                  {
                     if(Global.diff <= 1 && !teamHasHuman[this.victim.team])
                     {
                        if(this.victim.hp < this.victim.mHp * 0.15)
                        {
                           this.hpDeducted = this.a1.hp * 0.44 * this.effStr;
                        }
                        else if(this.victim.hp < this.victim.mHp * 0.4)
                        {
                           this.hpDeducted = this.a1.hp * 0.6 * this.effStr;
                        }
                        else
                        {
                           this.hpDeducted = this.a1.hp * 0.8 * this.effStr;
                        }
                     }
                     else
                     {
                        if(this.victim.hp < this.victim.mHp * 0.15)
                        {
                           this.hpDeducted = this.a1.hp * 0.6 * this.effStr;
                        }
                        if(this.victim.hp < this.victim.mHp * 0.4)
                        {
                           this.hpDeducted = this.a1.hp * 0.8 * this.effStr;
                        }
                        else
                        {
                           this.hpDeducted = this.a1.hp * this.effStr;
                        }
                     }
                  }
                  else if(Global.diff <= 1 && this.attacker.aOwner.classlevel >= this.victim.classlevel + 900 && !teamHasHuman[this.attacker.aOwner.team])
                  {
                     this.hpDeducted = this.a1.hp * 1.3 * this.effStr;
                  }
                  else
                  {
                     this.hpDeducted = this.a1.hp * this.effStr;
                  }
               }
               else if(Global.storyMode)
               {
                  if(this.victim.team == 0 && this.victim.hp < this.victim.mHp * 0.3)
                  {
                     this.hpDeducted = this.a1.hp * (0.8 - Global.diff * 0.1) * this.effStr;
                  }
                  else
                  {
                     this.hpDeducted = this.a1.hp * this.effStr;
                  }
               }
               if(this.victim.con >= 0 || !Global.storyMode || this.victim.team == 0 && !this.victim.isSoldier)
               {
                  if(this.victim.hsd > 1500 && !this.victim.isSoldier)
                  {
                     this.hpDeducted = 0;
                     this.victim.invC = 60;
                     this.victim.stun = 0;
                     this.victim.hsd = 0;
                  }
                  else if(this.victim.hsd > 450)
                  {
                     this.hpDeducted /= 8;
                     this.victim.hsd += 200;
                     this.victim.stun = 0;
                  }
                  else if(this.victim.hsd > 320)
                  {
                     this.hpDeducted /= 6;
                     this.victim.hsd += 200;
                     this.victim.stun = 0;
                  }
                  else if(this.victim.hsd > 220)
                  {
                     this.hpDeducted /= 4;
                     this.victim.hsd += 140;
                     this.victim.stun /= 2;
                  }
                  else if(this.victim.hsd > 120)
                  {
                     this.hpDeducted /= 2;
                     this.victim.hsd += 140;
                     this.victim.stun /= 2;
                  }
               }
               if(this.victim.invC2 > 0)
               {
                  this.victim.stun = 0;
               }
               if(this.victim.hp > 0)
               {
                  this.victim.hsd += this.a1.hp;
                  if(this.victim.type != Spt.HORSE)
                  {
                     this.victim.hp -= this.hpDeducted;
                  }
                  if(this.victim.type == Spt.HUMAN)
                  {
                     if(this.sfxType == sfxTypeBat)
                     {
                        if(this.attacker != null && this.attacker.aOwner != null && this.attacker.aOwner.hp > 0)
                        {
                           this.attacker.aOwner.hp += this.attacker.aOwner.mHpRed / 500 * this.a1.hp / 2;
                           if(this.attacker.aOwner.hp > this.attacker.aOwner.mHp)
                           {
                              this.attacker.aOwner.hp = this.attacker.aOwner.mHp;
                           }
                        }
                     }
                     if(Global.has_drain_effect && this.attacker.aOwner.hp > 0)
                     {
                        if(this.victim.team == 0 && this.attacker.aOwner.team > 0)
                        {
                           if(Global.enemy_drain_blood)
                           {
                              this.attacker.aOwner.hp += this.attacker.aOwner.mHpRed / 500 * this.a1.hp / 2;
                              if(this.attacker.aOwner.hp > this.attacker.aOwner.mHp)
                              {
                                 this.attacker.aOwner.hp = this.attacker.aOwner.mHp;
                              }
                           }
                           else if(Global.player_mp_lose_when_hit && this.victim.con >= 0)
                           {
                              this.victim.mp -= this.victim.mMp / 500 * this.a1.hp * 3;
                              if(this.victim.mp < 0)
                              {
                                 this.victim.mp = 0;
                              }
                           }
                        }
                        if(this.victim.team > 0 && this.attacker.aOwner.con >= 0)
                        {
                           if(Global.player_mp_stop_and_gain_by_attack)
                           {
                              this.attacker.aOwner.mp += this.attacker.aOwner.mMp / 500 * this.a1.hp;
                              if(this.attacker.aOwner.mp > this.attacker.aOwner.mMp)
                              {
                                 this.attacker.aOwner.mp = this.attacker.aOwner.mMp;
                              }
                           }
                           else if(Global.player_hp_lose_if_no_hit_for_7s || Global.player_mp_stop_if_no_hit_for_7s || Global.player_mp_lose_if_no_hit_for_7s)
                           {
                              Global.time_count = 7 * 33;
                           }
                        }
                        if(Global.gamesetup_card >= 0)
                        {
                           if(this.attacker.aOwner.con >= 0 && Global.card_counter > 0 && Global.gamesetup_card == C.card_6)
                           {
                              if(this.attacker.aOwner.invC > -33 * 30)
                              {
                                 this.attacker.aOwner.invC = -33 * 30;
                              }
                              Global.card_counter = 0;
                              Global.card_timer = -1;
                              G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + this.attacker.aOwner.team) + Global.GetWordSN(this.attacker.aOwner.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                           }
                           if(this.attacker.aOwner.con >= 0 && Global.gamesetup_card == C.card_16)
                           {
                              this.attacker.aOwner.hp += this.attacker.aOwner.mHpRed / 500 * this.a1.hp / 5;
                              if(this.attacker.aOwner.hp > this.attacker.aOwner.mHp)
                              {
                                 this.attacker.aOwner.hp = this.attacker.aOwner.mHp;
                              }
                           }
                        }
                     }
                  }
                  if(this.attacker.aOwner.ml != null)
                  {
                     this.attacker.aOwner.ml.hpattack += this.a1.hp;
                  }
                  if(this.victim.hp <= 0)
                  {
                     if(this.attacker.aOwner.con >= 0 || this.victim.team == 0 || this.victim.storyO == null || !this.grpForBoss[this.victim.storyO.grp])
                     {
                        this.victim.hp = 0;
                        this.victim.fall = fallUpLim;
                        this.Killed(this.attacker.aOwner,this.victim);
                     }
                     else
                     {
                        this.victim.hp = 1;
                        this.victim.outerBound = false;
                        if(this.victimH != null && !this.victimH.lhw)
                        {
                           this.victimH.lhw = true;
                           G.AddGameLog(Global.GetWord("boss") + Global.GetWord("font" + this.victim.team) + Global.GetWordSN(this.victim.spt.id) + Global.GetWord("fontc") + Global.GetWord("neardie"));
                        }
                     }
                  }
               }
            }
            else if(this.a2 == null || this.a2.fall < fallSuperAtk)
            {
               this.brk_to_add = 0;
               this.stun_to_set = 0;
               if(this.victim.f.fSpec == C._fSpec_halfBrk || this.victim.f.fSpec == C._fSpec_no_aaa_breakhurt)
               {
                  if(this.victim.type == Spt.HUMAN)
                  {
                     if(this.attacker.ite_type == C._itemType_blast)
                     {
                        this.brk_to_add = this.a1.brk / 2;
                        this.stun_to_set = this.a1.stun / 2;
                     }
                     else
                     {
                        this.brk_to_add = this.a1.brk;
                        this.stun_to_set = this.a1.stun - 1;
                     }
                  }
                  else
                  {
                     this.stun_to_set = this.a1.stun / 2;
                  }
               }
               else if(this.victim.type == Spt.HUMAN || this.victim.type == Spt.HORSE)
               {
                  if(this.victim.ai == C._run && this.victim.ati == C._nor)
                  {
                     this.brk_to_add = this.a1.brk + 40;
                     this.stun_to_set = this.a1.stun + 2;
                  }
                  else if(this.victim.ai == C._walk && this.victim.ati == C._nor)
                  {
                     this.brk_to_add = this.a1.brk + 20;
                     this.stun_to_set = this.a1.stun + 1;
                  }
                  else
                  {
                     if(this.a2 != null)
                     {
                        if(this.victim.classlevel >= this.attacker.aOwner.classlevel + 900)
                        {
                           this.brk_to_add = 0;
                        }
                        else if(this.victim.classlevel >= this.attacker.aOwner.classlevel + 30)
                        {
                           this.brk_to_add = this.a1.brk / 2;
                        }
                        else
                        {
                           this.brk_to_add = this.a1.brk;
                        }
                     }
                     else
                     {
                        this.brk_to_add = this.a1.brk;
                     }
                     this.stun_to_set = this.a1.stun + 1;
                  }
               }
               else
               {
                  this.stun_to_set = this.a1.stun;
               }
               this.effStr = this.attacker.aOwner.str * this.attacker.aOwner.x_str / this.victim.x_def;
               if(this.effStr > this.victim.str * 4)
               {
                  this.effStr = this.victim.str * 4 + (this.effStr - this.victim.str * 4) / 10;
               }
               else if(this.effStr < this.victim.str / 4)
               {
                  this.effStr = this.victim.str / 4 - (this.victim.str / 4 - this.effStr) / 10;
               }
               if(Global.battleMode && this.attacker.aOwner.bt_team >= 0 && this.victim.bt_team >= 0 && (this.victim.bt_troop == null || this.victim.bt_troop.troop_type == C._troopType_soldier))
               {
                  this.effStr = this.effStr * (World.bt_atk_def[this.attacker.aOwner.bt_team] as Number) / (World.bt_atk_def[this.victim.bt_team] as Number);
               }
               if(this.attacker.aOwner.con >= 0)
               {
                  this.effStr *= hac;
               }
               else if(this.attacker.aOwner.type == Spt.HUMAN && this.attacker.aOwner.con < 0 && this.victim.con < 0)
               {
                  this.effStr *= this.attacker.aOwner.team == 0 ? tac : cat;
               }
               else
               {
                  this.effStr *= cah;
               }
               if(this.victim.invC2 > 0)
               {
                  this.effStr = 0;
               }
               this.hpDeducted = this.a1.hp * 0.1 * this.effStr;
               if(!(this.a2 != null && this.attacker.brkin0 > 0))
               {
                  this.victim.brk += this.brk_to_add;
                  if(this.victim.stun < this.stun_to_set)
                  {
                     this.victim.stun = this.stun_to_set;
                  }
               }
               if(this.victim.con >= 0 || !Global.storyMode || this.victim.team == 0 && !this.victim.isSoldier)
               {
                  if(this.victim.hsd > 1500 && !this.victim.isSoldier)
                  {
                     this.hpDeducted = 0;
                     this.victim.invC = 60;
                     this.victim.stun = 0;
                     this.victim.hsd = 0;
                  }
                  else if(this.victim.hsd > 450)
                  {
                     this.hpDeducted /= 8;
                     this.victim.hsd += 200;
                     this.victim.stun = 0;
                  }
                  else if(this.victim.hsd > 320)
                  {
                     this.hpDeducted /= 6;
                     this.victim.hsd += 200;
                     this.victim.stun = 0;
                  }
                  else if(this.victim.hsd > 220)
                  {
                     this.hpDeducted /= 4;
                     this.victim.hsd += 140;
                     this.victim.stun /= 2;
                  }
                  else if(this.victim.hsd > 120)
                  {
                     this.hpDeducted /= 2;
                     this.victim.hsd += 140;
                     this.victim.stun /= 2;
                  }
               }
               if(this.victim.hp > 0)
               {
                  this.victim.hsd += this.a1.hp * 0.1;
                  if(this.victim.type != Spt.HORSE)
                  {
                     this.victim.hp -= this.hpDeducted;
                  }
                  if(this.attacker.aOwner.ml != null)
                  {
                     this.attacker.aOwner.ml.hpattack += this.a1.hp * 0.1;
                  }
                  if(this.victim.hp <= 0)
                  {
                     if(this.attacker.aOwner.con >= 0 || this.victim.team == 0 || this.victim.storyO == null || !this.grpForBoss[this.victim.storyO.grp])
                     {
                        this.victim.hp = 0;
                        this.victim.fall = fallUpLim;
                        this.victim.brkin = brkStart;
                        this.victimG = 0;
                        this.Killed(this.attacker.aOwner,this.victim);
                     }
                     else
                     {
                        this.victim.hp = 1;
                        this.victim.outerBound = false;
                        if(this.victimH != null && !this.victimH.lhw)
                        {
                           this.victimH.lhw = true;
                           G.AddGameLog(Global.GetWord("boss") + Global.GetWord("font" + this.victim.team) + Global.GetWordSN(this.victim.spt.id) + Global.GetWord("fontc") + Global.GetWord("neardie"));
                        }
                     }
                  }
               }
            }
            else if(this.victim.stun < this.a1.stun - 1)
            {
               if(this.a1.fall >= fallSuperAtk)
               {
                  if(this.victim.stun < this.a1.stun + 1)
                  {
                     this.victim.stun = this.a1.stun + 1;
                  }
               }
               else
               {
                  this.victim.stun = this.a1.stun;
                  if(this.victim.stun > 2)
                  {
                     this.victim.stun = 2;
                  }
               }
            }
            if(this.attacker.ite_type != C._itemType_blast || this.attacker.aTeam != this.victim.team)
            {
               if(this.attacker.selfStun < this.a1.selfStun - 1)
               {
                  --this.a1.selfStun;
               }
            }
            if(this.victim.type == Spt.HUMAN)
            {
               if(this.victim.fall > fallUpLim)
               {
                  this.victim.fall = fallUpLim;
               }
               this.victim.dizzy += this.a1.dizzy;
               if(this.victim.cau == null)
               {
                  if(this.attacker.type == Spt.HUMAN && this.victim.brkin0 > 0 && (this.attacker.brkin0 == 0 || this.a2 == null))
                  {
                     if(this.attacker.selfStun > 0)
                     {
                        this.victim.stun = this.attacker.selfStun - 1;
                     }
                     else
                     {
                        this.attacker.selfStun = 1;
                        this.victim.stun = 0;
                     }
                  }
               }
            }
         }
         if(this.ahdr != null)
         {
            this.ahdr.selfStun = this.attacker.selfStun;
         }
      }
      
      private function AttackItemVictim() : void
      {
         // method body index: 452 method index: 452
         sfx_rand = Math.random();
         if(this.ainfo.hx != 0)
         {
            if(this.victimG != 0)
            {
               this.AddObjT(guardF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,1.2,guardBlend,guardZ,true);
            }
            else
            {
               this.AddObjT(hitF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,1.5,hitBlend,hitZ,true);
            }
            if(this.victim.sfxHurt != -1)
            {
               this.PlaySfx(this.victim.sfxHurt,this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet);
            }
         }
         if(this.victim.ite_type != C._itemType_blast)
         {
            if(this.victim.ite_type >= C._itemType_castle)
            {
               if(this.victim.x > this.attacker.aOwner.x - 2000 && this.victim.x < this.attacker.aOwner.x + 2000)
               {
                  (this.victim as ObjI).repair = 0;
                  if(this.victim.ite_type == C._itemType_castle && this.victim.bt_team == 0 && ((this.victim as ObjI).dura == (this.victim as ObjI).dura0 || (this.victim as ObjI).repair > 3960))
                  {
                     this.AlertPush(7099,Global.GetWord("castleattacked"),16777215,true);
                  }
               }
               if(this.victim.bt_team >= 0 && (this.attacker.aOwner.con >= 0 || this.attacker.cloneParent != null) && (this.victim.ite_type != C._itemType_gate && this.victim.ite_type != C._itemType_fence))
               {
                  (this.victim as ObjI).dura -= this.a1.hp / 2.5;
               }
               else
               {
                  (this.victim as ObjI).dura -= this.a1.hp;
               }
               if(this.victim.ite_type == C._itemType_castle)
               {
                  this.attacker.aOwner.invading = (this.victim as ObjI).bt_team;
                  this.attacker.aOwner.invadingClock = this.clock;
                  if((this.victim as ObjI).dura <= 0 && (this.victim as ObjI).bt_team == Global.battleLocalTeam && Global.playing_act == 0 && Global.playing_round <= 1)
                  {
                     (this.victim as ObjI).dura = 1;
                  }
               }
            }
            else
            {
               (this.victim as ObjI).dura -= this.a1.hp;
            }
            if((this.victim as ObjI).dura <= 0 && this.victim.ite_type >= C._itemType_castle && this.victim.mapC != -1 && this.victim.invC == 0)
            {
               if(this.victim.ite_type != C._itemType_castle && (this.victim as ObjI).bt_team >= 0)
               {
                  this.tempk = (this.victim as ObjI).bt_team;
                  if(!bt_lose[this.tempk] && bt_team[this.tempk] != 0)
                  {
                     if(bt_ambush[this.tempk])
                     {
                        this.tempi = (World.bt_ambush_troop[this.tempk] as Array)[0] as int;
                        if(this.clock > this.last_ambush + 3960 && (this.victim.x > (this.tempi % 100 - 5) / 100 * this.right && this.victim.x < (this.tempi % 100 + 5) / 100 * this.right && (this.tempi < 100 || this.tempi >= 100 && this.tempi < 200 && this.victim.z < this.boty2 / 2 || this.tempi > 200 && this.victim.z > this.boty2 / 2)))
                        {
                           bt_ambush[this.tempk] = false;
                           this.AmbushOut(this.tempk,false,this.victim.x,this.victim.z);
                        }
                     }
                  }
               }
               if(this.attacker.aOwner.bt_team >= 0 && this.attacker.aOwner.bt_team != this.victim.bt_team)
               {
                  this.victim.invC = 10;
                  if(this.victim.ite_type == C._itemType_castle)
                  {
                     if((this.victim as ObjI).bt_team >= 0)
                     {
                        if(World.bt_money[(this.victim as ObjI).bt_team] > 200 && this.attacker.aOwner.bt_team == 0)
                        {
                           this.tempi = 200;
                        }
                        else
                        {
                           this.tempi = World.bt_money[(this.victim as ObjI).bt_team];
                        }
                        World.bt_money[(this.victim as ObjI).bt_team] -= this.tempi;
                     }
                     else
                     {
                        this.tempi = 100;
                     }
                     if(this.attacker.aOwner.bt_team >= 0)
                     {
                        World.bt_money[this.attacker.aOwner.bt_team] += this.tempi;
                        if(this.attacker.aOwner.bt_team == 0)
                        {
                           (G.sfx[G.sfxMoney] as Sfx).Play(Global.soundVol,0);
                        }
                     }
                     temps = "<font color=\'#" + (this.attacker.aOwner.bt_team == 0 ? "4f9bff" : (this.attacker.aOwner.bt_team == 1 ? "FF7777" : (this.attacker.aOwner.bt_team == 2 ? "99FF99" : "FFDD99"))) + "\'>" + Global.GetWord(this.attacker.aOwner.bt_team == Global.battleLocalTeam ? "_you_" : (Global.battleLocalTeam >= 0 && World.bt_team[this.attacker.aOwner.bt_team] == World.bt_team[Global.battleLocalTeam] ? "_ally_" : "_enemy_")) + "</font>" + Global.GetWord("_destroyed_") + Global.GetWord("_s_castle_1") + "<font color=\'#" + (this.victim.bt_team == 0 ? "4f9bff" : (this.victim.bt_team == 1 ? "FF7777" : (this.victim.bt_team == 2 ? "99FF99" : "FFDD99"))) + "\'>" + Global.GetWord(this.victim.bt_team == Global.battleLocalTeam ? "_you_" : (Global.battleLocalTeam >= 0 && World.bt_team[this.victim.bt_team] == World.bt_team[Global.battleLocalTeam] ? "_ally_" : "_enemy_")) + "</font>" + Global.GetWord("_s_castle_2") + Global.GetWord("_stole_") + "<font color=\'#FFFF00\'>$" + this.tempi + "</font>.";
                     if(Global.enemy_die_join_remain)
                     {
                        this.tempi = this.victim.bt_team;
                        this.tempj = -1;
                        if(this.victim.bt_team == 1)
                        {
                           if(Boolean(World.bt_exist[2] && World.bt_exist[3]) && Boolean(World.bt_team[2] != 0) && World.bt_team[3] != 0)
                           {
                              if(Math.random() < 0.5)
                              {
                                 this.tempj = 2;
                              }
                              else
                              {
                                 this.tempj = 3;
                              }
                           }
                           else if(Boolean(World.bt_exist[2]) && World.bt_team[2] != 0)
                           {
                              this.tempj = 2;
                           }
                           else if(Boolean(World.bt_exist[3]) && World.bt_team[3] != 0)
                           {
                              this.tempj = 3;
                           }
                           if(Boolean(this.attacker.aOwner.bt_team > 0) && Boolean(World.bt_exist[this.attacker.aOwner.bt_team]) && World.bt_team[this.attacker.aOwner.bt_team] != 0)
                           {
                              this.tempj = this.attacker.aOwner.bt_team;
                           }
                        }
                        else if(this.victim.bt_team == 2)
                        {
                           if(Boolean(World.bt_exist[1] && World.bt_exist[3]) && Boolean(World.bt_team[1] != 0) && World.bt_team[2] != 0)
                           {
                              if(Math.random() < 0.5)
                              {
                                 this.tempj = 1;
                              }
                              else
                              {
                                 this.tempj = 3;
                              }
                           }
                           else if(Boolean(World.bt_exist[1]) && World.bt_team[1] != 0)
                           {
                              this.tempj = 1;
                           }
                           else if(Boolean(World.bt_exist[3]) && World.bt_team[3] != 0)
                           {
                              this.tempj = 3;
                           }
                           if(Boolean(this.attacker.aOwner.bt_team > 0) && Boolean(World.bt_exist[this.attacker.aOwner.bt_team]) && World.bt_team[this.attacker.aOwner.bt_team] != 0)
                           {
                              this.tempj = this.attacker.aOwner.bt_team;
                           }
                        }
                        else if(this.victim.bt_team == 3)
                        {
                           if(Boolean(World.bt_exist[1] && World.bt_exist[2]) && Boolean(World.bt_team[1] != 0) && World.bt_team[2] != 0)
                           {
                              if(Math.random() < 0.5)
                              {
                                 this.tempj = 1;
                              }
                              else
                              {
                                 this.tempj = 2;
                              }
                           }
                           else if(Boolean(World.bt_exist[1]) && World.bt_team[1] != 0)
                           {
                              this.tempj = 1;
                           }
                           else if(Boolean(World.bt_exist[2]) && World.bt_team[2] != 0)
                           {
                              this.tempj = 2;
                           }
                           if(Boolean(this.attacker.aOwner.bt_team > 0) && Boolean(World.bt_exist[this.attacker.aOwner.bt_team]) && World.bt_team[this.attacker.aOwner.bt_team] != 0)
                           {
                              this.tempj = this.attacker.aOwner.bt_team;
                           }
                        }
                        if(this.tempi <= 0)
                        {
                           this.tempj = -1;
                        }
                        if(this.tempj > -1)
                        {
                           temps += "\n" + Global.GetWord("die_join_remain" + this.tempj);
                           this.tempk = 0;
                           while(this.tempk < (World.bt_hire_id[this.tempi] as Array).length)
                           {
                              World.bt_hire_id[this.tempj].push((World.bt_hire_id[this.tempi] as Array)[this.tempk]);
                              World.bt_hire_price[this.tempj].push((World.bt_hire_price[this.tempi] as Array)[this.tempk]);
                              World.bt_hire_h[this.tempj].push((World.bt_hire_h[this.tempi] as Array)[this.tempk]);
                              this.temptroop = (World.bt_troop[this.tempi] as Array)[this.tempk] as Bt_troop;
                              (World.bt_troop[this.tempj] as Array).splice((World.bt_hire_id[this.tempj] as Array).length - 1,0,this.temptroop);
                              ++this.tempk;
                           }
                           this.tempk = this.objZ.length - 1;
                           while(this.tempk >= 0)
                           {
                              this.ro = this.objZ[this.tempk] as Obj;
                              if(this.ro.bt_team == this.tempi && this.ro.ite_type < C._itemType_castle)
                              {
                                 this.ro.team = bt_team[this.tempj];
                                 this.ro.aTeam = bt_team[this.tempj];
                                 this.ro.bt_team = this.tempj;
                                 if(this.ro.rod != null)
                                 {
                                    this.ro.rod.team = bt_team[this.tempj];
                                    this.ro.rod.aTeam = bt_team[this.tempj];
                                 }
                                 if(this.ro.spt.teamApp)
                                 {
                                    this.ro.SetApp(String.fromCharCode(97 + this.ro.bt_team));
                                 }
                              }
                              if(this.ro.aOwner != null && this.ro.aOwner.bt_team == this.tempi)
                              {
                                 this.ro.team = bt_team[this.tempj];
                                 this.ro.aTeam = bt_team[this.tempj];
                              }
                              --this.tempk;
                           }
                           if(bt_atk_def[this.tempj] < bt_atk_def[this.tempi])
                           {
                              bt_atk_def[this.tempj] = Math.round((bt_atk_def[this.tempi] + bt_atk_def[this.tempj]) / 2 * 10) / 10;
                           }
                        }
                     }
                     G.AddGameLog(temps);
                     if(this.victim.bt_team == 0 || this.attacker.aOwner.bt_team == 0)
                     {
                        this.AlertPush(Global.enemy_die_join_remain && this.tempj > -1 ? 7264 : (this.victim.bt_team == 0 ? 7245 : 7099),temps,this.attacker.aOwner.bt_team == 0 ? 5217279 : (this.attacker.aOwner.bt_team == 1 ? 16742263 : (this.tt == 2 ? 10092441 : 16768409)),true,true);
                     }
                     World.bt_lose[this.victim.bt_team] = true;
                     this.tempk = this.obj.length - 1;
                     while(this.tempk >= 0)
                     {
                        this.ro = this.obj[this.tempk] as Obj;
                        if(this.ro.type == Spt.HUMAN && this.ro.hp > 0 && this.ro.bt_team == this.victim.bt_team)
                        {
                           this.ro.hp = 0;
                           if(this.ro.ati != C._hurt || this.ro.ai != C._lie)
                           {
                              if((this.ro as ObjH).have_fall_action)
                              {
                                 this.ro.SetA(C._nor,C._hurt,C._fall1);
                              }
                           }
                           if(this.ro.vy > -30)
                           {
                              this.ro.vy = -30;
                           }
                        }
                        else if(this.ro.ite_type > C._itemType_castle && this.ro.bt_team == this.victim.bt_team)
                        {
                           this.ro.team = -1;
                           this.ro.aTeam = -1;
                           this.ro.bt_team = -1;
                           if(this.ro.flagObj != null)
                           {
                              this.ro.flagObj.SetA(Global.iteHash["flag0"],C._basic,2);
                           }
                        }
                        --this.tempk;
                     }
                     this.tempk = 0;
                     while(this.tempk < (World.bt_troop[this.victim.bt_team] as Array).length)
                     {
                        (World.bt_troop[this.victim.bt_team][this.tempk] as Bt_troop).reserved = 0;
                        ++this.tempk;
                     }
                     this.victim.mapC = -1;
                     (this.victim as ObjI).team = (this.victim as ObjI).aTeam = this.attacker.aOwner.aTeam;
                     (this.victim as ObjI).bt_team = -1;
                     if(Global.event_enemy_earn_when_someone_out)
                     {
                        this.tempj = 0;
                        this.tempi = 0;
                        while(this.tempi < Global.battleTeamNo)
                        {
                           if(Boolean(this.tempi != 0) && Boolean(bt_exist[this.tempi]) && !bt_lose[this.tempi])
                           {
                              if(Global.battleTeamNo <= 3)
                              {
                                 bt_money[this.tempi] += 200;
                              }
                              else
                              {
                                 bt_money[this.tempi] += 150;
                              }
                              ++this.tempj;
                           }
                           ++this.tempi;
                        }
                        if(this.tempj > 0)
                        {
                           this.AlertPush(7159,Global.GetWord("enemy_earn_when_someone_out"),16777215,false);
                        }
                     }
                  }
                  else if(this.victim.ite_type == C._itemType_camp || this.victim.ite_type == C._itemType_mine)
                  {
                     if(this.victim.ite_type == C._itemType_mine)
                     {
                        if((this.victim as ObjI).bt_team >= 0 || this.attacker.aOwner.bt_team == 0 && Global.player_fix_money)
                        {
                           this.tempi = 0;
                        }
                        else
                        {
                           this.tempi = 50;
                        }
                        if(this.attacker.aOwner.bt_team >= 0)
                        {
                           World.bt_money[this.attacker.aOwner.bt_team] += this.tempi;
                           if(this.attacker.aOwner.bt_team == 0 && this.tempi > 0)
                           {
                              (G.sfx[G.sfxMoney] as Sfx).Play(Global.soundVol,0);
                           }
                        }
                     }
                     else if(this.victim.ite_type == C._itemType_camp)
                     {
                        if((this.victim as ObjI).bt_team >= 0)
                        {
                           this.tempi = 0;
                        }
                        else
                        {
                           this.tempi = 0;
                        }
                        if(this.attacker.aOwner.bt_team >= 0)
                        {
                           World.bt_money[this.attacker.aOwner.bt_team] += this.tempi;
                        }
                     }
                     temps = "<font color=\'#" + (this.attacker.aOwner.bt_team == 0 ? "4f9bff" : (this.attacker.aOwner.bt_team == 1 ? "FF7777" : (this.attacker.aOwner.bt_team == 2 ? "99FF99" : "FFDD99"))) + "\'>" + Global.GetWord(this.attacker.aOwner.bt_team == Global.battleLocalTeam ? "_you_" : (Global.battleLocalTeam >= 0 && World.bt_team[this.attacker.aOwner.bt_team] == World.bt_team[Global.battleLocalTeam] ? "_ally_" : "_enemy_")) + "</font>" + Global.GetWord("_captured_") + (this.victim.bt_team >= 0 ? Global.GetWord(this.victim.ite_type == C._itemType_mine ? "_s_gold_mine_1" : "_s_camp_1") + "<font color=\'#" + (this.victim.bt_team == 0 ? "4f9bff" : (this.victim.bt_team == 1 ? "FF7777" : (this.victim.bt_team == 2 ? "99FF99" : "FFDD99"))) + "\'>" + Global.GetWord(this.victim.bt_team == Global.battleLocalTeam ? "_you_" : (Global.battleLocalTeam >= 0 && World.bt_team[this.victim.bt_team] == World.bt_team[Global.battleLocalTeam] ? "_ally_" : "_enemy_")) + "</font>" + Global.GetWord(this.victim.ite_type == C
                     ._itemType_mine ? "_s_gold_mine_2" : "_s_camp_2") : Global.GetWord(this.victim.ite_type == C._itemType_mine ? "_a_gold_mine_" : "_a_camp_")) + (this.tempi > 0 ? (this.victim.bt_team >= 0 ? Global.GetWord("_stole_") : Global.GetWord("_earn_")) + "<font color=\'#FFFF00\'>$" + this.tempi + "</font>" : "") + ".";
                     G.AddGameLog(temps);
                     if(this.victim.bt_team == 0 || this.attacker.aOwner.bt_team == 0)
                     {
                        this.AlertPush(7099,temps,this.attacker.aOwner.bt_team == 0 ? 5217279 : (this.attacker.aOwner.bt_team == 1 ? 16742263 : (this.tt == 2 ? 10092441 : 16768409)),true);
                     }
                     if(Global.playing_act <= 4)
                     {
                        if(this.victim.bt_team == 0 && this.attacker.aOwner.bt_team != 0)
                        {
                           if(Global.playing_act == 0)
                           {
                              World.hac *= 1.05;
                              World.tac *= 1.05;
                              World.cat *= 0.95;
                              World.cah *= 0.9;
                              if(this.victim.ite_type == C._itemType_camp && this.victim.x < this.bg.w2 / 2)
                              {
                                 World.hac *= 1.1;
                                 World.tac *= 1.1;
                                 World.cat *= 0.85;
                                 World.cah *= 0.8;
                              }
                              if(World.hac > 3)
                              {
                                 World.hac = 3;
                              }
                              if(World.tac > 3)
                              {
                                 World.tac = 3;
                              }
                              if(World.cat < 0.65)
                              {
                                 World.cat = 0.65;
                              }
                              if(World.cah < 0.5)
                              {
                                 World.cah = 0.5;
                              }
                           }
                           else if(Global.playing_act <= 2)
                           {
                              World.hac *= 1.03;
                              World.tac *= 1.03;
                              World.cat *= 0.97;
                              World.cah *= 0.94;
                              if(this.victim.ite_type == C._itemType_camp && this.victim.x < this.bg.w2 / 2)
                              {
                                 World.hac *= 1.07;
                                 World.tac *= 1.07;
                                 World.cat *= 0.92;
                                 World.cah *= 0.9;
                              }
                              if(World.hac > 2)
                              {
                                 World.hac = 2;
                              }
                              if(World.tac > 2)
                              {
                                 World.tac = 2;
                              }
                              if(World.cat < 0.65)
                              {
                                 World.cat = 0.65;
                              }
                              if(World.cah < 0.5)
                              {
                                 World.cah = 0.5;
                              }
                           }
                           else if(Global.playing_act <= 4)
                           {
                              World.hac *= 1.015;
                              World.tac *= 1.015;
                              World.cat *= 0.98;
                              World.cah *= 0.97;
                              if(this.victim.ite_type == C._itemType_camp && this.victim.x < this.bg.w2 / 2)
                              {
                                 World.hac *= 1.03;
                                 World.tac *= 1.03;
                                 World.cat *= 0.96;
                                 World.cah *= 0.95;
                              }
                              if(World.hac > 1.2)
                              {
                                 World.hac = 1.2;
                              }
                              if(World.tac > 1.2)
                              {
                                 World.tac = 1.2;
                              }
                              if(World.cat < 0.85)
                              {
                                 World.cat = 0.85;
                              }
                              if(World.cah < 0.8)
                              {
                                 World.cah = 0.8;
                              }
                           }
                        }
                        else if(this.victim.bt_team != 0 && this.attacker.aOwner.bt_team == 0)
                        {
                           if(Global.playing_act == 0)
                           {
                              if(World.hac > 1.2)
                              {
                                 World.hac /= 1.03;
                                 World.tac /= 1.03;
                              }
                              World.cat /= 0.97;
                              World.cah /= 0.92;
                           }
                           else if(Global.playing_act <= 2)
                           {
                              if(World.hac > 1.15)
                              {
                                 World.hac /= 1.025;
                                 World.tac /= 1.025;
                              }
                              World.cat /= 0.985;
                              World.cah /= 0.97;
                           }
                           else if(Global.playing_act <= 4)
                           {
                              if(World.hac > 1.1)
                              {
                                 World.hac /= 1.008;
                                 World.tac /= 1.008;
                              }
                              World.cat /= 0.99;
                              World.cah /= 0.985;
                           }
                           if(World.cat > 1)
                           {
                              World.cat = 1;
                           }
                           if(World.cah > 1)
                           {
                              World.cah = 1;
                           }
                        }
                     }
                     (this.victim as ObjI).team = (this.victim as ObjI).aTeam = this.attacker.aOwner.aTeam;
                     (this.victim as ObjI).bt_team = this.attacker.aOwner.bt_team;
                  }
               }
               else
               {
                  (this.victim as ObjI).dura = 1;
               }
            }
         }
         if(this.vhdr != null)
         {
            if(!(this.vhdr.brk <= brkGuard && this.vhdr.brkin0 == 0 || this.attacker.brkin0 > 0 && this.a2 != null && this.a2.brk > this.a1.brk))
            {
               if(this.vhdr.brkin0 == 0)
               {
                  if(this.vhdr.iy >= this.vhdr.landY)
                  {
                     this.vhdr.ToActionGuard(C._breakguard);
                  }
                  else
                  {
                     if(this.vhdr.vy > defVy)
                     {
                        this.vhdr.vy = defVy;
                     }
                     this.vhdr.ToActionGuard(C._breakguard_sky);
                  }
               }
               else
               {
                  if(this.vhdr.iy >= this.vhdr.landY)
                  {
                     this.vhdr.ToActionGuard(C._breakguard);
                  }
                  else
                  {
                     if(this.vhdr.vy > defVy)
                     {
                        this.vhdr.vy = defVy;
                     }
                     this.vhdr.ToActionGuard(C._breakguard_sky);
                  }
                  this.vhdr.stunAgi = C._nor;
                  this.vhdr.ite = null;
                  this.victim.o = 0;
                  this.victim.hdr = null;
                  this.victim.stun = 0;
                  this.victim.selfStun = 0;
               }
               if(this.vhdr.brkin0 == 0)
               {
                  this.vhdr.brkin = brkStart;
               }
               else
               {
                  this.vhdr.brkin = brkStart2;
               }
               this.vhdr.brkOwn = this.attacker;
               if(this.vhdr.stun > this.attacker.selfStun)
               {
                  this.attacker.selfStun = this.vhdr.stun;
               }
               else
               {
                  this.vhdr.stun = this.attacker.selfStun;
               }
            }
         }
      }
      
      private function AttackHumanVictim() : void
      {
         // method body index: 453 method index: 453
         sfx_rand = Math.random();
         if(this.a1.effect == Attack.effectAttackToCatch && (this.victimG == 0 || !this.attacker.isSoldier && this.victim.isSoldier && this.a2 == null) && this.attacker is ObjH && this.victim is ObjH && this.victim.cau == null && this.attacker.cat == null && (this.victim as ObjH).have_fall_action && this.victim.invC2 == 0)
         {
            this.victimG = 0;
            this.sfxType = this.a1.type;
            this.attacker.cat = this.victim as ObjH;
            this.victim.cau = this.attacker as ObjH;
            this.victim.fall = 0;
            this.victim.useAb = false;
            this.victim.brkin = brkStart3;
         }
         if(this.victimG != 0)
         {
            if(this.victim.brk <= brkGuard && this.victim.brkin0 == 0 || this.attacker.brkin0 > 0 && this.a2 != null && this.a2.brk > this.a1.brk)
            {
               this.AddObjT(guardF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,this.a2 != null ? 1.5 : 1.2,guardBlend,guardZ,true);
               this.PlaySfx(this.sfxType == sfxTypeSword ? (this.a2 == null ? G.sfxGuard : (sfx_rand < 0.5 && this.a2.type == sfxTypeSword && this.attacker.type == Spt.HUMAN && !this.attacker.isSoldier && this.victim.type == Spt.HUMAN && !this.victim.isSoldier ? G.sfxCling : G.sfxSword_ching)) : (this.sfxType == sfxTypeFist ? (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))) : (this.sfxType == sfxTypeIceGuard ? G.sfxIce4 : (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
            }
            else
            {
               this.AddObjT(guardF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,1.5,guardBlend,guardZ,true);
               this.PlaySfx(this.sfxType == sfxTypeSword ? (this.a2 == null ? G.sfxGuard : (sfx_rand < 0.5 && this.a2.type == sfxTypeSword && this.attacker.type == Spt.HUMAN && !this.attacker.isSoldier && this.victim.type == Spt.HUMAN && !this.victim.isSoldier ? G.sfxCling : G.sfxSword_ching)) : (this.sfxType == sfxTypeFist ? (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))) : (this.sfxType == sfxTypeIceGuard ? G.sfxIce4 : (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
               if((this.victim as ObjH).have_fall_action)
               {
                  this.tempi = this.victim.facing;
                  if(this.attacker.f.fSpec != C._fSpec_upDownArrows)
                  {
                     this.victim.facing = 1 - this.aFacing;
                  }
                  if(this.victim.iy >= this.victim.landY)
                  {
                     this.victim.ToActionGuard(C._breakguard);
                     if(this.victim.vx < -20)
                     {
                        this.victim.vx = (this.victim.vx - -20) / 2 + -20;
                     }
                     else if(this.victim.vx > 20)
                     {
                        this.victim.vx = (this.victim.vx - 20) / 2 + 20;
                     }
                  }
                  else
                  {
                     if(this.victim.vy > defVy)
                     {
                        this.victim.vy = defVy;
                     }
                     this.victim.ToActionGuard(C._breakguard_sky);
                  }
                  this.victim.facing = this.tempi;
               }
               else
               {
                  this.victim.ToActionHit(C._hit2);
               }
               if(this.vrid != null)
               {
                  if(this.vrid.ati == C._basic && this.vrid.ai <= C._walk)
                  {
                     this.vrid.vx = this.victim.vx;
                     this.vrid.vz = this.victim.vz;
                     if((this.vrid.normalAg.action[C._basic] as Array)[C._roll] != null)
                     {
                        this.vrid.SetA(this.vrid.agi,C._basic,C._roll);
                     }
                  }
               }
               if(this.victim.brkin0 == 0)
               {
                  this.victim.brkin = brkStart;
               }
               else
               {
                  this.victim.brkin = brkStart2;
               }
               this.victim.brkOwn = this.attacker;
            }
         }
         else if(!(this.victim as ObjH).have_fall_action)
         {
            if(this.a1.fall >= fallhit2)
            {
               this.AddObjT(hitF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,2.5,hitBlend,hitZ,true);
               this.PlaySfx(this.victim.sfxGuard == sfxTypeIceGuard ? G.sfxIce3 : (this.sfxType == sfxTypeSword ? G.sfxHit2 : (this.sfxType == sfxTypeFist || this.sfxType == sfxTypeFire ? (this.attacker.type == Spt.HUMAN ? (this.victimInFallAct && (this.victim.hsd > 120 && this.a1.fall < fallhit2 || this.victim.hsd > 500 && this.a1.fall >= fallhit2) ? (sfx_rand < 0.15 ? G.sfxHit_fist4 : (sfx_rand < 0.3 ? G.sfxHit_fist : (sfx_rand < 0.45 ? G.sfxHit_fist2 : (sfx_rand < 0.6 ? G.sfxHit_fist3 : (sfx_rand < 0.75 ? G.sfxHit_fist4 : G.sfxHit_fist6))))) : G.sfxHit_fist6) : G.sfxFistHit2) : (this.sfxType == sfxTypeCatch ? G.sfxCatch : (this.sfxType == sfxTypeIce ? G.sfxIce1 : (this.sfxType == sfxTypeFireInfect ? G.sfxFire3 : (this.sfxType == sfxTypeThunder ? G.sfxEle1 : (this.sfxType == sfxTypeThunderInfect ? G.sfxEle1 : G.sfxFistHit2))))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
               if(this.sfxType == sfxTypeFire)
               {
                  this.PlaySfx(G.sfxFire3,this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
               }
            }
            else
            {
               this.AddObjT(hitF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,1.5,hitBlend,hitZ,true);
               this.PlaySfx(this.victim.sfxGuard == sfxTypeIceGuard ? G.sfxIce4 : (this.sfxType == sfxTypeSword ? (sfx_rand < 0.33 ? G.sfxHit1 : (sfx_rand < 0.66 ? G.sfxSword_hit : G.sfxSword_hit2)) : (this.sfxType == sfxTypeFist || this.sfxType == sfxTypeFire ? (this.attacker.type != Spt.HUMAN ? G.sfxFistHit1 : (sfx_rand < 0.2 ? G.sfxHit_fist4 : (sfx_rand < 0.4 ? G.sfxHit_fist : (sfx_rand < 0.6 ? G.sfxHit_fist2 : (sfx_rand < 0.8 ? G.sfxHit_fist3 : G.sfxHit_fist4))))) : (this.sfxType == sfxTypeCatch ? G.sfxCatch : (this.sfxType == sfxTypeIce ? G.sfxIce1 : (this.sfxType == sfxTypeFireInfect ? G.sfxFire3 : (this.sfxType == sfxTypeThunder ? G.sfxEle1 : (this.sfxType == sfxTypeThunderInfect ? G.sfxEle1 : (this.attacker.type != Spt.HUMAN ? G.sfxFistHit1 : (sfx_rand < 0.2 ? G.sfxHit_fist4 : (sfx_rand < 0.4 ? G.sfxHit_fist : (sfx_rand < 0.6 ? G.sfxHit_fist2 : (sfx_rand < 0.8 ? G.sfxHit_fist3 : G.sfxHit_fist4)))))))))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
               if(this.sfxType == sfxTypeFire)
               {
                  this.PlaySfx(G.sfxFire3,this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
               }
            }
            if(this.victim.hp <= 0)
            {
               this.victim.invC = 30;
               this.victim.ToActionHit(C._lie);
            }
            else if(this.a1.fall >= fallhit2)
            {
               this.victim.ToActionHit(C._hit2);
            }
            else
            {
               this.victim.ToActionHit(C._hit1);
            }
         }
         else if(this.victim.fall <= fallhit3 && !this.victimInFallAct && (!this.victim.isSoldier || this.victim.rid == null || this.attacker.ite_type != C._itemType_blast || this.a1.hp < 10))
         {
            this.AddObjT(hitF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,1.5,hitBlend,hitZ,true);
            this.PlaySfx(this.victim.sfxGuard == sfxTypeIceGuard ? G.sfxIce4 : (this.sfxType == sfxTypeSword ? (sfx_rand < 0.33 ? G.sfxHit1 : (sfx_rand < 0.66 ? G.sfxSword_hit : G.sfxSword_hit2)) : (this.sfxType == sfxTypeFist || this.sfxType == sfxTypeFire ? (this.attacker.type != Spt.HUMAN ? G.sfxFistHit1 : (sfx_rand < 0.2 ? G.sfxHit_fist4 : (sfx_rand < 0.4 ? G.sfxHit_fist : (sfx_rand < 0.6 ? G.sfxHit_fist2 : (sfx_rand < 0.8 ? G.sfxHit_fist3 : G.sfxHit_fist4))))) : (this.sfxType == sfxTypeCatch ? G.sfxCatch : (this.sfxType == sfxTypeIce ? G.sfxIce1 : (this.sfxType == sfxTypeFireInfect ? G.sfxFire3 : (this.sfxType == sfxTypeThunder ? G.sfxEle1 : (this.sfxType == sfxTypeThunderInfect ? G.sfxEle1 : (this.attacker.type != Spt.HUMAN ? G.sfxFistHit1 : (sfx_rand < 0.2 ? G.sfxHit_fist4 : (sfx_rand < 0.4 ? G.sfxHit_fist : (sfx_rand < 0.6 ? G.sfxHit_fist2 : (sfx_rand < 0.8 ? G.sfxHit_fist3 : G.sfxHit_fist4)))))))))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
            if(this.sfxType == sfxTypeFire)
            {
               this.PlaySfx(G.sfxFire3,this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
            }
            if(this.sfxType >= sfxTypeIce)
            {
               if(this.sfxType == sfxTypeIce && (this.victim.ai != C._fall_ice || this.victim.ati != C._hurt))
               {
                  this.victim.ToActionIce();
               }
               else if(this.sfxType == sfxTypeFire || this.sfxType == sfxTypeFireInfect)
               {
                  if(this.sfxType == sfxTypeFire || this.attacker.ite_type == C._itemType_blast)
                  {
                     this.victim.ToActionFire(3);
                  }
                  else if(this.sfxType == sfxTypeFireInfect)
                  {
                     this.victim.ToActionFire(this.attacker.fire - 1);
                  }
                  if(this.victim.fire > 0)
                  {
                     this.victim.useAb = false;
                     this.victim.aOwner = this.attacker.aOwner;
                     this.victim.aTeam = this.attacker.aTeam;
                     this.victim.ab.ref = Global.atk_burnOther;
                  }
               }
               else if(this.sfxType == sfxTypeThunder || this.sfxType == sfxTypeThunderInfect)
               {
                  if(this.sfxType == sfxTypeThunder || this.attacker.ite_type == C._itemType_blast)
                  {
                     this.victim.ToActionThunder(3);
                  }
                  else if(this.sfxType == sfxTypeThunderInfect)
                  {
                     this.victim.ToActionThunder(this.attacker.thunder - 1);
                  }
                  if(this.victim.thunder > 0)
                  {
                     this.victim.useAb = false;
                     this.victim.aOwner = this.attacker.aOwner;
                     this.victim.aTeam = this.attacker.aTeam;
                     this.victim.ab.ref = Global.atk_shockOther;
                  }
               }
               else if(this.victim.fall <= fallhit1)
               {
                  if(!this.hero_victim_protect || this.a1.fall >= fallhit3)
                  {
                     this.victim.ToActionHit(C._hit1 + this.backAdd);
                  }
               }
               else if(this.victim.fall <= fallhit2)
               {
                  if(!this.hero_victim_protect || this.a1.fall >= fallhit3)
                  {
                     this.victim.ToActionHit(C._hit2 + this.backAdd);
                  }
               }
               else
               {
                  this.victim.ToActionHit(C._hit3 + this.backAdd);
               }
            }
            else if(this.victim.fall <= fallhit1)
            {
               if(!this.hero_victim_protect || this.a1.fall >= fallhit3)
               {
                  this.victim.ToActionHit(C._hit1 + this.backAdd);
               }
            }
            else if(this.victim.fall <= fallhit2)
            {
               if(!this.hero_victim_protect || this.a1.fall >= fallhit3)
               {
                  this.victim.ToActionHit(C._hit2 + this.backAdd);
               }
            }
            else
            {
               this.victim.ToActionHit(C._hit3 + this.backAdd);
            }
         }
         else
         {
            this.AddObjT(hitF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,2.5,hitBlend,hitZ,true);
            this.PlaySfx(this.victim.sfxGuard == sfxTypeIceGuard ? G.sfxIce3 : (this.sfxType == sfxTypeSword ? G.sfxHit2 : (this.sfxType == sfxTypeFist || this.sfxType == sfxTypeFire ? (this.attacker.type == Spt.HUMAN ? (this.victimInFallAct && (this.victim.hsd > 120 && this.a1.fall < fallhit2 || this.victim.hsd > 500 && this.a1.fall >= fallhit2) ? (sfx_rand < 0.15 ? G.sfxHit_fist4 : (sfx_rand < 0.3 ? G.sfxHit_fist : (sfx_rand < 0.45 ? G.sfxHit_fist2 : (sfx_rand < 0.6 ? G.sfxHit_fist3 : (sfx_rand < 0.75 ? G.sfxHit_fist4 : G.sfxHit_fist6))))) : G.sfxHit_fist6) : G.sfxFistHit2) : (this.sfxType == sfxTypeCatch ? G.sfxCatch : (this.sfxType == sfxTypeIce ? G.sfxIce1 : (this.sfxType == sfxTypeFireInfect ? G.sfxFire3 : (this.sfxType == sfxTypeThunder ? G.sfxEle1 : (this.sfxType == sfxTypeThunderInfect ? G.sfxEle1 : (this.attacker.type == Spt.HUMAN ? G.sfxHit_fist6 : G.sfxFistHit2)))))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
            if(this.sfxType == sfxTypeFire)
            {
               this.PlaySfx(G.sfxFire3,this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
            }
            if(this.evy == 0)
            {
               if(this.victimInLieAct)
               {
                  if(this.victim.y >= this.victim.landY)
                  {
                     if(this.victim.vy > defVy / 2)
                     {
                        this.victim.vy = defVy / 2;
                     }
                  }
                  else if(this.victim.vy > defVy2 / 2)
                  {
                     this.victim.vy = defVy2 / 2;
                  }
               }
               else if(this.victim.y >= this.victim.landY)
               {
                  if(this.victim.vy > defVy)
                  {
                     this.victim.vy = defVy;
                  }
               }
               else if(this.victim.vy > defVy2)
               {
                  this.victim.vy = defVy2;
               }
            }
            if(this.sfxType >= sfxTypeIce)
            {
               if(this.sfxType == sfxTypeIce && (this.victim.ai != C._fall_ice || this.victim.ati != C._hurt))
               {
                  this.victim.ToActionIce();
               }
               else if(this.sfxType == sfxTypeFire || this.sfxType == sfxTypeFireInfect)
               {
                  if(this.sfxType == sfxTypeFire || this.attacker.ite_type == C._itemType_blast)
                  {
                     this.victim.ToActionFire(3);
                  }
                  else if(this.sfxType == sfxTypeFireInfect)
                  {
                     this.victim.ToActionFire(this.attacker.fire - 1);
                  }
                  if(this.victim.fire > 0)
                  {
                     this.victim.useAb = false;
                     this.victim.aOwner = this.attacker.aOwner;
                     this.victim.aTeam = this.attacker.aTeam;
                     this.victim.ab.ref = Global.atk_burnOther;
                  }
               }
               else if(this.sfxType == sfxTypeThunder || this.sfxType == sfxTypeThunderInfect)
               {
                  if(this.sfxType == sfxTypeThunder || this.attacker.ite_type == C._itemType_blast)
                  {
                     this.victim.ToActionThunder(3);
                  }
                  else if(this.sfxType == sfxTypeThunderInfect)
                  {
                     this.victim.ToActionThunder(this.attacker.thunder - 1);
                  }
                  if(this.victim.thunder > 0)
                  {
                     this.victim.useAb = false;
                     this.victim.aOwner = this.attacker.aOwner;
                     this.victim.aTeam = this.attacker.aTeam;
                     this.victim.ab.ref = Global.atk_shockOther;
                  }
               }
               else if(this.victim.vy < spin3Thes)
               {
                  this.victim.ToActionFall(C._fall_spin3);
               }
               else if(this.victim.vx > spin1Thes || this.victim.vx < -spin1Thes)
               {
                  this.victim.ToActionFall(C._fall_spin1);
               }
               else if(!(this.victim.ai == C._fall_spin3 && this.victim.ati == C._hurt && this.victim.vy < 0))
               {
                  if(this.backAdd == 0)
                  {
                     this.victim.ToActionFall(C._fall1);
                  }
                  else
                  {
                     this.victim.ToActionFall(C._fall_back1);
                     this.victim.facing = 1 - this.victim.facing;
                  }
               }
            }
            else if(this.a1.effect != Attack.effectAttackToCatch || this.attacker.cat != this.victim as ObjH)
            {
               if(this.victim.vy < spin3Thes)
               {
                  this.victim.ToActionFall(C._fall_spin3);
               }
               else if(this.victim.vx > spin1Thes || this.victim.vx < -spin1Thes)
               {
                  this.victim.ToActionFall(C._fall_spin1);
               }
               else if(!(this.victim.ai == C._fall_spin3 && this.victim.ati == C._hurt && this.victim.vy < 0))
               {
                  if(this.backAdd == 0)
                  {
                     this.victim.ToActionFall(C._fall1);
                  }
                  else
                  {
                     this.victim.ToActionFall(C._fall_back1);
                     this.victim.facing = 1 - this.victim.facing;
                  }
               }
            }
         }
         if(this.vrid == null || this.vrid.deleted || this.vrid.rod != this.victim)
         {
            this.vrid = null;
         }
         else if(this.vrid.selfStun < this.victim.stun)
         {
            this.vrid.selfStun = this.victim.stun;
         }
         this.vcau = this.victim.cau;
         if(this.vcau == null || this.vcau.deleted || this.vcau.cat != this.victim)
         {
            this.vcau = null;
         }
         else if(this.vcau.selfStun < this.victim.stun)
         {
            this.vcau.selfStun = this.victim.stun;
         }
         this.vhdr = this.victim.hdr;
         if(this.vhdr == null || this.vhdr.deleted || this.vhdr.ite != this.victim)
         {
            this.vhdr = null;
         }
         else if(this.vhdr.selfStun < this.victim.stun)
         {
            this.vhdr.selfStun = this.victim.stun;
         }
      }
      
      private function AttackHorseVictim() : void
      {
         // method body index: 454 method index: 454
         sfx_rand = Math.random();
         if(this.victim.brk <= brkGuard && this.victim.brkin0 == 0 || this.attacker.brkin0 > 0 && this.a2 != null && this.a2.brk > this.a1.brk)
         {
            this.AddObjT(guardF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,1.2,guardBlend,guardZ,true);
            this.PlaySfx(this.sfxType == sfxTypeSword ? (this.a2 == null ? G.sfxGuard : (sfx_rand < 0.5 && this.a2.type == sfxTypeSword && this.attacker.type == Spt.HUMAN && !this.attacker.isSoldier && this.victim.type == Spt.HUMAN && !this.victim.isSoldier ? G.sfxCling : G.sfxSword_ching)) : (this.sfxType == sfxTypeFist ? (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))) : (this.sfxType == sfxTypeIceGuard ? G.sfxIce4 : (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet);
         }
         else
         {
            this.AddObjT(guardF,this.ainfo.hx,this.ainfo.hz,this.ainfo.hy,0,1.5,guardBlend,guardZ,true);
            this.PlaySfx(this.sfxType == sfxTypeSword ? (this.a2 == null ? G.sfxGuard : (sfx_rand < 0.5 && this.a2.type == sfxTypeSword && this.attacker.type == Spt.HUMAN && !this.attacker.isSoldier && this.victim.type == Spt.HUMAN && !this.victim.isSoldier ? G.sfxCling : G.sfxSword_ching)) : (this.sfxType == sfxTypeFist ? (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))) : (this.sfxType == sfxTypeIceGuard ? G.sfxIce4 : (this.attacker.type != Spt.HUMAN ? G.sfxFistGuard : (sfx_rand < 0.25 ? G.sfxFistGuard : (sfx_rand < 0.5 ? G.sfxGuard_fist : (sfx_rand < 0.75 ? G.sfxGuard_fist2 : G.sfxGuard_fist3)))))),this.ainfo.hx,this.ainfo.hy,this.ainfo.hz,!this.attacker.aOwner.quiet || !this.victim.quiet);
            if((this.victim as ObjH).have_fall_action)
            {
               this.tempi = this.victim.facing;
               if(this.attacker.f.fSpec != C._fSpec_upDownArrows)
               {
                  this.victim.facing = 1 - this.aFacing;
               }
               if(this.victim.iy >= this.victim.landY)
               {
                  this.victim.ToActionGuard(C._breakguard);
               }
               else
               {
                  if(this.victim.vy > defVy)
                  {
                     this.victim.vy = defVy;
                  }
                  this.victim.ToActionGuard(C._breakguard_sky);
               }
               this.victim.facing = this.tempi;
            }
            else
            {
               this.victim.ToActionHit(C._hit2);
            }
            if(this.victim.brkin0 == 0)
            {
               this.victim.brkin = brkStart;
            }
            else
            {
               this.victim.brkin = brkStart2;
            }
            this.victim.brkOwn = this.attacker;
         }
      }
      
      private function ReboundBlast(param1:ObjI, param2:Obj) : void
      {
         // method body index: 455 method index: 455
         if((param1.ag.action[0] as Array)[C._bla_explodeAttack] != null)
         {
            tempObj = this.AddObjI(param1.agi,C._bla_explodeAttack,param1.x,param1.z + 20,param1.y - 20,param1.facing,param1.team);
            tempObj.aEnd = true;
         }
         if(param1.sfxBreak != -1)
         {
            this.PlaySfx(param1.sfxBreak,param1.x,param1.y,param1.z,!param1.aOwner.quiet);
         }
         param1.aEnd = false;
         param1.aedList = [];
         param1.aedListT = [];
         (param1 as ObjI).dura = 1;
         param1.facing = 1 - param1.facing0;
         param1.vx = -param1.vx;
         param1.x += param1.vx * 2;
         param1.y += param1.vy * 2;
         param1.z += param1.vz * 2;
         if(param1.y > param1.landY)
         {
            param1.y = param1.landY;
         }
         param1.aOwner = param2.aOwner;
         param1.team = param1.aTeam = param2.aTeam;
         param1.stun = param1.selfStun = 0;
      }
      
      private function Interact(param1:Obj, param2:Obj) : void
      {
         // method body index: 456 method index: 456
         this.CheckRepel(param1,param2);
         if(this.CheckAttackBody(param1,param2,true))
         {
            this.CheckAttackBody(param2,param1);
         }
      }
      
      private function CheckAttackBody(param1:Obj, param2:Obj, param3:Boolean = false) : Boolean
      {
         // method body index: 457 method index: 457
         this.f1 = param1.f;
         this.f2 = param2.f;
         if(!param2.useAb && this.f2.attack.length == 0 || this.f1.body.length == 0 && this.f1.attack.length == 0)
         {
            return true;
         }
         this.co1facing = param1.facing;
         this.co2facing = param2.facing;
         if(param1.hdr == null)
         {
            this.co1team = param1.team;
         }
         else
         {
            this.co1team = param1.hdr.team;
         }
         if(param2.hdr == null)
         {
            this.co2team = param2.team;
         }
         else
         {
            this.co2team = param2.hdr.team;
         }
         this.co1ateam = param1.aTeam;
         this.co2ateam = param2.aTeam;
         this.co1 = param1;
         this.co2 = param2;
         this.caa = param3;
         if(this.caa)
         {
            if(this.co1ateam != this.co2ateam || this.co1ateam == -1)
            {
               if(this.co1.aOwner != this.co2 && this.co2.aOwner != this.co1 && this.co1.aOwner != this.co2.aOwner)
               {
                  if(this.co2.useAb)
                  {
                     this.atkBx2 = this.co2.ab;
                     this.atk2 = Global.attack[this.atkBx2.ref];
                     if(this.atk2.aaa)
                     {
                        if(!this.CheckAttackAttack2())
                        {
                           return false;
                        }
                     }
                  }
                  this.ai = this.f2.attack.length - 1;
                  while(this.ai >= 0)
                  {
                     this.atkBx2 = this.f2.attack[this.ai] as Box;
                     this.atk2 = Global.attack[this.atkBx2.ref];
                     if(!((this.atk2.effect == Attack.effectCanBePicked || this.atk2.effect >= Attack.effectHeal || this.atk2.effect == Attack.effectAttackToCatch) && this.co1.type != Spt.HUMAN || this.atk2.effect == Attack.effectAttackItemOnly && this.co1.ite_type != C._itemType_blast || this.atk2.effect == Attack.effectAttackNonBlastOnly && this.co1.ite_type == C._itemType_blast))
                     {
                        if(this.atk2.aaa)
                        {
                           if(!this.CheckAttackAttack2())
                           {
                              return false;
                           }
                        }
                     }
                     --this.ai;
                  }
               }
            }
         }
         if(this.co2.aEnd)
         {
            return true;
         }
         if(this.co1.type == Spt.HORSE)
         {
            return true;
         }
         if(this.co1team != this.co2ateam || this.co1team == -1 || this.co1.cau != null)
         {
            if(this.co2.aOwner != this.co1 && this.co2.standOn != this.co1 && this.co1.standOn != this.co2)
            {
               if(this.co2.useAb)
               {
                  this.atkBx2 = this.co2.ab;
                  this.atk2 = Global.attack[this.atkBx2.ref];
                  if(!this.CheckAttackBody2())
                  {
                     return true;
                  }
               }
               this.ai = this.f2.attack.length - 1;
               while(this.ai >= 0)
               {
                  this.atkBx2 = this.f2.attack[this.ai] as Box;
                  this.atk2 = Global.attack[this.atkBx2.ref];
                  if(!((this.atk2.effect == Attack.effectCanBePicked || this.atk2.effect >= Attack.effectHeal) && this.co1.type != Spt.HUMAN || this.atk2.effect == Attack.effectAttackItemOnly && this.co1.ite_type != C._itemType_blast || this.atk2.effect == Attack.effectAttackNonBlastOnly && this.co1.ite_type == C._itemType_blast))
                  {
                     if(!this.CheckAttackBody2())
                     {
                        return true;
                     }
                  }
                  --this.ai;
               }
            }
         }
         return true;
      }
      
      private function CheckAttackAttack2() : Boolean
      {
         // method body index: 458 method index: 458
         if(this.co2facing == 0)
         {
            this.b2x1 = this.co2.ix + this.atkBx2.x1;
            this.b2x2 = this.co2.ix + this.atkBx2.x2;
         }
         else
         {
            this.b2x1 = this.co2.ix - this.atkBx2.x2;
            this.b2x2 = this.co2.ix - this.atkBx2.x1;
         }
         this.b2y1 = this.co2.iy + this.atkBx2.y1;
         this.b2y2 = this.co2.iy + this.atkBx2.y2;
         this.b2z1 = this.co2.iz + this.atkBx2.z1;
         this.b2z2 = this.co2.iz + this.atkBx2.z2;
         if(this.co1.useAb)
         {
            this.atkBx1 = this.co1.ab;
            this.atk1 = Global.attack[this.atkBx1.ref];
            if(this.atk1.aaa)
            {
               if(this.co1facing != this.co2facing || this.f1.atkXMirror || this.f2.atkXMirror || this.atk1.vx < 0 || this.atk2.vx < 0 || this.co1.ite_type == C._itemType_blast && this.co2.ite_type == C._itemType_blast || this.co1.ite_type == C._itemType_blast && (this.co2facing == 1 && this.co1.x - this.co1.vx <= this.co2.x - this.co2.vx || this.co2facing == 0 && this.co1.x - this.co1.vx >= this.co2.x - this.co2.vx) || this.co2.ite_type == C._itemType_blast && (this.co1facing == 1 && this.co2.x - this.co2.vx <= this.co1.x - this.co1.vx || this.co1facing == 0 && this.co2.x - this.co2.vx >= this.co1.x - this.co1.vx))
               {
                  if(!this.CheckAttackAttack3())
                  {
                     return false;
                  }
               }
            }
         }
         this.bi = this.f1.attack.length - 1;
         while(this.bi >= 0)
         {
            this.atkBx1 = this.f1.attack[this.bi] as Box;
            this.atk1 = Global.attack[this.atkBx1.ref];
            if(this.atk1.aaa)
            {
               if(!((this.atk1.effect == Attack.effectCanBePicked || this.atk1.effect >= Attack.effectHeal || this.atk1.effect == Attack.effectAttackToCatch) && this.co2.type != Spt.HUMAN || this.atk1.effect == Attack.effectAttackItemOnly && this.co2.ite_type != C._itemType_blast || this.atk1.effect == Attack.effectAttackNonBlastOnly && this.co2.ite_type == C._itemType_blast))
               {
                  if(this.co1facing != this.co2facing || this.f1.atkXMirror || this.f2.atkXMirror || this.atk1.vx < 0 || this.atk2.vx < 0 || this.co1.ite_type == C._itemType_blast && this.co2.ite_type == C._itemType_blast || this.co1.ite_type == C._itemType_blast && (this.co2facing == 1 && this.co1.x - this.co1.vx <= this.co2.x - this.co2.vx || this.co2facing == 0 && this.co1.x - this.co1.vx >= this.co2.x - this.co2.vx) || this.co2.ite_type == C._itemType_blast && (this.co1facing == 1 && this.co2.x - this.co2.vx <= this.co1.x - this.co1.vx || this.co1facing == 0 && this.co2.x - this.co2.vx >= this.co1.x - this.co1.vx))
                  {
                     if(!this.CheckAttackAttack3())
                     {
                        return false;
                     }
                  }
               }
            }
            --this.bi;
         }
         return true;
      }
      
      private function CheckAttackAttack3() : Boolean
      {
         // method body index: 459 method index: 459
         if(this.co1facing == 0)
         {
            this.b1x1 = this.co1.ix + this.atkBx1.x1;
            this.b1x2 = this.co1.ix + this.atkBx1.x2;
         }
         else
         {
            this.b1x1 = this.co1.ix - this.atkBx1.x2;
            this.b1x2 = this.co1.ix - this.atkBx1.x1;
         }
         this.b1y1 = this.co1.iy + this.atkBx1.y1;
         this.b1y2 = this.co1.iy + this.atkBx1.y2;
         this.b1z1 = this.co1.iz + this.atkBx1.z1;
         this.b1z2 = this.co1.iz + this.atkBx1.z2;
         if(this.b1x1 < this.b2x2 && this.b2x1 < this.b1x2 && this.b1y1 < this.b2y2 && this.b2y1 < this.b1y2 && this.b1z1 < this.b2z2 && this.b2z1 < this.b1z2)
         {
            if(this.co1.ite_type == C._itemType_blast)
            {
               if(this.co1.brkin0 > 0 && this.co2.brkin0 == 0)
               {
                  this.found2 = true;
                  this.co1.aEnd = true;
               }
               else
               {
                  this.found2 = false;
                  this.aedi = this.co1.aedList.length - 1;
                  while(this.aedi >= 0)
                  {
                     if(this.co1.aedList[this.aedi] as String == this.co2.id)
                     {
                        this.found2 = true;
                        break;
                     }
                     --this.aedi;
                  }
               }
               if(!this.found2)
               {
                  this.co1.aList.push(new AttackingInfo(this.atkBx1.ref,this.co2,this.b2x1,this.b2x2,((this.b1x1 + this.b1x2) / 2 * 1 + (this.b2x1 + this.b2x2) / 2 * 1) / 2,((this.b1z1 + this.b1z2) / 2 * 1 + (this.b2z1 + this.b2z2) / 2 * 1) / 2,((this.b1y1 + this.b1y2) / 2 * 1 + (this.b2y1 + this.b2y2) / 2 * 1) / 2,this.atkBx2.ref));
               }
               if(this.co2.brkin0 > 0 && this.co1.brkin0 == 0 && !this.co2.useAb)
               {
                  this.found1 = true;
                  this.co2.aEnd = true;
               }
               else
               {
                  this.found1 = false;
                  this.aedi = this.co2.aedList.length - 1;
                  while(this.aedi >= 0)
                  {
                     if(this.co2.aedList[this.aedi] as String == this.co1.id)
                     {
                        this.found1 = true;
                        break;
                     }
                     --this.aedi;
                  }
               }
               if(!this.found1)
               {
                  this.co2.aList.push(new AttackingInfo(this.atkBx2.ref,this.co1,this.b1x1,this.b1x2,((this.b1x1 + this.b1x2) / 2 * 1 + (this.b2x1 + this.b2x2) / 2 * 1) / 2,((this.b1z1 + this.b1z2) / 2 * 1 + (this.b2z1 + this.b2z2) / 2 * 1) / 2,((this.b1y1 + this.b1y2) / 2 * 1 + (this.b2y1 + this.b2y2) / 2 * 1) / 2,this.atkBx1.ref));
               }
               return false;
            }
            if(this.co2.brkin0 > 0 && this.co1.brkin0 == 0 && !this.co2.useAb)
            {
               this.found1 = true;
               this.co2.aEnd = true;
            }
            else
            {
               this.found1 = false;
               this.aedi = this.co2.aedList.length - 1;
               while(this.aedi >= 0)
               {
                  if(this.co2.aedList[this.aedi] as String == this.co1.id)
                  {
                     this.found1 = true;
                     break;
                  }
                  --this.aedi;
               }
            }
            if(!this.found1)
            {
               this.co2.aList.push(new AttackingInfo(this.atkBx2.ref,this.co1,this.b1x1,this.b1x2,((this.b1x1 + this.b1x2) / 2 * 1 + (this.b2x1 + this.b2x2) / 2 * 1) / 2,((this.b1z1 + this.b1z2) / 2 * 1 + (this.b2z1 + this.b2z2) / 2 * 1) / 2,((this.b1y1 + this.b1y2) / 2 * 1 + (this.b2y1 + this.b2y2) / 2 * 1) / 2,this.atkBx1.ref));
            }
            if(this.co1.brkin0 > 0 && this.co2.brkin0 == 0 && !this.co1.useAb)
            {
               this.found2 = true;
               this.co1.aEnd = true;
            }
            else
            {
               this.found2 = false;
               this.aedi = this.co1.aedList.length - 1;
               while(this.aedi >= 0)
               {
                  if(this.co1.aedList[this.aedi] as String == this.co2.id)
                  {
                     this.found2 = true;
                     break;
                  }
                  --this.aedi;
               }
            }
            if(!this.found2)
            {
               this.co1.aList.push(new AttackingInfo(this.atkBx1.ref,this.co2,this.b2x1,this.b2x2,((this.b1x1 + this.b1x2) / 2 * 1 + (this.b2x1 + this.b2x2) / 2 * 1) / 2,((this.b1z1 + this.b1z2) / 2 * 1 + (this.b2z1 + this.b2z2) / 2 * 1) / 2,((this.b1y1 + this.b1y2) / 2 * 1 + (this.b2y1 + this.b2y2) / 2 * 1) / 2,this.atkBx2.ref));
            }
            return false;
         }
         return true;
      }
      
      private function CheckAttackBody2() : Boolean
      {
         // method body index: 460 method index: 460
         if(this.co2facing == 0)
         {
            this.b2x1 = this.co2.ix + this.atkBx2.x1;
            this.b2x2 = this.co2.ix + this.atkBx2.x2;
         }
         else
         {
            this.b2x1 = this.co2.ix - this.atkBx2.x2;
            this.b2x2 = this.co2.ix - this.atkBx2.x1;
         }
         this.b2y1 = this.co2.iy + this.atkBx2.y1;
         this.b2y2 = this.co2.iy + this.atkBx2.y2;
         this.b2z1 = this.co2.iz + this.atkBx2.z1;
         this.b2z2 = this.co2.iz + this.atkBx2.z2;
         if(this.co1.invC != 0 && this.atk2.effect != Attack.effectCanBePicked && this.atk2.effect < Attack.effectHeal || !this.co1.hitable)
         {
            return true;
         }
         this.bi = this.f1.body.length - 1;
         while(this.bi >= 0)
         {
            this.bdy = this.f1.body[this.bi] as Body;
            if(!(this.bdy.g0 < 0 && this.atk2.effect != Attack.effectCanBePicked && this.atk2.effect < Attack.effectHeal))
            {
               if(this.co1facing == 0)
               {
                  this.b1x1 = this.co1.ix + this.bdy.x1;
                  this.b1x2 = this.co1.ix + this.bdy.x2;
               }
               else
               {
                  this.b1x1 = this.co1.ix - this.bdy.x2;
                  this.b1x2 = this.co1.ix - this.bdy.x1;
               }
               this.b1y1 = this.co1.iy + this.bdy.y1;
               this.b1y2 = this.co1.iy + this.bdy.y2;
               this.b1z1 = this.co1.iz + this.bdy.z1;
               this.b1z2 = this.co1.iz + this.bdy.z2;
               if(this.b1x1 < this.b2x2 && this.b2x1 < this.b1x2 && this.b1y1 < this.b2y2 && this.b2y1 < this.b1y2 && this.b1z1 < this.b2z2 && this.b2z1 < this.b1z2)
               {
                  this.aedi = this.co2.aedList.length - 1;
                  while(this.aedi >= 0)
                  {
                     if(this.co2.aedList[this.aedi] as String == this.co1.id)
                     {
                        return false;
                     }
                     --this.aedi;
                  }
                  if(this.co2.useAb && this.co2.ite_type == C._itemType_blast && this.co2.landBreak)
                  {
                     this.co2.aList.push(new AttackingInfo(this.atkBx2.ref,this.co1,this.b1x1,this.b1x2,this.co2.x,this.co2.z,this.co2.y));
                  }
                  else if(this.co1.ite_type < C._itemType_castle)
                  {
                     this.co2.aList.push(new AttackingInfo(this.atkBx2.ref,this.co1,this.b1x1,this.b1x2,((this.b1x1 + this.b1x2) / 2 + (this.b2x1 + this.b2x2) / 2) / 2,((this.b1z1 + this.b1z2) / 2 * 1.3 + (this.b2z1 + this.b2z2) / 2 * 0.7) / 2,((this.b1y1 + this.b1y2) / 2 * 1.3 + (this.b2y1 + this.b2y2) / 2 * 0.7) / 2));
                  }
                  else if(this.co2.facing == 1)
                  {
                     this.co2.aList.push(new AttackingInfo(this.atkBx2.ref,this.co1,this.b1x1,this.b1x2,(this.b2x1 * 2 + this.b2x2) / 3,(this.b2z1 + this.b2z2) / 2,(this.b2y1 + this.b2y2) / 2));
                  }
                  else
                  {
                     this.co2.aList.push(new AttackingInfo(this.atkBx2.ref,this.co1,this.b1x1,this.b1x2,(this.b2x1 + this.b2x2 * 2) / 3,(this.b2z1 + this.b2z2) / 2,(this.b2y1 + this.b2y2) / 2));
                  }
                  return false;
               }
            }
            --this.bi;
         }
         return true;
      }
      
      private function CheckRepel(param1:Obj, param2:Obj) : void
      {
         // method body index: 461 method index: 461
         if(!param1.repelable || !param2.repelable || param1.ite == param2 || param2.ite == param1)
         {
            return;
         }
         if(param1.obstacle && param2.type != Spt.HUMAN || param2.obstacle && param1.type != Spt.HUMAN)
         {
            return;
         }
         if(param1.isSoldier != param2.isSoldier && param1.team == param2.team)
         {
            return;
         }
         this.of1 = param1.f;
         this.of2 = param2.f;
         if(this.of1.body.length == 0 || this.of2.body.length == 0)
         {
            return;
         }
         this.ob1 = this.of1.body[0] as Body;
         this.ob2 = this.of2.body[0] as Body;
         if(param1.type == Spt.HUMAN && param2.type == Spt.HUMAN)
         {
            if(param1.stun > 5 || param2.stun > 5 || this.ob1.g0 < 0 || this.ob2.g0 < 0)
            {
               return;
            }
         }
         else
         {
            if(param2.ite_type > C._itemType_castle && (param1.type == Spt.HORSE || param1.type == Spt.HUMAN))
            {
               if((param1 as ObjH).rod != null)
               {
                  (param1 as ObjH).rod.stucking = 10;
               }
               (param1 as ObjH).stucking = 10;
            }
            else if(param1.ite_type > C._itemType_castle && (param2.type == Spt.HORSE || param2.type == Spt.HUMAN))
            {
               if((param2 as ObjH).rod != null)
               {
                  (param2 as ObjH).rod.stucking = 10;
               }
               (param2 as ObjH).stucking = 10;
            }
            if(param1.ite_type == C._itemType_gate || param2.ite_type == C._itemType_gate || param1.ite_type == C._itemType_fence || param2.ite_type == C._itemType_fence)
            {
               if(param1.team == param2.team)
               {
                  return;
               }
               if(param1.ite_type >= C._itemType_gate && param2.ite_type >= C._itemType_gate)
               {
                  return;
               }
               if(param2.type == Spt.HUMAN || param2.type == Spt.HORSE)
               {
                  if((param2 as ObjH).rod != null && (param2 as ObjH).rod.con < 0)
                  {
                     (param2 as ObjH).rod.tg = param1;
                  }
                  else if(param2.con < 0)
                  {
                     (param2 as ObjH).tg = param1;
                  }
               }
               else if(param1.type == Spt.HUMAN || param1.type == Spt.HORSE)
               {
                  if((param1 as ObjH).rod != null && (param1 as ObjH).rod.con < 0)
                  {
                     (param1 as ObjH).rod.tg = param2;
                  }
                  else if(param1.con < 0)
                  {
                     (param1 as ObjH).tg = param2;
                  }
               }
            }
         }
         this.tw = (this.ob1.w + this.ob2.w) * 0.425;
         this.tt = (this.ob1.t + this.ob2.t) * 0.4;
         this.th = (this.ob1.h + this.ob2.h) * 0.5;
         if(param1.facing == 0)
         {
            this.diffX = param1.ix + this.ob1.cx;
         }
         else
         {
            this.diffX = param1.ix - this.ob1.cx;
         }
         if(param2.facing == 0)
         {
            this.diffX -= param2.ix + this.ob2.cx;
         }
         else
         {
            this.diffX -= param2.ix - this.ob2.cx;
         }
         this.diffY = param1.iy + this.ob1.cy - (param2.iy + this.ob2.cy);
         this.diffZ = param1.iz - param2.iz;
         if(this.diffX == 0)
         {
            this.diffX = 1;
         }
         this.diffS = Math.abs(this.diffZ * this.tw / this.tt / this.diffX);
         if(this.tw > this.diffX && this.tw > -this.diffX && this.tt > this.diffZ && this.tt > -this.diffZ && this.th > this.diffY && this.th > -this.diffY)
         {
            if(this.tt - 20 > this.diffZ && this.tt - 20 > -this.diffZ)
            {
               if(!(param1 is ObjI) || !(param2 is ObjI) || this.tw * 0.45 > this.diffX && this.tw * 0.45 > -this.diffX)
               {
                  if(param2.standable && param1.hdr == null && (param2.ai == C._ground || param2.ai == C._held))
                  {
                     if(this.CheckLand(param1,param2,this.ob2.y1,this.ob2.y2))
                     {
                        return;
                     }
                  }
                  if(param1.standable && param2.hdr == null && (param1.ai == C._ground || param1.ai == C._held))
                  {
                     if(this.CheckLand(param2,param1,this.ob1.y1,this.ob1.y2))
                     {
                        return;
                     }
                  }
               }
            }
            if(param1 is ObjH && param2 is ObjH)
            {
               this.oh1 = param1 as ObjH;
               this.oh2 = param2 as ObjH;
               if(!this.oh2.wasHorse && this.CheckCatch(this.oh1,this.oh2))
               {
                  return;
               }
               if(!this.oh1.wasHorse && this.CheckCatch(this.oh2,this.oh1))
               {
                  return;
               }
               if(this.oh2.type == Spt.HORSE && this.CheckRide(this.oh1,this.oh2))
               {
                  return;
               }
               if(this.oh1.type == Spt.HORSE && this.CheckRide(this.oh2,this.oh1))
               {
                  return;
               }
            }
            this.w1 = param2.weight / (param1.weight + param2.weight);
            this.w2 = 1 - this.w1;
            if(this.diffS < 1.42857 && (param2.ite_type >= C._itemType_castle || (param1.ati != C._attack || param1.ai < C._dash_attack || param1.ai > C._dash_back_attack)) && (param1.ite_type >= C._itemType_castle || (param2.ati != C._attack || param2.ai < C._dash_attack || param2.ai > C._dash_back_attack)) && (param1.team != param2.team || param1.ite_type < C._itemType_castle && param2.ite_type < C._itemType_castle))
            {
               if(this.diffX > 0)
               {
                  this.diffX = this.tw - this.diffX;
                  if(this.diffX > 50)
                  {
                     this.diffX = 50;
                  }
                  if(param2.hdr == null || param2.facing == 0)
                  {
                     param1.ax += this.diffX * this.w1;
                  }
                  if(param1.hdr == null || param1.facing == 1)
                  {
                     param2.ax -= this.diffX * this.w2;
                  }
               }
               else
               {
                  this.diffX = -this.diffX - this.tw;
                  if(this.diffX < -50)
                  {
                     this.diffX = -50;
                  }
                  if(param2.hdr == null || param2.facing == 1)
                  {
                     param1.ax += this.diffX * this.w1;
                  }
                  if(param1.hdr == null || param1.facing == 0)
                  {
                     param2.ax -= this.diffX * this.w2;
                  }
                  if(param1.ite_type >= C._itemType_castle && (param1.ite_type == C._itemType_fence || param1.ite_type == C._itemType_gate) && (param2.type == Spt.HUMAN || param2.type == Spt.HORSE))
                  {
                     if(param1.ite_type == C._itemType_fence)
                     {
                        param2.vx = 0;
                        param2.vz = 0;
                     }
                     if(param2.ai == C._run && param2.ati == C._basic && (param2.facing == 0 && param1.x > param2.x || param2.facing == 1 && param1.x < param2.x))
                     {
                        if(param2.type == Spt.HORSE && param2.HQ > 0)
                        {
                           param2.SetA(C._nor,C._hurt,C._getup);
                        }
                        else
                        {
                           param2.SetA(param2.agi,C._basic,C._run_stop);
                        }
                     }
                  }
                  else if(param2.ite_type >= C._itemType_castle && (param2.ite_type == C._itemType_fence || param2.ite_type == C._itemType_gate) && (param1.type == Spt.HUMAN || param1.type == Spt.HORSE))
                  {
                     if(param2.ite_type == C._itemType_fence)
                     {
                        param1.vx = 0;
                        param1.vz = 0;
                     }
                     if(param1.ai == C._run && param1.ati == C._basic && (param1.facing == 0 && param2.x > param1.x || param1.facing == 1 && param2.x < param1.x))
                     {
                        if(param1.type == Spt.HORSE && param1.HQ > 0)
                        {
                           param1.SetA(C._nor,C._hurt,C._getup);
                        }
                        else
                        {
                           param1.SetA(param1.agi,C._basic,C._run_stop);
                        }
                     }
                  }
               }
            }
            if(this.diffS > 0.7 || (param1.isSoldier || param2.isSoldier || Global.storyMode && param1.team == 0 && param2.team == 0) || param1.rod != null && param1.standOn == null && param1.vy == 0 && (param2.ite_type != C._itemType_gate && param2.ite_type != C._itemType_fence) || param2.rod != null && param2.standOn == null && param2.vy == 0 && (param1.ite_type != C._itemType_gate && param1.ite_type != C._itemType_fence) || param1.a.special == C._spec_runVx || param2.a.special == C._spec_runVx || param1.f.fSpec == C._fSpec_noFriction || param2.f.fSpec == C._fSpec_noFriction || param1.ite_type >= C._itemType_castle && (param1.ite_type != C._itemType_gate && param1.ite_type != C._itemType_fence) || param2.ite_type >= C._itemType_castle && (param2.ite_type != C._itemType_gate && param2.ite_type != C._itemType_fence))
            {
               if(this.diffZ > 0)
               {
                  this.diffZ = this.tt - this.diffZ;
                  if(this.diffZ > 35)
                  {
                     this.diffZ = 35;
                  }
                  param1.az += this.diffZ * this.w1;
                  param2.az -= this.diffZ * this.w2;
               }
               else
               {
                  this.diffZ = -this.diffZ - this.tt;
                  if(this.diffZ < -35)
                  {
                     this.diffZ = -35;
                  }
                  param1.az += this.diffZ * this.w1;
                  param2.az -= this.diffZ * this.w2;
               }
            }
            if(param1.stucking > 0 && param2.stucking < 0)
            {
               param2.stucking = 10;
            }
            if(param2.stucking > 0 && param1.stucking < 0)
            {
               param1.stucking = 10;
            }
         }
      }
      
      private function CheckLand(param1:Obj, param2:Obj, param3:int, param4:int) : Boolean
      {
         // method body index: 462 method index: 462
         this._o1f = param1.f;
         this._o2f = param2.f;
         this._o1FootY = param1.iy + (this._o1f.onGround ? 0 : this._o1f.footY);
         if(this._o1FootY - param1.vy < param2.iy)
         {
            this.preLandY = param2.iy + param3;
            if(param1.landY >= this.preLandY || param1.standOn0 == param2)
            {
               param1.landY = this.preLandY;
               if(this._o1FootY >= this.preLandY || param1.standOn0 == param2)
               {
                  if(param2.standedBy == null)
                  {
                     param2.standedBy = new Array();
                  }
                  param1.standOn = param2;
                  if(param1.ite != null)
                  {
                     param1.ite.standOn = param2;
                     param2.standedBy.push(param1.ite);
                  }
                  if(param1.rod != null)
                  {
                     param1.rod.standOn = param2;
                     param2.standedBy.push(param1.rod);
                  }
                  param2.standedBy.push(param1);
               }
            }
            return true;
         }
         return false;
      }
      
      private function CheckRide(param1:ObjH, param2:ObjH) : Boolean
      {
         // method body index: 463 method index: 463
         if(param1.type == Spt.HUMAN && this.clock > param1.lastRide + 45 && param2.rod == null && param1.ati == C._basic && !param1.isSoldier && param2.horseOwner == null && (param1.ai == C._run || param1.ai == C._sky_roll || param1.ai >= C._jump_start && param1.ai <= C._dash_air_back && !param1.f.onGround || param1.ai == C._walk && (param1.z > param2.z && param1.keyS2 == "uu" || param1.z < param2.z && param1.keyS2 == "dd" || param1.con >= 0)) && (param1.agi <= C._gua || param1.agi == C._cat))
         {
            if(param1.rideAg != null)
            {
               param1.aList.push(new AttackingInfo(Global.atk_ride,param2,param1.ix,param1.ix,param1.ix,param1.iz,param1.iy));
               return true;
            }
         }
         return false;
      }
      
      private function CheckCatch(param1:ObjH, param2:ObjH) : Boolean
      {
         // method body index: 464 method index: 464
         if(((param2.ai == C._dizzy || param2.ai == C._breakguard || param2.ai == C._hit3 || param2.ai == C._hit3_back) && param2.ati == C._hurt || (param1.walkGrab && param2.isSoldier && (param2.ati != C._hurt || param2.ai < C._fall1 || param2.ai > C._lie) && (param2.ati != C._attack && param2.ati != C._custom || (param1.facing == param2.facing && (param1.facing == 0 && param1.x < param2.x) || param1.facing == 1 && param1.x > param2.x)) || param2.brkin > param1.brkin && param2.ati == C._basic && param2.ai <= C._walk) && param2.invC == 0) && (param1.ai == C._walk || param1.ai == C._run) && param1.ati == C._basic && param1.agi <= C._gua && (param1.team != param2.team || param1.team == -1))
         {
            if(param1.pL && param1.ix > param2.ix || param1.pR && param1.ix < param2.ix || param1.pD && param1.iz < param2.iz || param1.pU && param1.iz < param2.iz)
            {
               if(param1.catchAg != null)
               {
                  param1.aList.push(new AttackingInfo(Global.atk_catch,param2,param1.ix,param1.ix,param1.ix,param1.iz,param1.iy));
                  return true;
               }
            }
         }
         return false;
      }
      
      public function AddObjI(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : ObjI
      {
         // method body index: 465 method index: 465
         var _loc8_:ObjI = null;
         this.tempID = "" + nextObjID++;
         _loc8_ = new ObjI(this.tempID,this,Global.sptHash["item"],"",param7);
         this.objHash[this.tempID] = _loc8_;
         _loc8_.ix = _loc8_.x = param3;
         _loc8_.iy = _loc8_.y = param5;
         _loc8_.iz = _loc8_.z = param4;
         _loc8_.facing = param6;
         _loc8_.SetA(param1,C._basic,param2);
         _loc8_.setAGProperties();
         if(_loc8_.ite_type == C._itemType_effect)
         {
            this.objZ.push(_loc8_);
            _loc8_.inObjZ = true;
         }
         else
         {
            this.obj.push(_loc8_);
            _loc8_.inObj = true;
            this.objZ.push(_loc8_);
            _loc8_.inObjZ = true;
         }
         return _loc8_;
      }
      
      public function AddObjI_not_inobj(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : ObjI
      {
         // method body index: 466 method index: 466
         var _loc8_:ObjI = null;
         this.tempID = "" + nextObjID++;
         _loc8_ = new ObjI(this.tempID,this,Global.sptHash["item"],"",param7);
         this.objHash[this.tempID] = _loc8_;
         _loc8_.ix = _loc8_.x = param3;
         _loc8_.iy = _loc8_.y = param5;
         _loc8_.iz = _loc8_.z = param4;
         _loc8_.facing = param6;
         _loc8_.SetA(param1,C._basic,param2);
         _loc8_.setAGProperties();
         this.objZ.push(_loc8_);
         _loc8_.inObjZ = true;
         return _loc8_;
      }
      
      public function AddObjT(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Number, param7:String, param8:Boolean, param9:Boolean = false) : ObjE
      {
         // method body index: 467 method index: 467
         var _loc10_:ObjE = null;
         if(param9)
         {
            if(this.lotx == param2 && this.lotfi == param1 && this.loty == param4 && this.lotz == param3)
            {
               return null;
            }
            this.lotx = param2;
            this.loty = param4;
            this.lotz = param3;
            this.lotfi = param1;
         }
         _loc10_ = new ObjE("",this,Global.sptHash["global"],param6,param7);
         if(param8)
         {
            this.objZ.push(_loc10_);
            _loc10_.inObjZ = true;
         }
         else
         {
            this.objT.push(_loc10_);
         }
         _loc10_.ix = _loc10_.x = param2;
         _loc10_.iy = _loc10_.y = param4;
         _loc10_.iz = _loc10_.z = param3;
         _loc10_.facing = param5;
         _loc10_.startFi = param1;
         _loc10_.fi = param1;
         _loc10_.f = _loc10_.spt.frame[param1] as Frame;
         if(_loc10_.f.allowKeyTrigger)
         {
            _loc10_.wontSkip = true;
         }
         return _loc10_;
      }
      
      public function AddObj(param1:Class, param2:String, param3:String, param4:int, param5:int, param6:int, param7:int, param8:int, param9:int, param10:String = "com", param11:String = null) : String
      {
         // method body index: 468 method index: 468
         param11 = "" + nextObjID++;
         if(Global.sptHash[param2] == null)
         {
            trace("Error! Sprite: \'" + param2 + "\' undefined.");
         }
         this.newObj = new param1(param11,this,Global.sptHash[param2],param10,param7,param8,param9);
         this.objHash[param11] = this.newObj;
         this.obj.push(this.newObj);
         this.newObj.inObj = true;
         this.objZ.push(this.newObj);
         this.newObj.inObjZ = true;
         this.newObj.appearance = param3;
         this.newObj.ix = this.newObj.x = param4;
         this.newObj.iz = this.newObj.z = param5;
         this.newObj.facing = param6;
         return param11;
      }
      
      public function RemoveObjFromObjAndObjZ(param1:Obj, param2:int = -1) : void
      {
         // method body index: 469 method index: 469
         param1.deleted = true;
         if(this.objHash[param1.id] != null)
         {
            delete this.objHash[param1.id];
         }
         if(param1.inObjZ)
         {
            if(param2 == -1)
            {
               this.ri = this.objZ.length - 1;
               while(this.ri >= 0)
               {
                  if(this.objZ[this.ri] as Obj == param1)
                  {
                     this.objZ.splice(this.ri,1);
                     break;
                  }
                  --this.ri;
               }
            }
            else
            {
               this.objZ.splice(param2,1);
            }
         }
         param1.inObjZ = false;
         if(param1.inObj)
         {
            this.ri = this.obj.length - 1;
            while(this.ri >= 0)
            {
               if(this.obj[this.ri] as Obj == param1)
               {
                  this.obj.splice(this.ri,1);
                  break;
               }
               --this.ri;
            }
         }
         param1.inObj = false;
         this.ri = this.objZ_backup.length - 1;
         while(this.ri >= 0)
         {
            if(this.objZ_backup[this.ri] as Obj == param1)
            {
               this.objZ_backup.splice(this.ri,1);
               break;
            }
            --this.ri;
         }
         this.ri = this.obj_backup.length - 1;
         while(this.ri >= 0)
         {
            if(this.obj_backup[this.ri] as Obj == param1)
            {
               this.obj_backup.splice(this.ri,1);
               break;
            }
            --this.ri;
         }
      }
      
      public function RemoveObjFromObjZ(param1:Obj, param2:int = -1) : void
      {
         // method body index: 470 method index: 470
         param1.deleted = true;
         if(this.objHash[param1.id] != null)
         {
            delete this.objHash[param1.id];
         }
         if(param1.inObjZ)
         {
            if(param2 == -1)
            {
               this.ri = this.objZ.length - 1;
               while(this.ri >= 0)
               {
                  if(this.objZ[this.ri] as Obj == param1)
                  {
                     this.objZ.splice(this.ri,1);
                     break;
                  }
                  --this.ri;
               }
            }
            else
            {
               this.objZ.splice(param2,1);
            }
         }
         param1.inObjZ = false;
      }
      
      public function RemoveObjFromObj(param1:Obj) : void
      {
         // method body index: 471 method index: 471
         if(param1.inObj)
         {
            this.ri = this.obj.length - 1;
            while(this.ri >= 0)
            {
               if(this.obj[this.ri] as Obj == param1)
               {
                  this.obj.splice(this.ri,1);
                  break;
               }
               --this.ri;
            }
         }
         param1.inObj = false;
      }
      
      public function AddObjToObj(param1:Obj) : void
      {
         // method body index: 472 method index: 472
         if(!param1.inObj)
         {
            this.obj.push(param1);
            param1.inObj = true;
         }
      }
      
      public function AddObjToObjRecy(param1:ObjH) : void
      {
         // method body index: 473 method index: 473
         param1.Reset();
         this.objRecy.push(param1);
      }
      
      public function CreateObjH(param1:String, param2:int = -1, param3:int = -1, param4:int = -1, param5:int = 800, param6:int = 600, param7:int = 0, param8:String = "com") : ObjH
      {
         // method body index: 474 method index: 474
         var _loc9_:String = null;
         var _loc10_:ObjH = null;
         _loc9_ = this.AddObj(ObjH,param1,"",param5,param6,param7,param2,param3,param4,param8);
         _loc10_ = this.objHash[_loc9_] as ObjH;
         _loc10_.SetA(C._nor,C._basic,C._stand);
         if(_loc10_.type == Spt.HUMAN || _loc10_.type == Spt.HORSE)
         {
            _loc10_.mapC = this.mapC;
            this.mapC = (this.mapC + 1) % mapC_;
            if(this.mapC == 0)
            {
               this.mapC = 1;
            }
         }
         else
         {
            _loc10_.mapC = -1;
         }
         return _loc10_;
      }
      
      public function CreateObjI(param1:String, param2:int = -1, param3:int = -1, param4:int = 800, param5:int = 0, param6:int = 600, param7:int = 0, param8:String = "com") : ObjI
      {
         // method body index: 475 method index: 475
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:ObjI = null;
         var _loc12_:int = 0;
         _loc9_ = "item";
         _loc10_ = this.AddObj(ObjI,_loc9_,"",param4,param6,param7,param2,param3,-1,param8);
         _loc11_ = this.objHash[_loc10_] as ObjI;
         _loc11_.y = param5;
         _loc12_ = C._nor;
         if(Global.iteHash[param1] != null)
         {
            _loc12_ = Global.iteHash[param1] as int;
         }
         _loc11_.SetA(_loc12_,C._basic,C._sky);
         _loc11_.setAGProperties();
         if(_loc11_.ite_type == C._itemType_column || _loc11_.ite_type == C._itemType_heavy || _loc11_.ite_type >= C._itemType_castle)
         {
            _loc11_.mapC = this.mapC;
            this.mapC = (this.mapC + 1) % mapC_;
            if(this.mapC == 0)
            {
               this.mapC = 1;
            }
         }
         else
         {
            _loc11_.mapC = -1;
         }
         return _loc11_;
      }
      
      public function ObjExists(param1:String) : Boolean
      {
         // method body index: 476 method index: 476
         var _loc2_:Obj = null;
         _loc2_ = this.objHash[param1] as Obj;
         if(_loc2_ != null)
         {
            return true;
         }
         return false;
      }
      
      private function FlipKey(param1:String) : String
      {
         // method body index: 477 method index: 477
         this.fkr = "";
         this.fi = 0;
         while(this.fi < param1.length)
         {
            this.fk = param1.charAt(this.fi);
            this.fkr += this.fk == "l" ? "r" : (this.fk == "r" ? "l" : this.fk);
            ++this.fi;
         }
         return this.fkr;
      }
      
      public function KeySynched() : Boolean
      {
         // method body index: 478 method index: 478
         var _loc1_:int = 0;
         var _loc2_:ManList = null;
         if(!Global.connecting)
         {
            this.mi = 0;
            while(this.mi < Global.manlist.length)
            {
               this.ml = Global.manlist[this.mi] as ManList;
               if(this.ml.exist && this.ml.mlo != null && this.ml.cid == Global.cid && this.ml.con >= 0)
               {
                  this.mobj = this.ml.mlo;
                  this.len = (this.ml.ks[this.clock] as String).length;
                  if(this.len > 0)
                  {
                     this.mobj.keyS_r = this.mobj.keyS_r.substr(this.len,10 - this.len) + this.ml.ks[this.clock];
                     this.mobj.keyS_l = this.mobj.keyS_l.substr(this.len,10 - this.len) + this.FlipKey(this.ml.ks[this.clock]);
                     this.mobj.keyS_changed = true;
                  }
                  if(this.mobj.keyP != this.ml.kp[this.clock])
                  {
                     this.mobj.keyP = this.ml.kp[this.clock];
                     this.mobj.keyP_changed = true;
                  }
                  this.mobj.keyL = this.mobj.keyL.slice(this.len,10);
                  this.ki = 0;
                  while(this.ki < this.len)
                  {
                     this.mobj.keyL.push(this.clock);
                     ++this.ki;
                  }
               }
               ++this.mi;
            }
            return true;
         }
         this.notSynched = false;
         this.mi = 0;
         while(this.mi < Global.manlist.length)
         {
            this.ml = Global.manlist[this.mi] as ManList;
            if(this.ml.exist && this.ml.mlo != null && this.ml.con >= 0)
            {
               this.mobj = this.ml.mlo;
               if(this.ml.read <= this.clock)
               {
                  if(this.clock < this.ml.klen)
                  {
                     ++this.ml.read;
                     this.len = (this.ml.ks[this.clock] as String).length;
                     if(this.len > 0)
                     {
                        this.mobj.keyS_r = this.mobj.keyS_r.substr(this.len,10 - this.len) + this.ml.ks[this.clock];
                        this.mobj.keyS_l = this.mobj.keyS_l.substr(this.len,10 - this.len) + this.FlipKey(this.ml.ks[this.clock]);
                        this.mobj.keyS_changed = true;
                     }
                     if(this.mobj.keyP != this.ml.kp[this.clock])
                     {
                        this.mobj.keyP = this.ml.kp[this.clock];
                        this.mobj.keyP_changed = true;
                     }
                     this.mobj.keyL = this.mobj.keyL.slice(this.len,10);
                     this.ki = 0;
                     while(this.ki < this.len)
                     {
                        this.mobj.keyL.push(this.clock);
                        ++this.ki;
                     }
                  }
                  else if(!(Global.client[this.ml.cid] as Client).online && this.clock > (Global.client[this.ml.cid] as Client).leave_f || (Global.client[this.ml.cid] as Client).page == "WAITROOM")
                  {
                     this.ml.exist = false;
                     this.mobj.con = -1;
                     if(Global.battleMode)
                     {
                        bt_with_human = [false,false,false,false];
                        _loc1_ = 0;
                        while(_loc1_ < Global.manlist.length)
                        {
                           _loc2_ = Global.manlist[_loc1_] as ManList;
                           if(_loc2_.exist && _loc2_.commander == -1 && _loc2_.con >= 0)
                           {
                              bt_with_human[_loc2_.team] = true;
                           }
                           _loc1_++;
                        }
                     }
                  }
                  else
                  {
                     this.notSynched = true;
                  }
               }
            }
            ++this.mi;
         }
         if(this.notSynched)
         {
            return false;
         }
         return true;
      }
      
      public function TryHireTroop(param1:int, param2:int, param3:Boolean = false) : void
      {
         // method body index: 479 method index: 479
         this.newtroop = (World.bt_troop[param1] as Array)[param2] as Bt_troop;
         if(this.newtroop != null && this.newtroop.reserved == 0 && this.newtroop.num == 0 && param2 >= 0 && param2 < (World.bt_hire_id[param1] as Array).length && Boolean(World.bt_exist[param1]))
         {
            if(World.bt_money[param1] >= World.bt_hire_price[param1][param2] * World.bt_battle_scale)
            {
               World.bt_money[param1] -= World.bt_hire_price[param1][param2] * World.bt_battle_scale;
               tempSpt = this.newtroop.spt;
               G.AddGameLog("<font color=\'#" + (param1 == 0 ? "4f9bff" : (param1 == 1 ? "FF7777" : (param1 == 2 ? "99FF99" : "FFDD99"))) + "\'>" + Global.GetWord(param1 == Global.battleLocalTeam ? "_you_" : (Global.battleLocalTeam >= 0 && World.bt_team[param1] == World.bt_team[Global.battleLocalTeam] ? "_ally_" : "_enemy_")) + "</font>" + Global.GetWord("hired") + "<font color=\'#" + (param1 == 0 ? "4f9bff" : (param1 == 1 ? "FF7777" : (param1 == 2 ? "99FF99" : "FFDD99"))) + "\'>" + Global.GetWord(this.newtroop.spt_id) + (this.newtroop.h == null ? "" : (this.newtroop.h == "h" ? Global.GetWord("_horse") : (this.newtroop.h == "m" ? Global.GetWord("_monster") : Global.GetWord("_triceratops")))) + "</font>" + (param3 ? Global.GetWord("auto") : ""),param1 == 0 ? 1 : 0);
               this.newtroop.reborn_period = 4 * 33;
               this.newtroop.reserved = bt_soldier_num;
               if(param1 == 0)
               {
                  if(this.last_hire_t != this.clock)
                  {
                     (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
                     this.last_hire_t = this.clock;
                  }
               }
               this.templist = [];
               this.mj = 0;
               while(this.mj < (World.bt_troop[param1] as Array).length)
               {
                  if(((World.bt_troop[param1] as Array)[this.mj] as Bt_troop).troop_type == C._troopType_hero)
                  {
                     this.templist.push(((World.bt_troop[param1] as Array)[this.mj] as Bt_troop).obj_list[0]);
                  }
                  ++this.mj;
               }
               this.mj = 0;
               while(this.mj < bt_soldier_onfield_num)
               {
                  this.newO = this.CreateObjH(tempSpt.id,World.bt_team[param1],-1,-1,0,0,0,"");
                  this.newO.invC = -60;
                  this.newO.bt_team = param1;
                  this.newO.x = this.newO.ix = (this.bg.keypoint[(this.bg.team_ai[param1] as Bg_team_ai).start_pt] as Bg_keypoint).x;
                  this.newO.z = this.newO.iz = (this.bg.keypoint[(this.bg.team_ai[param1] as Bg_team_ai).start_pt] as Bg_keypoint).z;
                  if(this.newO.x < this.bg.w2 / 2)
                  {
                     this.newO.facing = 0;
                     this.newO.x -= 350;
                  }
                  else
                  {
                     this.newO.facing = 1;
                     this.newO.x += 350;
                  }
                  if(param1 == 0)
                  {
                     if(Global.playing_act == 0)
                     {
                        this.newO.SetLevel(World.bt_soldier_lev + 2.5);
                     }
                     else if(Global.playing_act == 1)
                     {
                        this.newO.SetLevel(World.bt_soldier_lev + 2.1);
                     }
                     else if(Global.playing_act == 2)
                     {
                        this.newO.SetLevel(World.bt_soldier_lev + 1.8);
                     }
                     else if(Global.playing_act == 3)
                     {
                        this.newO.SetLevel(World.bt_soldier_lev + 1.55);
                     }
                     else if(Global.playing_act == 4)
                     {
                        this.newO.SetLevel(World.bt_soldier_lev + 1.3);
                     }
                     else if(Global.playing_act == 5)
                     {
                        this.newO.SetLevel(World.bt_soldier_lev + 1);
                     }
                     else if(Global.playing_act >= 6)
                     {
                        this.newO.SetLevel(World.bt_soldier_lev + 0.5);
                     }
                  }
                  else
                  {
                     this.newO.SetLevel(World.bt_soldier_lev);
                  }
                  if(this.newO.mMp < 500)
                  {
                     this.newO.mp = this.newO.mMp = 500;
                  }
                  this.newO.commanderObj = this.templist[this.mj % this.templist.length];
                  this.newO.half_i = this.mj % 2 + 1;
                  if(param1 == 0)
                  {
                     if(this.newO.half_i == 2)
                     {
                        this.newO.goAI = last_command_ai;
                        this.newO.gox = last_command_x;
                        this.newO.goz = last_command_y;
                        this.newO.gor = last_command_r;
                     }
                     if(this.newO.half_i == 1)
                     {
                        this.newO.goAI = last_command_ai_half;
                        this.newO.gox = last_command_x_half;
                        this.newO.goz = last_command_y_half;
                        this.newO.gor = last_command_r_half;
                     }
                     if(this.newO.goAI == ObjH.cmd_KeepClose)
                     {
                        this.newO.goAI = ObjH.cmd_Come;
                     }
                  }
                  this.newO.listenAllHuman = true;
                  this.newO.bt_troop = this.newtroop;
                  this.newO.LabelBig = -2;
                  if(tempSpt.hasHorse || World.bt_hire_h[param1][param2] != null)
                  {
                     this.newO2 = this.CreateObjH(World.bt_hire_h[param1][param2] == "m" ? "horse_monster" : (World.bt_hire_h[param1][param2] == "t" ? "horse_triceratops" : "horse"),-1,-1,-1,this.newO.x,this.newO.z,this.newO.facing,"");
                     this.newO2.SetApp("a");
                     this.newO.rid = this.newO2;
                     this.newO2.rod = this.newO;
                     this.newO2.str = this.newO.str;
                     this.newO2.team = this.newO.team;
                     this.newO2.aTeam = this.newO.team;
                     this.newO2.invC = -120;
                     this.newO.SetA(C._rid,C._basic,C._stand);
                     if(tempSpt.isSoldier)
                     {
                        this.newO.ownHorse = this.newO2;
                        this.newO2.horseOwner = this.newO;
                        this.newO2.quiet = true;
                        this.newO2.disableDust = true;
                     }
                  }
                  this.newO.SetApp(String.fromCharCode(97 + param1));
                  this.newtroop.obj_list.push(this.newO);
                  --this.newtroop.reserved;
                  ++this.newtroop.num;
                  ++this.mj;
               }
               this.templist = [];
               World.bt_hired_no[param1] = 0;
               this.mj = 0;
               while(this.mj < World.bt_hire_id[param1].length)
               {
                  this.temptroop = (World.bt_troop[param1] as Array)[this.mj] as Bt_troop;
                  if(this.temptroop.reserved > 0 || this.temptroop.num > 0)
                  {
                     ++World.bt_hired_no[param1];
                  }
                  ++this.mj;
               }
               this.temptroop = null;
            }
         }
      }
      
      public function StrikeBack(param1:int) : void
      {
         // method body index: 480 method index: 480
         this.AlertPush(7159,Global.GetWord("enemy_strikesback"),param1 == 0 ? 5217279 : (param1 == 1 ? 16742263 : (param1 == 2 ? 10092441 : 16768409)),false);
         if(this.last_hire_t != this.clock)
         {
            (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
            this.last_hire_t = this.clock;
         }
         if(Global.playing_act <= 1)
         {
            this.tempj = 3;
         }
         else if(Global.playing_act <= 2)
         {
            this.tempj = 4;
         }
         else
         {
            this.tempj = 100;
         }
         aoi = 0;
         while(aoi < (World.bt_troop[param1] as Array).length && aoi < this.tempj)
         {
            this.newtroop = (World.bt_troop[param1] as Array)[aoi] as Bt_troop;
            if(this.newtroop.reserved + this.newtroop.num < bt_soldier_onfield_num)
            {
               World.bt_money[param1] += this.newtroop.refill_price;
            }
            else if(this.newtroop.reserved + this.newtroop.num < 12)
            {
               this.newtroop.reserved = 12 - this.newtroop.num;
            }
            ++aoi;
         }
         this.r1 = this.objZ.length - 1;
         while(this.r1 >= 0)
         {
            this.ro1 = this.objZ[this.r1] as Obj;
            if(this.ro1.bt_team == param1 && this.ro1.type == Spt.HUMAN && this.ro1.bt_troop != null && this.ro1.bt_troop.troop_type == C._troopType_hero)
            {
               if(this.ro1.hp > 0)
               {
                  if(this.ro1.hp < this.ro1.mHpRed * 0.28)
                  {
                     this.ro1.hp = this.ro1.mHpRed * 0.28;
                  }
                  if(this.ro1.hp_add < 25)
                  {
                     this.ro1.hp_add = 25;
                  }
               }
               else if(this.ro1.bt_troop.reserved <= 0)
               {
                  this.ro1.bt_troop.born_time = this.clock - 999;
               }
            }
            --this.r1;
         }
         if(Global.playing_act == 0)
         {
            World.bt_money[param1] += 50;
         }
         else if(Global.playing_act == 1)
         {
            World.bt_money[param1] += 100;
         }
         else if(Global.playing_act == 2)
         {
            World.bt_money[param1] += 150;
         }
         else
         {
            World.bt_money[param1] += 200;
         }
      }
      
      public function AmbushOut(param1:int, param2:Boolean = false, param3:int = -1, param4:int = -1) : void
      {
         // method body index: 481 method index: 481
         this.last_ambush = this.clock;
         this.AlertPush(7159,param2 ? Global.GetWord("enemy_reinforcement") : Global.GetWord("enemy_ambush"),param1 == 0 ? 5217279 : (param1 == 1 ? 16742263 : (param1 == 2 ? 10092441 : 16768409)),false);
         if(this.last_hire_t != this.clock)
         {
            (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
            this.last_hire_t = this.clock;
         }
         this.tempj = 1;
         aoi = 0;
         while(aoi < (World.bt_troop[param1] as Array).length && aoi < this.tempj)
         {
            this.newtroop = (World.bt_troop[param1] as Array)[aoi] as Bt_troop;
            if(this.newtroop.reserved + this.newtroop.num < bt_soldier_onfield_num)
            {
               World.bt_money[param1] += this.newtroop.refill_price;
            }
            else if(this.newtroop.reserved + this.newtroop.num < 12)
            {
               this.newtroop.reserved = 12 - this.newtroop.num;
            }
            ++aoi;
         }
         this.r1 = this.objZ.length - 1;
         while(this.r1 >= 0)
         {
            this.ro1 = this.objZ[this.r1] as Obj;
            if(this.ro1.bt_team == param1 && this.ro1.type == Spt.HUMAN && this.ro1.bt_troop != null && this.ro1.bt_troop.troop_type == C._troopType_hero)
            {
               if(this.ro1.hp > 0)
               {
                  if(this.ro1.hp < this.ro1.mHpRed * 0.28)
                  {
                     this.ro1.hp = this.ro1.mHpRed * 0.28;
                  }
                  if(this.ro1.hp_add < 25)
                  {
                     this.ro1.hp_add = 25;
                  }
               }
               else if(this.ro1.bt_troop.reserved <= 0)
               {
                  this.ro1.bt_troop.born_time = this.clock - 999;
               }
            }
            --this.r1;
         }
         do
         {
            if((World.bt_ambush_troop[param1] as Array)[0] is int)
            {
               (World.bt_ambush_troop[param1] as Array).shift();
            }
            else
            {
               this.newtroop = (World.bt_ambush_troop[param1] as Array)[0] as Bt_troop;
               (World.bt_ambush_troop[param1] as Array).shift();
               if(this.newtroop != null && Boolean(World.bt_exist[param1]))
               {
                  tempSpt = this.newtroop.spt;
                  this.templist = [];
                  this.mj = 0;
                  while(this.mj < (World.bt_troop[param1] as Array).length)
                  {
                     if(((World.bt_troop[param1] as Array)[this.mj] as Bt_troop).troop_type == C._troopType_hero)
                     {
                        this.templist.push(((World.bt_troop[param1] as Array)[this.mj] as Bt_troop).obj_list[0]);
                     }
                     ++this.mj;
                  }
                  this.mj = 0;
                  while(this.mj < bt_soldier_onfield_num)
                  {
                     this.newO = this.CreateObjH(tempSpt.id,World.bt_team[param1],-1,-1,0,0,0,"");
                     this.newO.invC = -60;
                     this.newO.bt_team = param1;
                     if(param3 != -1)
                     {
                        this.newO.x = param3 + Math.random() * 2000 - 1000;
                        this.newO.z = param4 + Math.random() * 1000 - 500;
                        if(this.newO.x < this.bg.w2 / 2)
                        {
                           this.newO.facing = 0;
                        }
                        else
                        {
                           this.newO.facing = 1;
                        }
                        this.newO.ix = this.newO.x;
                     }
                     else if(param2)
                     {
                        this.newO.x = (this.bg.keypoint[(this.bg.team_ai[param1] as Bg_team_ai).start_pt] as Bg_keypoint).x;
                        this.newO.z = this.newO.iz = (this.bg.keypoint[(this.bg.team_ai[param1] as Bg_team_ai).start_pt] as Bg_keypoint).z;
                        if(this.newO.x < this.bg.w2 / 2)
                        {
                           this.newO.facing = 0;
                           this.newO.x += 1000;
                        }
                        else
                        {
                           this.newO.facing = 1;
                           this.newO.x -= 1000;
                        }
                        this.newO.ix = this.newO.x;
                     }
                     else
                     {
                        if(this.mj % 2 == 0)
                        {
                           this.newO.x = this.newO.ix = this.sclX2 + 200;
                           this.newO.facing = 1;
                        }
                        else
                        {
                           this.newO.x = this.newO.ix = this.sclX - 200;
                           this.newO.facing = 0;
                        }
                        this.newO.z = this.newO.iz = this.sclY;
                     }
                     this.newO.SetLevel(World.bt_soldier_lev);
                     if(this.newO.mMp < 500)
                     {
                        this.newO.mp = this.newO.mMp = 500;
                     }
                     if(this.oh1 != null)
                     {
                        this.newO.tg = this.oh1;
                     }
                     this.newO.commanderObj = this.templist[this.mj % this.templist.length];
                     this.newO.half_i = this.mj % 2 + 1;
                     this.newO.goAI = ObjH.cmd_FreeMove;
                     this.newO.listenAllHuman = true;
                     this.newO.LabelBig = -2;
                     if(tempSpt.hasHorse || World.bt_hire_h[param1][this.kn] != null)
                     {
                        this.newO2 = this.CreateObjH(World.bt_hire_h[param1][this.kn] == "m" ? "horse_monster" : (World.bt_hire_h[param1][this.kn] == "t" ? "horse_triceratops" : "horse"),-1,-1,-1,this.newO.x,this.newO.z,this.newO.facing,"");
                        this.newO2.SetApp("a");
                        this.newO.rid = this.newO2;
                        this.newO2.rod = this.newO;
                        this.newO2.str = this.newO.str;
                        this.newO2.team = this.newO.team;
                        this.newO2.aTeam = this.newO.team;
                        this.newO2.invC = -120;
                        this.newO.SetA(C._rid,C._basic,C._stand);
                        if(tempSpt.isSoldier)
                        {
                           this.newO.ownHorse = this.newO2;
                           this.newO2.horseOwner = this.newO;
                           this.newO2.quiet = true;
                           this.newO2.disableDust = true;
                        }
                     }
                     this.newO.SetApp(String.fromCharCode(97 + param1));
                     ++this.mj;
                  }
                  this.templist = [];
               }
            }
         }
         while((World.bt_ambush_troop[param1] as Array).length > 0 && (World.bt_ambush_troop[param1] as Array)[0] is Bt_troop);
         if((World.bt_ambush_troop[param1] as Array)[0] is int)
         {
            bt_ambush[param1] = true;
         }
      }
      
      public function FillKeys0() : void
      {
         // method body index: 482 method index: 482
         this.mi = 0;
         while(this.mi < Global.manlist.length)
         {
            this.ml = Global.manlist[this.mi] as ManList;
            if(this.ml.kp.length < 1)
            {
               this.ml.kp.push(0);
               this.ml.ks.push("");
               this.ml.km.push(null);
               this.ml.kn.push(null);
               this.ml.ki.push(-1);
               this.ml.klen = 1;
               this.ml.read = 0;
               this.ml.rpCheck = [];
            }
            else
            {
               this.ml.kp[0] = 0;
               this.ml.ks[0] = "";
               this.ml.km[0] = null;
               this.ml.kn[0] = null;
               this.ml.ki[0] = -1;
               this.ml.klen = 1;
               this.ml.read = 0;
               this.ml.rpCheck = [];
            }
            ++this.mi;
         }
      }
      
      public function FillKeys() : void
      {
         // method body index: 483 method index: 483
         if(Global.latency > this.latency)
         {
            this.latency = Global.latency;
         }
         this.mi = 0;
         while(this.mi < Global.manlist.length)
         {
            this.ml = Global.manlist[this.mi] as ManList;
            if(this.ml.exist && (this.ml.con >= 0 || this.ml.team == 0))
            {
               while(this.ml.klen <= this.clock + this.latency)
               {
                  if(this.ml.kp.length <= this.ml.klen)
                  {
                     this.ml.kp.push(this.ml.kp[this.ml.klen - 1] as int);
                     this.ml.ks.push("");
                     this.ml.km.push(null);
                     this.ml.kn.push(null);
                     this.ml.ki.push(-1);
                     ++this.ml.klen;
                  }
                  else
                  {
                     this.ml.kp[this.ml.klen] = this.ml.kp[this.ml.klen - 1] as int;
                     this.ml.ks[this.ml.klen] = "";
                     this.ml.km[this.ml.klen] = null;
                     this.ml.kn[this.ml.klen] = null;
                     this.ml.ki[this.ml.klen] = -1;
                     ++this.ml.klen;
                  }
               }
            }
            ++this.mi;
         }
      }
      
      private function DramaControl(param1:KeyboardEvent) : void
      {
         // method body index: 484 method index: 484
         var _loc2_:* = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this.playingDrama)
         {
            Global.SortOnDramaIdDesc(this.objZ,0,this.objZ.length - 1);
            if(this.kc == 221 && this.drch != null)
            {
               this.drch.SetA(C._nor,C._basic,C._kneel);
            }
            else if(this.kc == 220 && this.drch != null)
            {
               this.drch.SetA(C._nor,C._basic,C._stand);
            }
            else if(this.kc == 189 && this.drch != null)
            {
               this.drch.SetA(C._nor,C._hurt,C._lie);
            }
            else if(this.kc == 109 && this.drch != null)
            {
               this.drch.facing = 1 - this.drch.facing;
            }
            else if(this.kc == 187)
            {
               trace("------------------------------");
               trace("------------------------------");
               trace("------------------------------");
               _loc2_ = int(this.objZ.length - 1);
               while(_loc2_ >= 0)
               {
                  this.ro = this.objZ[_loc2_] as Obj;
                  if(this.ro.dramaId != null)
                  {
                     trace("<o><s>" + this.ro.spt.id + "</s><id>" + this.ro.dramaId + "</id><f>" + this.ro.facing + "</f>" + "<x>" + this.ro.ix + "</x><z>" + this.ro.iz + "</z><c>" + this.ro.con + "</c>" + (this.ro.app != "0" || this.ro.spt.teamApp ? "<a>" + this.ro.app + "</a>" : "") + (this.ro.team != 0 ? "<t>" + this.ro.team + "</t>" : "") + "</o>");
                  }
                  _loc2_--;
               }
               trace("------------------------------");
               trace("<a>");
               _loc2_ = int(this.objZ.length - 1);
               while(_loc2_ >= 0)
               {
                  this.ro = this.objZ[_loc2_] as Obj;
                  if(this.ro.dramaId != null)
                  {
                     trace("<a><id>" + this.ro.dramaId + "</id><f>" + this.ro.facing + "</f>" + (this.ro.a.name.toUpperCase() != "STAND" ? "<ac>" + this.ro.a.name + "</ac>" : "") + "<x>" + this.ro.ix + "</x><z>" + this.ro.iz + "</z><c>" + this.ro.con + "</c></a>");
                  }
                  _loc2_--;
               }
               trace("</a>");
               trace("------------------------------");
            }
            else if(this.kc == 38 || this.kc == 40 || this.kc == 37 || this.kc == 39)
            {
               _loc3_ = 0;
               _loc4_ = 0;
               if(this.kc == 38)
               {
                  _loc4_ = -2;
               }
               if(this.kc == 40)
               {
                  _loc4_ = 2;
               }
               if(this.kc == 37)
               {
                  _loc3_ = -2;
               }
               if(this.kc == 39)
               {
                  _loc3_ = 2;
               }
               if(param1.shiftKey)
               {
                  _loc3_ *= 20;
                  _loc4_ *= 20;
               }
               _loc2_ = int(this.objZ.length - 1);
               while(_loc2_ >= 0)
               {
                  this.ro = this.objZ[_loc2_] as Obj;
                  if(this.ro.dramaId != null)
                  {
                     if(this.drch == this.ro || this.drch == null)
                     {
                        this.ro.x += _loc3_;
                        this.ro.z += _loc4_;
                     }
                  }
                  _loc2_--;
               }
            }
            else if(this.kc == 8)
            {
               this.drch_id = null;
               this.drch = null;
               trace("choosing none");
            }
            else if((this.kc == 111 || this.kc == 106) && this.drch == null)
            {
               _loc2_ = int(this.objZ.length - 1);
               while(_loc2_ >= 0)
               {
                  this.ro = this.objZ[_loc2_] as Obj;
                  if(this.ro.dramaId != null)
                  {
                     this.drch_id = this.ro.dramaId;
                     this.drch = this.ro;
                     trace("choosing " + this.drch_id);
                     break;
                  }
                  _loc2_--;
               }
            }
            else if(this.kc == 106)
            {
               this.drch_id = null;
               _loc2_ = int(this.objZ.length - 1);
               loop3:
               for(; _loc2_ >= 0; _loc2_--)
               {
                  this.ro = this.objZ[_loc2_] as Obj;
                  if(this.ro == this.drch)
                  {
                     while(true)
                     {
                        if(++_loc2_ >= this.objZ.length)
                        {
                           _loc2_ = 0;
                        }
                        this.ro = this.objZ[_loc2_] as Obj;
                        if(this.ro.dramaId != null)
                        {
                           break;
                        }
                        if(this.ro == this.drch)
                        {
                           continue loop3;
                        }
                     }
                     this.drch_id = this.ro.dramaId;
                     this.drch = this.ro;
                  }
               }
               if(this.drch_id == null)
               {
                  this.drch = null;
               }
               else
               {
                  trace("choosing " + this.drch_id);
               }
            }
            else if(this.kc == 111)
            {
               this.drch_id = null;
               _loc2_ = int(this.objZ.length - 1);
               loop4:
               for(; _loc2_ >= 0; _loc2_--)
               {
                  this.ro = this.objZ[_loc2_] as Obj;
                  if(this.ro == this.drch)
                  {
                     while(true)
                     {
                        _loc2_--;
                        if(_loc2_ < 0)
                        {
                           _loc2_ = int(this.objZ.length - 1);
                        }
                        this.ro = this.objZ[_loc2_] as Obj;
                        if(this.ro.dramaId != null)
                        {
                           break;
                        }
                        if(this.ro == this.drch)
                        {
                           continue loop4;
                        }
                     }
                     this.drch_id = this.ro.dramaId;
                     this.drch = this.ro;
                  }
               }
               if(this.drch_id == null)
               {
                  this.drch = null;
               }
               else
               {
                  trace("choosing " + this.drch_id);
               }
            }
         }
      }
      
      public function OnKeyDownWithSpecialCode(param1:String) : void
      {
         // method body index: 485 method index: 485
         this.ml = Global.manlist[0] as ManList;
         if(!this.ml.exist)
         {
            return;
         }
         this.li = this.clock + this.latency;
         if((this.ml.ks[this.li] as String).length > 7)
         {
            return;
         }
         this.ml.ks[this.li] += param1;
      }
      
      public function OnKeyDownWithCode(param1:uint, param2:Boolean = false) : void
      {
         // method body index: 486 method index: 486
         if(Global.keysP[param1] != null)
         {
            this.ppp = Global.keysP[param1] as int;
            this.bbb = Global.keysB[param1] as int;
            this.ml = Global.manlist[Global.cid * 3 + this.ppp] as ManList;
            if(!this.ml.exist)
            {
               return;
            }
            this.li = this.clock + this.latency;
            if((this.ml.kp[this.li] as int & 1 << this.bbb) == 1 << this.bbb)
            {
               return;
            }
            if((this.ml.ks[this.li] as String).length > 7)
            {
               return;
            }
            if(this.bbb == 0)
            {
               this.ml.kp[this.li] &= ~(1 << 1);
            }
            else if(this.bbb == 1)
            {
               this.ml.kp[this.li] &= ~(1 << 0);
            }
            else if(this.bbb == 2)
            {
               this.ml.kp[this.li] &= ~(1 << 3);
            }
            else if(this.bbb == 3)
            {
               this.ml.kp[this.li] &= ~(1 << 2);
            }
            this.ml.kp[this.li] |= 1 << this.bbb;
            this.ml.ks[this.li] += this.keyI2C[0][this.bbb];
         }
         else if(this.playingDrama)
         {
            if(param1 == 13)
            {
               this.DramaHitA();
            }
            else if(param1 == 27)
            {
               this.DramaHitG();
            }
         }
         else if(Global.battleMode)
         {
         }
      }
      
      public function OnKeyDown(param1:KeyboardEvent) : void
      {
         // method body index: 487 method index: 487
         this.kc = param1.keyCode;
         this.DramaControl(param1);
         if(Global.keysP[this.kc] != null)
         {
            this.ppp = Global.keysP[this.kc] as int;
            this.bbb = Global.keysB[this.kc] as int;
            this.ml = null;
            this.keyi = 0;
            while(this.keyi < Global.manlist.length)
            {
               if((Global.manlist[this.keyi] as ManList).con == this.ppp)
               {
                  this.ml = Global.manlist[this.keyi] as ManList;
                  break;
               }
               ++this.keyi;
            }
            if(this.ml == null || !this.ml.exist)
            {
               return;
            }
            this.li = this.clock + this.latency;
            if((this.ml.kp[this.li] as int & 1 << this.bbb) == 1 << this.bbb)
            {
               return;
            }
            if((this.ml.ks[this.li] as String).length > 7)
            {
               return;
            }
            if(this.bbb == 0)
            {
               this.ml.kp[this.li] &= ~(1 << 1);
            }
            else if(this.bbb == 1)
            {
               this.ml.kp[this.li] &= ~(1 << 0);
            }
            else if(this.bbb == 2)
            {
               this.ml.kp[this.li] &= ~(1 << 3);
            }
            else if(this.bbb == 3)
            {
               this.ml.kp[this.li] &= ~(1 << 2);
            }
            this.ml.kp[this.li] |= 1 << this.bbb;
            this.ml.ks[this.li] += this.keyI2C[0][this.bbb];
            if((this.ml.ks[this.li] as String).length == 3)
            {
               if((this.ml.ks[this.li] as String).charAt(1) == "g")
               {
                  this.ml.ks[this.li] = (this.ml.ks[this.li] as String).charAt(1) + (this.ml.ks[this.li] as String).charAt(0) + (this.ml.ks[this.li] as String).charAt(2);
               }
               else if((this.ml.ks[this.li] as String).charAt(2) == "g")
               {
                  this.ml.ks[this.li] = (this.ml.ks[this.li] as String).charAt(2) + (this.ml.ks[this.li] as String).charAt(0) + (this.ml.ks[this.li] as String).charAt(1);
               }
               if((this.ml.ks[this.li] as String).charAt(0) == "j" || (this.ml.ks[this.li] as String).charAt(0) == "a")
               {
                  this.ml.ks[this.li] = (this.ml.ks[this.li] as String).charAt(1) + (this.ml.ks[this.li] as String).charAt(2) + (this.ml.ks[this.li] as String).charAt(0);
               }
               else if((this.ml.ks[this.li] as String).charAt(1) == "j" || (this.ml.ks[this.li] as String).charAt(1) == "a")
               {
                  this.ml.ks[this.li] = (this.ml.ks[this.li] as String).charAt(0) + (this.ml.ks[this.li] as String).charAt(2) + (this.ml.ks[this.li] as String).charAt(1);
               }
            }
            else if((this.ml.ks[this.li] as String).length == 2)
            {
               if((this.ml.ks[this.li] as String).charAt(1) == "g" && (this.ml.ks[this.li] as String).charAt(0) != "j" && (this.ml.ks[this.li] as String).charAt(0) != "a")
               {
                  this.ml.ks[this.li] = (this.ml.ks[this.li] as String).charAt(1) + (this.ml.ks[this.li] as String).charAt(0);
               }
               if(((this.ml.ks[this.li] as String).charAt(0) == "j" || (this.ml.ks[this.li] as String).charAt(0) == "a") && (this.ml.ks[this.li] as String).charAt(1) != "j" && (this.ml.ks[this.li] as String).charAt(1) != "a")
               {
                  this.ml.ks[this.li] = (this.ml.ks[this.li] as String).charAt(1) + (this.ml.ks[this.li] as String).charAt(0);
               }
            }
         }
         else if(this.playingDrama)
         {
            if(this.kc == 13)
            {
               this.DramaHitA();
            }
            else if(this.kc == 27)
            {
               this.DramaHitG();
            }
         }
         else if(Global.battleMode)
         {
         }
      }
      
      public function DramaHitA() : void
      {
         // method body index: 488 method index: 488
         this.ppp = 0;
         while(this.ppp < 3)
         {
            this.bbb = 4;
            this.ml = Global.manlist[Global.cid * 3 + this.ppp] as ManList;
            if(this.ml.exist)
            {
               this.li = this.clock + this.latency;
               this.ml.ks[this.li] += this.keyI2C[0][this.bbb];
            }
            ++this.ppp;
         }
      }
      
      public function DramaHitG() : void
      {
         // method body index: 489 method index: 489
         this.ppp = 0;
         while(this.ppp < 3)
         {
            this.bbb = 6;
            this.ml = Global.manlist[Global.cid * 3 + this.ppp] as ManList;
            if(this.ml.exist)
            {
               this.li = this.clock + this.latency;
               this.ml.ks[this.li] += this.keyI2C[0][this.bbb];
            }
            ++this.ppp;
         }
      }
      
      public function OnKeyUpWithCode(param1:uint) : void
      {
         // method body index: 490 method index: 490
         if(Global.keysP[param1] != null)
         {
            this.ppp = Global.keysP[param1] as int;
            this.bbb = Global.keysB[param1] as int;
            this.ml = Global.manlist[Global.cid * 3 + this.ppp] as ManList;
            if(!this.ml.exist)
            {
               return;
            }
            this.li = this.clock + this.latency;
            this.ml.kp[this.li] &= ~(1 << this.bbb);
         }
      }
      
      public function OnKeyUp(param1:KeyboardEvent) : void
      {
         // method body index: 491 method index: 491
         this.kc = param1.keyCode;
         if(Global.keysP[this.kc] != null)
         {
            this.ppp = Global.keysP[this.kc] as int;
            this.bbb = Global.keysB[this.kc] as int;
            this.ml = null;
            this.keyi = 0;
            while(this.keyi < Global.manlist.length)
            {
               if((Global.manlist[this.keyi] as ManList).con == this.ppp)
               {
                  this.ml = Global.manlist[this.keyi] as ManList;
                  break;
               }
               ++this.keyi;
            }
            if(this.ml == null || !this.ml.exist)
            {
               return;
            }
            this.li = this.clock + this.latency;
            this.ml.kp[this.li] &= ~(1 << this.bbb);
         }
      }
      
      public function ClearKey() : void
      {
         // method body index: 492 method index: 492
         this.ck_i = 0;
         while(this.ck_i < Global.manlist.length)
         {
            this.ck_ml = Global.manlist[this.ck_i] as ManList;
            if(this.ck_ml.exist && this.ck_ml.con >= 0 && this.ck_ml.cid == Global.cid)
            {
               this.ck_ml.kp[this.clock + this.latency] = 0;
            }
            ++this.ck_i;
         }
      }
      
      public function PlaySfx(param1:int, param2:int, param3:int, param4:int, param5:Boolean = true) : void
      {
         // method body index: 493 method index: 493
         if(!G.sfx_on)
         {
            return;
         }
         if(param1 >= 77 && param1 <= 79)
         {
            if(this.clock < this.last_play_sfx_77 + 10)
            {
               return;
            }
            this.last_play_sfx_77 = this.clock;
         }
         this.dist = Math.abs(param2 - (this.sclX + this.sclX2) / 2) + Math.abs(param4 - (this.sclY + this.sclY2) / 2) * 1.6;
         if(this.dist < 300)
         {
            this.v = 1;
         }
         else if(this.dist > 3000)
         {
            this.v = 0;
         }
         else
         {
            this.v = (2700 - (this.dist - 300)) / 2700;
         }
         if(!param5)
         {
            this.v /= 2.5;
         }
         if(this.v < 0.1)
         {
            if(!(param2 >= this.sclX && param2 <= this.sclX2 && param4 >= this.sclY && param4 <= this.sclY2))
            {
               return;
            }
            this.v = 0.1;
         }
         this.dist = param2 - (this.sclX + this.sclX2) / 2;
         if(this.dist < -1000)
         {
            this.p = -1;
         }
         else if(this.dist > 1000)
         {
            this.p = 1;
         }
         else
         {
            this.p = this.dist / 1000;
         }
         if(this.sfxToPlayHash[param1] == null)
         {
            this.sfxToPlayHash[param1] = this.sfxToPlayP.length;
            this.sfxToPlayI.push(param1);
            this.sfxToPlayV.push(this.v);
            this.sfxToPlayP.push(this.p);
         }
         else
         {
            this.sfxIn = this.sfxToPlayHash[param1];
            if(Math.abs(this.p) < Math.abs(this.sfxToPlayP[this.sfxIn]))
            {
               this.sfxToPlayP[this.sfxIn] = this.p;
            }
            if(this.v > this.sfxToPlayV[this.sfxIn])
            {
               this.sfxToPlayV[this.sfxIn] = this.v;
            }
         }
      }
      
      private function PlayQueuedSfx() : void
      {
         // method body index: 494 method index: 494
         if(this.sfxToPlayV.length > 0)
         {
            this.sv = Global.soundVol;
            if(this.sv > 0)
            {
               if(this.sv > 1)
               {
                  this.sv = 1;
               }
               this.sfxIn = this.sfxToPlayV.length - 1;
               while(this.sfxIn >= 0)
               {
                  (G.sfx[this.sfxToPlayI[this.sfxIn]] as Sfx).Play(this.sfxToPlayV[this.sfxIn] * this.sv,this.sfxToPlayP[this.sfxIn]);
                  --this.sfxIn;
               }
            }
            this.sfxToPlayI = [];
            this.sfxToPlayV = [];
            this.sfxToPlayP = [];
            this.sfxToPlayHash = [];
         }
      }
      
      public function ReleaseAll() : void
      {
         // method body index: 495 method index: 495
         var _loc1_:* = 0;
         _loc1_ = int(this.objZ.length - 1);
         while(_loc1_ >= 0)
         {
            if(this.objZ[_loc1_] is ObjH)
            {
               (this.objZ[_loc1_] as ObjH).ReleaseAll();
            }
            else if(this.objZ[_loc1_] is ObjE)
            {
               (this.objZ[_loc1_] as ObjE).ReleaseAll();
            }
            else if(this.objZ[_loc1_] is ObjI)
            {
               (this.objZ[_loc1_] as ObjI).ReleaseAll();
            }
            else if(this.objZ[_loc1_] is ObjBg)
            {
               (this.objZ[_loc1_] as ObjBg).ReleaseAll();
            }
            else
            {
               (this.objZ[_loc1_] as Obj).ReleaseAll();
            }
            this.objZ[_loc1_] = null;
            delete this.objZ[_loc1_];
            _loc1_--;
         }
         _loc1_ = int(this.objT.length - 1);
         while(_loc1_ >= 0)
         {
            if(this.objT[_loc1_] is ObjH)
            {
               (this.objT[_loc1_] as ObjH).ReleaseAll();
            }
            else if(this.objT[_loc1_] is ObjE)
            {
               (this.objT[_loc1_] as ObjE).ReleaseAll();
            }
            else if(this.objT[_loc1_] is ObjI)
            {
               (this.objT[_loc1_] as ObjI).ReleaseAll();
            }
            else if(this.objT[_loc1_] is ObjBg)
            {
               (this.objT[_loc1_] as ObjBg).ReleaseAll();
            }
            else
            {
               (this.objT[_loc1_] as Obj).ReleaseAll();
            }
            this.objT[_loc1_] = null;
            delete this.objT[_loc1_];
            _loc1_--;
         }
         this.sfxToPlayI = null;
         this.sfxToPlayV = null;
         this.sfxToPlayP = null;
         this.sfxToPlayHash = null;
         this.objHash = null;
         this.obj = null;
         this.objZ = null;
         this.objT = null;
         this.bg = null;
         this.minPt = null;
         this.pt0 = null;
         this.obs = null;
         this.ainfo = null;
         this.aList = null;
         this.victim = null;
         this.a1 = null;
         this.a2 = null;
         this.vrid = null;
         this.vcau = null;
         this.vhdr = null;
         this.ahdr = null;
         this.attacker = null;
         this.attackerH = null;
         this.victimH = null;
         this.victimI = null;
         this.f1 = null;
         this.f2 = null;
         this.atk2 = null;
         this.atkBx2 = null;
         this.co1 = null;
         this.co2 = null;
         this.atkBx1 = null;
         this.atk1 = null;
         this.bdy = null;
         this.oh1 = null;
         this.oh2 = null;
         this.of1 = null;
         this.of2 = null;
         this.ob1 = null;
         this.ob2 = null;
         this._o1f = null;
         this._o2f = null;
         this.keyI2C = null;
      }
      
      public function OnMouseDown(param1:MouseEvent) : void
      {
         // method body index: 496 method index: 496
         if(this.playingDrama)
         {
            if(param1.localY > 540 - 120)
            {
               this.DramaHitA();
            }
         }
         else if(Global.battleMode)
         {
         }
      }
      
      public function OnMouseMove(param1:MouseEvent) : void
      {
         // method body index: 497 method index: 497
         if(Global.battleMode)
         {
         }
      }
      
      public function CheckEnemyAlive() : void
      {
         // method body index: 498 method index: 498
         this.enemy_exist = false;
         this.grpAlive[0] = this.grpAlive[1] = this.grpAlive[2] = this.grpAlive[3] = this.grpAlive[4] = false;
         this.r1 = this.obj.length - 1;
         while(this.r1 >= 0)
         {
            this.ro1 = this.obj[this.r1] as Obj;
            if(this.ro1.team == 1 && this.ro1.type == Spt.HUMAN && (this.ro1.hp > 0 || this.ro1.storyO != null))
            {
               this.enemy_exist = true;
               if(this.ro1.storyO != null)
               {
                  this.grpAlive[this.ro1.storyO.grp] = true;
               }
            }
            --this.r1;
         }
         this.grpReserved_total = 0;
         this.r1 = 0;
         while(this.r1 < 6)
         {
            this.grpReserved_total += this.grpReserved[this.r1];
            ++this.r1;
         }
      }
      
      public function ClearStoryO() : void
      {
         // method body index: 499 method index: 499
         this.r1 = this.objZ.length - 1;
         while(this.r1 >= 0)
         {
            this.ro1 = this.objZ[this.r1] as Obj;
            if(this.ro1.team == 1 && this.ro1.type == Spt.HUMAN && this.ro1.storyO != null)
            {
               this.ro1.storyO = null;
            }
            --this.r1;
         }
      }
      
      public function CheckBossEffect() : void
      {
         // method body index: 500 method index: 500
         this.r1 = this.obj.length - 1;
         while(this.r1 >= 0)
         {
            this.ro1 = this.obj[this.r1] as Obj;
            if(this.ro1.team == 1 && this.ro1.type == Spt.HUMAN && (this.ro1.hp > 0 && this.ro1.storyO != null && this.ro1.storyO.bossGrp > -1))
            {
               if(!this.grpAlive[this.ro1.storyO.bossGrp])
               {
                  this.grpReserved[this.ro1.storyO.grp] = 0;
                  if(Global.playing_mode == C.mode_story)
                  {
                     this.ro1.hp = 0;
                     if(this.ro1.ati != C._hurt || this.ro1.ai != C._lie)
                     {
                        this.ro1.SetA(C._nor,C._hurt,C._fall1);
                        if(this.ro1.vy > -30)
                        {
                           this.ro1.vy = -30;
                        }
                     }
                  }
               }
            }
            --this.r1;
         }
      }
      
      public function GoPointObsCheck(param1:int, param2:int, param3:int) : void
      {
         // method body index: 501 method index: 501
         this.gopointx = param1;
         this.gopointy = param2;
         this.gopointz = param3;
         this.gopointObs = false;
         if(this.bg != null)
         {
            this.r2 = this.bg.obs.length - 1;
            while(this.r2 >= 0)
            {
               this.obs = this.bg.obs[this.r2] as Bg_obs;
               if(this.gopointx <= this.obs.x)
               {
                  break;
               }
               if(this.gopointx < this.obs.x2 && this.gopointz > this.obs.y && this.gopointz < this.obs.y2)
               {
                  this.pIn = true;
                  this.mLen = -9999;
                  this.pi = 1;
                  while(this.pi < this.obs.pt.length)
                  {
                     this.pt0 = this.obs.pt[this.pi] as Bg_obsPt;
                     this.plen = this.pt0.a * this.gopointx + this.pt0.b * this.gopointz + this.pt0.c;
                     if(this.plen > 0)
                     {
                        this.pIn = false;
                        break;
                     }
                     if(this.plen > this.mLen)
                     {
                        if(this.pt0.t != 3)
                        {
                           this.minPt = this.pt0;
                           this.mLen = this.plen;
                        }
                     }
                     ++this.pi;
                  }
                  if(this.pIn)
                  {
                     this.gopointx -= this.mLen * this.minPt.ra;
                     this.gopointz -= this.mLen * this.minPt.rb;
                     this.gopointObs = true;
                  }
               }
               --this.r2;
            }
            if(this.gopointx < this.left)
            {
               this.gopointx = this.left;
               this.gopointObs = true;
            }
            else if(this.gopointx > this.right)
            {
               this.gopointx = this.right;
               this.gopointObs = true;
            }
            if(this.gopointz < this.topy2)
            {
               this.gopointz = this.topy2;
               this.gopointObs = true;
            }
            else if(this.gopointz > this.boty2)
            {
               this.gopointz = this.boty2;
               this.gopointObs = true;
            }
         }
      }
      
      private function CheckCleanSptCache(param1:int) : void
      {
         // method body index: 502 method index: 502
      }
      
      public function GreenTurn() : void
      {
         // method body index: 503 method index: 503
         if(World.bt_ally_green == 11)
         {
            World.bt_ally_green = 0;
            temps = "greenafraid";
         }
         else if(World.bt_ally_green == 12)
         {
            World.bt_ally_green = 13;
            if(bt_money[1] > 300)
            {
               temps = "greenturn300";
               World.bt_ally_money = 900;
               bt_money[1] -= 300;
               bt_money[2] += 300;
            }
            else
            {
               World.bt_ally_green = 0;
               if(bt_exist[1])
               {
                  temps = "greenrebel";
               }
               else
               {
                  temps = "greenrebel3";
               }
            }
         }
         else if(World.bt_ally_green == 21 || World.bt_ally_green == 22)
         {
            World.bt_ally_green = 0;
            if(World.bt_team[2] == 0)
            {
               if(bt_exist[1])
               {
                  temps = "greenrebel";
               }
               else
               {
                  temps = "greenrebel3";
               }
            }
            else if(bt_exist[1])
            {
               temps = "greenafraid";
            }
            else
            {
               temps = "greenafraid3";
            }
         }
         this.AlertPush(7245,Global.GetWord(temps),16777215,true);
         G.AddGameLog(Global.GetWord(temps));
         this.tempi = 1;
         if(bt_exist[1])
         {
            this.tempi = 1;
         }
         else if(bt_exist[3])
         {
            this.tempi = 3;
         }
         World.bt_team[2] = World.bt_team[this.tempi];
         this.r0 = this.objZ.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.objZ[this.r0] as Obj;
            if(this.ro.bt_team == 2)
            {
               this.ro.team = World.bt_team[this.tempi];
               this.ro.aTeam = World.bt_team[this.tempi];
               if(this.ro.rod != null)
               {
                  this.ro.rod.team = World.bt_team[this.tempi];
                  this.ro.rod.aTeam = World.bt_team[this.tempi];
               }
            }
            if(this.ro.type != Spt.HUMAN && this.ro.aOwner != null && this.ro.aOwner.bt_team == 2)
            {
               this.ro.team = World.bt_team[this.tempi];
               this.ro.aTeam = World.bt_team[this.tempi];
            }
            --this.r0;
         }
         if(this.last_hire_t != this.clock)
         {
            (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
            this.last_hire_t = this.clock;
         }
      }
      
      public function AllyGreen() : void
      {
         // method body index: 504 method index: 504
         World.bt_ally_time = this.clock;
         bt_money[0] -= World.bt_ally_money;
         bt_money[2] += World.bt_ally_money;
         (G.sfx[G.sfxMoney] as Sfx).Play(Global.soundVol,0);
         if(World.bt_ally_green == 1)
         {
            World.bt_ally_green = 0;
         }
         else if(World.bt_ally_green == 11)
         {
            World.bt_ally_green = 12;
         }
         else if(World.bt_ally_green == 21)
         {
            World.bt_ally_green = 22;
         }
         else if(World.bt_ally_green == 14)
         {
            World.bt_ally_green = 0;
         }
         this.AlertPush(7159,Global.GetWord("allygreen"),10092441,true);
         G.AddGameLog(Global.GetWord("allygreen"));
         World.bt_team[2] = 0;
         this.r0 = this.objZ.length - 1;
         while(this.r0 >= 0)
         {
            this.ro = this.objZ[this.r0] as Obj;
            if(this.ro.bt_team == 2)
            {
               this.ro.team = 0;
               this.ro.aTeam = 0;
               if(this.ro.rod != null)
               {
                  this.ro.rod.team = 0;
                  this.ro.rod.aTeam = 0;
               }
            }
            if(this.ro.type != Spt.HUMAN && this.ro.aOwner != null && this.ro.aOwner.bt_team == 2)
            {
               this.ro.team = 0;
               this.ro.aTeam = 0;
            }
            --this.r0;
         }
         if(this.last_hire_t != this.clock)
         {
            (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
            this.last_hire_t = this.clock;
         }
      }
      
      public function AlertPush(param1:int, param2:String, param3:uint, param4:Boolean, param5:Boolean = false) : void
      {
         // method body index: 505 method index: 505
         if(param5)
         {
            bmp[7] = null;
            this.storyEffect = param1;
            blinktext = param2;
            blinkcolor = param3;
            blinkhtml = param4;
         }
         else
         {
            if(this.alertT == null)
            {
               this.alertT = new Array();
               this.alertB = new Array();
               this.alertC = new Array();
               this.alertH = new Array();
            }
            this.alertT.push(param1);
            this.alertB.push(param2);
            this.alertC.push(param3);
            this.alertH.push(param4);
         }
      }
      
      public function AlertShift() : void
      {
         // method body index: 506 method index: 506
         bmp[7] = null;
         this.storyEffect = this.alertT[0] as int;
         blinktext = this.alertB[0] as String;
         blinkcolor = this.alertC[0] as uint;
         blinkhtml = this.alertH[0] as Boolean;
         this.alertT.shift();
         this.alertB.shift();
         this.alertC.shift();
         this.alertH.shift();
         if(this.alertT != null && this.alertT.length == 0)
         {
            this.alertT = null;
            this.alertB = null;
            this.alertC = null;
            this.alertH = null;
         }
      }
   }
}

