package Data
{
   import Game.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.filesystem.File;
   import flash.filesystem.FileMode;
   import flash.filesystem.FileStream;
   import flash.filters.BlurFilter;
   import flash.filters.GlowFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.*;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class Spt
   {
      
      private static var alf_i:int;
      
      private static var rlf_i:int;
      
      private static var cfia_i:int;
      
      private static var rfia_i:int;
      
      private static var cg_i:int;
      
      private static var cg_j:int;
      
      private static var cg_k:int;
      
      private static var cg_ag:ActionGroup;
      
      private static var cg_actionList:Array;
      
      private static var cg_actionIndexList:Array;
      
      private static var cg_a:Action;
      
      private static var rg_i:int;
      
      private static var rg_j:int;
      
      private static var rg_k:int;
      
      private static var rg_ag:ActionGroup;
      
      private static var rg_actionList:Array;
      
      private static var rg_actionIndexList:Array;
      
      private static var ti:int;
      
      private static var tj:int;
      
      private static var tk:int;
      
      private static var loadAtk:Box;
      
      private static var loadRef:int;
      
      private static var loadAG:ActionGroup;
      
      private static var tempspt:Spt;
      
      private static var num:int;
      
      private static var piece:Piece;
      
      private static var refSpt_Spt:Spt;
      
      private static var refSptF:Frame;
      
      private static var ri:int;
      
      private static var tempName:String;
      
      private static var tf:Frame;
      
      private static var dbWarningShown:Boolean;
      
      private static var header:String;
      
      private static var tempSpriteLimb:SpriteLimb;
      
      private static var tpt:Pt;
      
      private static var ccr_i:int;
      
      private static var gfh_i:int;
      
      private static var gfh_j:int;
      
      private static var gfh_temps:String;
      
      private static var gfh_f:Frame;
      
      private static var sl_f:Frame;
      
      private static var sl_lp1:LimbPose;
      
      private static var sl_lp2:LimbPose;
      
      private static var sl_i:int;
      
      private static var sl_j:int;
      
      private static var sl_temp:int;
      
      private static var sl_ai:int;
      
      private static var sl_bi:int;
      
      private static var sp_f:Frame;
      
      private static var sp_lp1:LimbPose;
      
      private static var sp_lp2:LimbPose;
      
      private static var sp_sptLimb:SpriteLimb;
      
      private static var ss_f:Frame;
      
      private static var ss_lp1:LimbPose;
      
      private static var ss_lp2:LimbPose;
      
      private static var ss_sptLimb:SpriteLimb;
      
      private static var sss_sl1:SpriteLimb;
      
      private static var sss_sl2:SpriteLimb;
      
      private static var rf_i:int;
      
      private static var rf_f:Frame;
      
      private static var rf_a:Action;
      
      private static var footLimb:int;
      
      private static var footJ:int;
      
      private static var footLimbPose:LimbPose;
      
      private static var r_frame:Frame;
      
      private static var r_loading:Boolean;
      
      private static var r_sl:SpriteLimb;
      
      private static var r_limbPicIndex:int;
      
      private static var r_bmd:BitmapData;
      
      private static var r_limb:Limb;
      
      private static var r_limbs:Array;
      
      private static var r_z:LZ;
      
      private static var r_i:int;
      
      private static var r_j:int;
      
      private static var r_limbPic:LimbPic;
      
      private static var r_groundY:int;
      
      private static var r_shape:Shape;
      
      private static var ct:ColorTransform;
      
      private static var r_limbPose:LimbPose;
      
      private static var bmd2:BitmapData;
      
      private static var c_i:int;
      
      private static var c_j:int;
      
      private static var c_x1:int;
      
      private static var c_y1:int;
      
      private static var c_x2:int;
      
      private static var c_y2:int;
      
      private static var c_frame:Frame;
      
      private static var c_w:Number;
      
      private static var c_h:Number;
      
      private static var c_croppedBitmap:BitmapData;
      
      private static var c_rp:RenderedPic;
      
      public static var elapsedTime:int;
      
      public static var reloadTimeLimit:int;
      
      public static var temp_bm:Bitmap;
      
      private static var mat:Matrix;
      
      private static var lmi:int;
      
      private static var lmj:int;
      
      private static var lmk:int;
      
      private static var lml:int;
      
      private static var lmm:int;
      
      private static var lmag:ActionGroup;
      
      private static var lmaa:Array;
      
      private static var lma:Action;
      
      private static var lmkt:A_KeyTgr;
      
      // method body index: 13 method index: 13
      public static const HUMAN:int = // method body index: 13 method index: 13
      1;
      
      public static const OBJBG:int = // method body index: 13 method index: 13
      2;
      
      public static const EFFECT:int = // method body index: 13 method index: 13
      101;
      
      public static const ITEM:int = // method body index: 13 method index: 13
      201;
      
      public static const HORSE:int = // method body index: 13 method index: 13
      401;
      
      public static var Mrx:Matrix = // method body index: 13 method index: 13
      new Matrix(2,0,0,2,0,0);
      
      public static var limbLinkage:Array = // method body index: 13 method index: 13
      new Array();
      
      public static var defaultLimbOrder:Array = // method body index: 13 method index: 13
      new Array();
      
      public static var defaultLimbPic:Array = // method body index: 13 method index: 13
      new Array();
      
      private static var found:Boolean = // method body index: 13 method index: 13
      false;
      
      public static var loadingURL1:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL2:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL3:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL4:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL5:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL6:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL7:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL8:String = // method body index: 13 method index: 13
      null;
      
      public static var loadingURL9:String = // method body index: 13 method index: 13
      null;
      
      public static var globalSpt:Spt = // method body index: 13 method index: 13
      null;
      
      public static var itemSpt:Spt = // method body index: 13 method index: 13
      null;
      
      public static var frameBitmapData:BitmapData = // method body index: 13 method index: 13
      new BitmapData(C.rfW,C.rfH,true,0);
      
      private static const renderSmoothing:Boolean = // method body index: 13 method index: 13
      true;
      
      private static var c_matrix:Matrix = // method body index: 13 method index: 13
      new Matrix();
      
      public static var searchingResultAgi:int = // method body index: 13 method index: 13
      -1;
      
      public static var searchingResultAti:int = // method body index: 13 method index: 13
      -1;
      
      public static var searchingResultAi:int = // method body index: 13 method index: 13
      -1;
      
      public var RQ:int = 500;
      
      public var HQ:Number = 0.4;
      
      public var HGQ:Number = 0.4;
      
      public var STQ:Number = 0.5;
      
      public var meleeDx:int = 230;
      
      public var meleeDz:int = 60;
      
      public var lmiFiles:Array = // method body index: 79 method index: 79
      new Array();
      
      public var type:int = 1;
      
      public var name:String = "NoName";
      
      public var id:String = "NoID";
      
      public var refSpt:String = "model0";
      
      public var mHp:int = 500;
      
      public var mMp:int = 500;
      
      public var mSt:int = 500;
      
      public var rHp:Number = 1;
      
      public var rMp:Number = 1;
      
      public var rSt:Number = 1;
      
      public var attack:int = 50;
      
      public var defense:int = 50;
      
      public var wisdom:int = 50;
      
      public var leadership:int = 50;
      
      public var weight:Number = 1;
      
      public var brk0:int = 0;
      
      public var defBodyW:int = 110;
      
      public var defBodyH:int = 240;
      
      public var defBodyT:int = 60;
      
      public var sfxHurt:int = -1;
      
      public var shadowR:Number = 1;
      
      public var guardSfx:int = 1;
      
      public var hasPollHp:Boolean = false;
      
      public var teamApp:Boolean = false;
      
      public var isSoldier:Boolean = false;
      
      public var walkGrab:Boolean = false;
      
      public var soldierNumber:int = 1;
      
      public var soldierReserved:int = 1;
      
      public var soldierQ:int = 4;
      
      public var walkSpeedX:Number = 16;
      
      public var runSpeedX:Number = 24;
      
      public var jumpSpeedY:Number = -59;
      
      public var jumpSpeedX:Number = 28;
      
      public var dashSpeedY:Number = -46;
      
      public var dashSpeedX:Number = 60;
      
      public var airDashSpeedX:Number = 60;
      
      public var st_rate:Number = 0;
      
      public var hasHorse:Boolean = false;
      
      public var horseApp:String = "0";
      
      public var cropApp:String = "0";
      
      public var gravityRate:Number = 1;
      
      public var actionGroup:Array = // method body index: 79 method index: 79
      new Array();
      
      public var action:Array = // method body index: 79 method index: 79
      new Array();
      
      public var frame:Array = // method body index: 79 method index: 79
      new Array();
      
      public var auraColor:uint = 16777215;
      
      public var boxScale:Number = 1;
      
      public var spriteLimb:Array = // method body index: 79 method index: 79
      new Array();
      
      public var renderedPic:Array = // method body index: 79 method index: 79
      new Array();
      
      public var renderedPic_2:Array = // method body index: 79 method index: 79
      new Array();
      
      public var renderedPicH:Array = // method body index: 79 method index: 79
      new Array();
      
      public var renderedPic_2H:Array = // method body index: 79 method index: 79
      new Array();
      
      public var cad:Array = // method body index: 79 method index: 79
      new Array();
      
      public var keyTgr:Array = // method body index: 79 method index: 79
      new Array();
      
      public var fh:Array = // method body index: 79 method index: 79
      new Array();
      
      public var fn:Array = // method body index: 79 method index: 79
      new Array();
      
      public var hire_id:Array = // method body index: 79 method index: 79
      new Array();
      
      public var hire_max:Array = // method body index: 79 method index: 79
      new Array();
      
      public var hire_price:Array = // method body index: 79 method index: 79
      new Array();
      
      public var hire_h:Array = // method body index: 79 method index: 79
      new Array();
      
      private const smoothing:Boolean = true;
      
      public var all_limb_loaded:Array = // method body index: 79 method index: 79
      [];
      
      private var lmed:Boolean;
      
      public function Spt()
      {
         // method body index: 79 method index: 79
         super();
      }
      
      public static function InitStaticData() : void
      {
         // method body index: 14 method index: 14
         var _loc1_:int = 0;
         limbLinkage[Spt.HUMAN] = new Array();
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":1,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":1,
            "toLimb":0,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":4,
            "toLimb":28,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":4,
            "toLimb":27,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":0,
            "fromJ":1,
            "toLimb":30,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":0,
            "fromJ":0,
            "toLimb":31,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":0,
            "fromJ":2,
            "toLimb":32,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":2,
            "toLimb":4,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":2,
            "toLimb":5,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":5,
            "fromJ":1,
            "toLimb":6,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":6,
            "fromJ":1,
            "toLimb":7,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":6,
            "fromJ":1,
            "toLimb":8,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":7,
            "fromJ":1,
            "toLimb":20,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":20,
            "fromJ":1,
            "toLimb":21,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":7,
            "fromJ":1,
            "toLimb":41,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":22,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":23,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":3,
            "toLimb":9,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":3,
            "toLimb":10,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":10,
            "fromJ":1,
            "toLimb":11,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":11,
            "fromJ":1,
            "toLimb":12,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":11,
            "fromJ":1,
            "toLimb":13,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":12,
            "fromJ":1,
            "toLimb":24,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":24,
            "fromJ":1,
            "toLimb":25,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":12,
            "fromJ":1,
            "toLimb":42,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":26,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":29,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":3,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":3,
            "fromJ":1,
            "toLimb":14,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":14,
            "fromJ":1,
            "toLimb":15,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":15,
            "fromJ":1,
            "toLimb":16,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":3,
            "fromJ":2,
            "toLimb":17,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":17,
            "fromJ":1,
            "toLimb":18,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":18,
            "fromJ":1,
            "toLimb":19,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":33,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":3,
            "fromJ":0,
            "toLimb":34,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":6,
            "fromJ":0,
            "toLimb":35,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":11,
            "fromJ":0,
            "toLimb":36,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":15,
            "fromJ":0,
            "toLimb":37,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":18,
            "fromJ":0,
            "toLimb":38,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":16,
            "fromJ":0,
            "toLimb":39,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":19,
            "fromJ":0,
            "toLimb":40,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":43,
            "toJ":0
         });
         (limbLinkage[Spt.HUMAN] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":44,
            "toJ":0
         });
         defaultLimbOrder[Spt.HUMAN] = new Array();
         (defaultLimbOrder[Spt.HUMAN] as Array).push(30);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(28);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(29);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(27);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(12);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(10);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(11);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(36);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(24);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(13);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(42);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(25);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(26);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(3);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(34);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(17);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(19);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(40);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(18);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(38);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(14);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(16);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(39);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(15);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(37);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(2);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(1);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(33);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(9);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(0);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(23);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(32);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(31);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(5);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(4);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(7);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(6);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(35);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(20);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(8);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(41);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(21);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(22);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(43);
         (defaultLimbOrder[Spt.HUMAN] as Array).push(44);
         defaultLimbPic[Spt.HUMAN] = new Array();
         defaultLimbPic[Spt.HUMAN][0] = 1;
         defaultLimbPic[Spt.HUMAN][1] = 4;
         defaultLimbPic[Spt.HUMAN][2] = 4;
         defaultLimbPic[Spt.HUMAN][3] = 4;
         defaultLimbPic[Spt.HUMAN][4] = 0;
         defaultLimbPic[Spt.HUMAN][5] = 4;
         defaultLimbPic[Spt.HUMAN][6] = 4;
         defaultLimbPic[Spt.HUMAN][7] = 5;
         defaultLimbPic[Spt.HUMAN][8] = 5;
         defaultLimbPic[Spt.HUMAN][9] = 1;
         defaultLimbPic[Spt.HUMAN][10] = 0;
         defaultLimbPic[Spt.HUMAN][11] = 0;
         defaultLimbPic[Spt.HUMAN][12] = 7;
         defaultLimbPic[Spt.HUMAN][13] = 7;
         defaultLimbPic[Spt.HUMAN][14] = 2;
         defaultLimbPic[Spt.HUMAN][15] = 2;
         defaultLimbPic[Spt.HUMAN][16] = 2;
         defaultLimbPic[Spt.HUMAN][17] = 2;
         defaultLimbPic[Spt.HUMAN][18] = 2;
         defaultLimbPic[Spt.HUMAN][19] = 5;
         defaultLimbPic[Spt.HUMAN][20] = 0;
         defaultLimbPic[Spt.HUMAN][21] = 0;
         defaultLimbPic[Spt.HUMAN][22] = -1;
         defaultLimbPic[Spt.HUMAN][23] = 0;
         defaultLimbPic[Spt.HUMAN][24] = 0;
         defaultLimbPic[Spt.HUMAN][25] = 0;
         defaultLimbPic[Spt.HUMAN][26] = -1;
         defaultLimbPic[Spt.HUMAN][27] = 0;
         defaultLimbPic[Spt.HUMAN][28] = 0;
         defaultLimbPic[Spt.HUMAN][29] = 0;
         defaultLimbPic[Spt.HUMAN][30] = 1;
         defaultLimbPic[Spt.HUMAN][31] = 2;
         defaultLimbPic[Spt.HUMAN][32] = 2;
         defaultLimbPic[Spt.HUMAN][33] = 4;
         defaultLimbPic[Spt.HUMAN][34] = 0;
         defaultLimbPic[Spt.HUMAN][35] = 4;
         defaultLimbPic[Spt.HUMAN][36] = 0;
         defaultLimbPic[Spt.HUMAN][37] = 0;
         defaultLimbPic[Spt.HUMAN][38] = 0;
         defaultLimbPic[Spt.HUMAN][39] = 2;
         defaultLimbPic[Spt.HUMAN][40] = 5;
         defaultLimbPic[Spt.HUMAN][41] = 0;
         defaultLimbPic[Spt.HUMAN][42] = 0;
         defaultLimbPic[Spt.HUMAN][43] = -1;
         defaultLimbPic[Spt.HUMAN][44] = -1;
         limbLinkage[Spt.ITEM] = new Array();
         (limbLinkage[Spt.ITEM] as Array).push({
            "fromLimb":0,
            "fromJ":0,
            "toLimb":0,
            "toJ":0
         });
         defaultLimbOrder[Spt.ITEM] = new Array();
         (defaultLimbOrder[Spt.ITEM] as Array).push(0);
         defaultLimbPic[Spt.ITEM] = new Array();
         defaultLimbPic[Spt.ITEM][0] = 0;
         limbLinkage[Spt.EFFECT] = new Array();
         (limbLinkage[Spt.EFFECT] as Array).push({
            "fromLimb":0,
            "fromJ":0,
            "toLimb":0,
            "toJ":0
         });
         defaultLimbOrder[Spt.EFFECT] = new Array();
         (defaultLimbOrder[Spt.EFFECT] as Array).push(0);
         defaultLimbPic[Spt.EFFECT] = new Array();
         defaultLimbPic[Spt.EFFECT][0] = 0;
         limbLinkage[Spt.HORSE] = new Array();
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":1,
            "fromJ":0,
            "toLimb":1,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":1,
            "fromJ":1,
            "toLimb":0,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":0,
            "fromJ":1,
            "toLimb":9,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":1,
            "fromJ":2,
            "toLimb":5,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":1,
            "fromJ":3,
            "toLimb":10,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":1,
            "fromJ":4,
            "toLimb":14,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":1,
            "fromJ":5,
            "toLimb":17,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":1,
            "fromJ":6,
            "toLimb":28,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":5,
            "fromJ":1,
            "toLimb":6,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":6,
            "fromJ":1,
            "toLimb":7,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":10,
            "fromJ":1,
            "toLimb":11,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":11,
            "fromJ":1,
            "toLimb":12,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":14,
            "fromJ":1,
            "toLimb":15,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":15,
            "fromJ":1,
            "toLimb":16,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":17,
            "fromJ":1,
            "toLimb":18,
            "toJ":0
         });
         (limbLinkage[Spt.HORSE] as Array).push({
            "fromLimb":18,
            "fromJ":1,
            "toLimb":19,
            "toJ":0
         });
         defaultLimbOrder[Spt.HORSE] = new Array();
         (defaultLimbOrder[Spt.HORSE] as Array).push(28);
         (defaultLimbOrder[Spt.HORSE] as Array).push(18);
         (defaultLimbOrder[Spt.HORSE] as Array).push(17);
         (defaultLimbOrder[Spt.HORSE] as Array).push(19);
         (defaultLimbOrder[Spt.HORSE] as Array).push(11);
         (defaultLimbOrder[Spt.HORSE] as Array).push(10);
         (defaultLimbOrder[Spt.HORSE] as Array).push(12);
         (defaultLimbOrder[Spt.HORSE] as Array).push(15);
         (defaultLimbOrder[Spt.HORSE] as Array).push(16);
         (defaultLimbOrder[Spt.HORSE] as Array).push(6);
         (defaultLimbOrder[Spt.HORSE] as Array).push(7);
         (defaultLimbOrder[Spt.HORSE] as Array).push(1);
         (defaultLimbOrder[Spt.HORSE] as Array).push(14);
         (defaultLimbOrder[Spt.HORSE] as Array).push(5);
         (defaultLimbOrder[Spt.HORSE] as Array).push(0);
         (defaultLimbOrder[Spt.HORSE] as Array).push(9);
         defaultLimbPic[Spt.HORSE] = new Array();
         _loc1_ = 0;
         while(_loc1_ <= 28)
         {
            defaultLimbPic[Spt.HORSE][_loc1_] = 0;
            _loc1_++;
         }
      }
      
      public static function RegisterRequiredClasses() : void
      {
         // method body index: 15 method index: 15
         AMF_util.RegisterClassAlias(SpriteLimb);
         AMF_util.RegisterClassAlias(LimbPose);
         AMF_util.RegisterClassAlias(Limb);
         AMF_util.RegisterClassAlias(LimbPic);
         AMF_util.RegisterClassAlias(LP);
         AMF_util.RegisterClassAlias(LZ);
         AMF_util.RegisterClassAlias(Frame);
         AMF_util.RegisterClassAlias(Matrix);
         AMF_util.RegisterClassAlias(Action);
         AMF_util.RegisterClassAlias(ActionGroup);
         AMF_util.RegisterClassAlias(RenderedPic);
         AMF_util.RegisterClassAlias(Body);
         AMF_util.RegisterClassAlias(Attack);
         AMF_util.RegisterClassAlias(Box);
         AMF_util.RegisterClassAlias(Pt);
         AMF_util.RegisterClassAlias(Piece);
         AMF_util.RegisterClassAlias(Cad);
         AMF_util.RegisterClassAlias(KeyTgr);
         AMF_util.RegisterClassAlias(A_KeyTgr);
      }
      
      private static function ClearFrameInActons(param1:Spt) : void
      {
         // method body index: 16 method index: 16
         cfia_i = 0;
         while(cfia_i < param1.action.length)
         {
            (param1.action[cfia_i] as Action).frame = null;
            ++cfia_i;
         }
      }
      
      private static function RestoreFrameInActons(param1:Spt) : void
      {
         // method body index: 17 method index: 17
         rfia_i = 0;
         while(rfia_i < param1.action.length)
         {
            (param1.action[rfia_i] as Action).frame = param1.frame[(param1.action[rfia_i] as Action).frameIndex] as Frame;
            ++rfia_i;
         }
      }
      
      private static function ClearActionsInActionGroups(param1:Spt) : void
      {
         // method body index: 18 method index: 18
         cg_i = 0;
         while(cg_i < param1.actionGroup.length)
         {
            cg_ag = param1.actionGroup[cg_i] as ActionGroup;
            cg_actionList = [];
            cg_actionIndexList = [];
            if(cg_ag != null)
            {
               cg_k = 0;
               while(cg_k < 4)
               {
                  if(cg_ag.action[cg_k] == null)
                  {
                     cg_ag.action[cg_k] = new Array();
                  }
                  cg_actionList = cg_ag.action[cg_k];
                  if(cg_ag.actionIndex[cg_k] == null)
                  {
                     cg_ag.actionIndex[cg_k] = new Array();
                  }
                  cg_actionIndexList = cg_ag.actionIndex[cg_k];
                  cg_j = 0;
                  while(cg_j < cg_actionList.length)
                  {
                     cg_a = cg_actionList[cg_j] as Action;
                     if(cg_a != null)
                     {
                        cg_actionIndexList[cg_j] = cg_actionList[cg_j].index;
                     }
                     else
                     {
                        cg_actionIndexList[cg_j] = -1;
                     }
                     cg_actionList[cg_j] = null;
                     ++cg_j;
                  }
                  ++cg_k;
               }
            }
            ++cg_i;
         }
      }
      
      private static function RestoreActionsInActonGroups(param1:Spt) : void
      {
         // method body index: 19 method index: 19
         var _loc2_:int = 0;
         rg_i = 0;
         while(rg_i < param1.actionGroup.length)
         {
            rg_ag = param1.actionGroup[rg_i] as ActionGroup;
            rg_actionList = [];
            rg_actionIndexList = [];
            if(rg_ag != null)
            {
               rg_k = 0;
               while(rg_k < 4)
               {
                  if(rg_ag.action[rg_k] == null)
                  {
                     rg_ag.action[rg_k] = new Array();
                  }
                  rg_actionList = rg_ag.action[rg_k];
                  if(rg_ag.actionIndex[rg_k] == null)
                  {
                     rg_ag.actionIndex[rg_k] = new Array();
                  }
                  rg_actionIndexList = rg_ag.actionIndex[rg_k];
                  rg_j = 0;
                  while(rg_j < rg_actionIndexList.length)
                  {
                     _loc2_ = rg_actionIndexList[rg_j] as int;
                     if(_loc2_ != -1)
                     {
                        rg_actionList[rg_j] = param1.action[_loc2_] as Action;
                     }
                     else
                     {
                        rg_actionList[rg_j] = null;
                     }
                     ++rg_j;
                  }
                  ++rg_k;
               }
            }
            ++rg_i;
         }
      }
      
      public static function SetLoadTime(param1:String) : void
      {
         // method body index: 20 method index: 20
         if(Global.spt[param1] != null && Global.spt[param1] is Spt)
         {
            return;
         }
         Global.startLoadTime[param1] = getTimer();
         if(Global.reloadTrial[param1] == null)
         {
            Global.reloadTrial[param1] = 0;
         }
         else
         {
            ++Global.reloadTrial[param1];
         }
         Global.spt[param1] = "loading...";
      }
      
      public static function SetHandlers(param1:Function, param2:Function, param3:Function, param4:Function, param5:String) : void
      {
         // method body index: 21 method index: 21
         var _loc6_:URLStream = new URLStream();
         _loc6_.addEventListener(Event.COMPLETE,param1);
         _loc6_.addEventListener(ProgressEvent.PROGRESS,param2);
         _loc6_.addEventListener(IOErrorEvent.IO_ERROR,param4);
         _loc6_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,param3);
         var _loc7_:String = Global.GetDownloadPath(param5) + param5 + "?random=" + Math.random() * 1000000;
         var _loc8_:URLRequest = new URLRequest(_loc7_);
         _loc6_.load(_loc8_);
      }
      
      private static function CountFileError(param1:String) : *
      {
         // method body index: 22 method index: 22
         if(Global.fileLoadError[param1] == null || Global.fileLoadError[param1] == undefined)
         {
            Global.fileLoadError[param1] = 1;
         }
         else
         {
            ++Global.fileLoadError[param1];
         }
         trace(" error " + param1 + " " + Global.fileLoadError[param1]);
         Global.startLoadTime[param1] = null;
         Global.spt[param1] = null;
      }
      
      private static function securityErrorHandler1(param1:SecurityErrorEvent) : void
      {
         // method body index: 23 method index: 23
         CountFileError(loadingURL1);
         loadingURL1 = null;
      }
      
      private static function securityErrorHandler2(param1:SecurityErrorEvent) : void
      {
         // method body index: 24 method index: 24
         CountFileError(loadingURL2);
         loadingURL2 = null;
      }
      
      private static function securityErrorHandler3(param1:SecurityErrorEvent) : void
      {
         // method body index: 25 method index: 25
         CountFileError(loadingURL3);
         loadingURL3 = null;
      }
      
      private static function securityErrorHandler4(param1:SecurityErrorEvent) : void
      {
         // method body index: 26 method index: 26
         CountFileError(loadingURL4);
         loadingURL4 = null;
      }
      
      private static function securityErrorHandler5(param1:SecurityErrorEvent) : void
      {
         // method body index: 27 method index: 27
         CountFileError(loadingURL5);
         loadingURL5 = null;
      }
      
      private static function securityErrorHandler6(param1:SecurityErrorEvent) : void
      {
         // method body index: 28 method index: 28
         CountFileError(loadingURL6);
         loadingURL6 = null;
      }
      
      private static function securityErrorHandler7(param1:SecurityErrorEvent) : void
      {
         // method body index: 29 method index: 29
         CountFileError(loadingURL7);
         loadingURL7 = null;
      }
      
      private static function securityErrorHandler8(param1:SecurityErrorEvent) : void
      {
         // method body index: 30 method index: 30
         CountFileError(loadingURL8);
         loadingURL8 = null;
      }
      
      private static function securityErrorHandler9(param1:SecurityErrorEvent) : void
      {
         // method body index: 31 method index: 31
         CountFileError(loadingURL9);
         loadingURL9 = null;
      }
      
      private static function ioErrorHandler1(param1:IOErrorEvent) : void
      {
         // method body index: 32 method index: 32
         CountFileError(loadingURL1);
         loadingURL1 = null;
      }
      
      private static function ioErrorHandler2(param1:IOErrorEvent) : void
      {
         // method body index: 33 method index: 33
         CountFileError(loadingURL2);
         loadingURL2 = null;
      }
      
      private static function ioErrorHandler3(param1:IOErrorEvent) : void
      {
         // method body index: 34 method index: 34
         CountFileError(loadingURL3);
         loadingURL3 = null;
      }
      
      private static function ioErrorHandler4(param1:IOErrorEvent) : void
      {
         // method body index: 35 method index: 35
         CountFileError(loadingURL4);
         loadingURL4 = null;
      }
      
      private static function ioErrorHandler5(param1:IOErrorEvent) : void
      {
         // method body index: 36 method index: 36
         CountFileError(loadingURL5);
         loadingURL5 = null;
      }
      
      private static function ioErrorHandler6(param1:IOErrorEvent) : void
      {
         // method body index: 37 method index: 37
         CountFileError(loadingURL6);
         loadingURL6 = null;
      }
      
      private static function ioErrorHandler7(param1:IOErrorEvent) : void
      {
         // method body index: 38 method index: 38
         CountFileError(loadingURL7);
         loadingURL7 = null;
      }
      
      private static function ioErrorHandler8(param1:IOErrorEvent) : void
      {
         // method body index: 39 method index: 39
         CountFileError(loadingURL8);
         loadingURL8 = null;
      }
      
      private static function ioErrorHandler9(param1:IOErrorEvent) : void
      {
         // method body index: 40 method index: 40
         CountFileError(loadingURL9);
         loadingURL9 = null;
      }
      
      public static function ProgressHandler1(param1:ProgressEvent) : void
      {
         // method body index: 41 method index: 41
         Global.startLoadTime[loadingURL1] = getTimer();
      }
      
      public static function ProgressHandler2(param1:ProgressEvent) : void
      {
         // method body index: 42 method index: 42
         Global.startLoadTime[loadingURL2] = getTimer();
      }
      
      public static function ProgressHandler3(param1:ProgressEvent) : void
      {
         // method body index: 43 method index: 43
         Global.startLoadTime[loadingURL3] = getTimer();
      }
      
      public static function ProgressHandler4(param1:ProgressEvent) : void
      {
         // method body index: 44 method index: 44
         Global.startLoadTime[loadingURL4] = getTimer();
      }
      
      public static function ProgressHandler5(param1:ProgressEvent) : void
      {
         // method body index: 45 method index: 45
         Global.startLoadTime[loadingURL5] = getTimer();
      }
      
      public static function ProgressHandler6(param1:ProgressEvent) : void
      {
         // method body index: 46 method index: 46
         Global.startLoadTime[loadingURL6] = getTimer();
      }
      
      public static function ProgressHandler7(param1:ProgressEvent) : void
      {
         // method body index: 47 method index: 47
         Global.startLoadTime[loadingURL7] = getTimer();
      }
      
      public static function ProgressHandler8(param1:ProgressEvent) : void
      {
         // method body index: 48 method index: 48
         Global.startLoadTime[loadingURL8] = getTimer();
      }
      
      public static function ProgressHandler9(param1:ProgressEvent) : void
      {
         // method body index: 49 method index: 49
         Global.startLoadTime[loadingURL9] = getTimer();
      }
      
      public static function LoadFromURL1(param1:String) : void
      {
         // method body index: 50 method index: 50
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL1 = param1;
         SetHandlers(LoadCompleteHandler1,ProgressHandler1,securityErrorHandler1,ioErrorHandler1,param1);
      }
      
      public static function LoadFromURL2(param1:String) : void
      {
         // method body index: 51 method index: 51
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL2 = param1;
         SetHandlers(LoadCompleteHandler2,ProgressHandler2,securityErrorHandler2,ioErrorHandler2,param1);
      }
      
      public static function LoadFromURL3(param1:String) : void
      {
         // method body index: 52 method index: 52
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL3 = param1;
         SetHandlers(LoadCompleteHandler3,ProgressHandler3,securityErrorHandler3,ioErrorHandler3,param1);
      }
      
      public static function LoadFromURL4(param1:String) : void
      {
         // method body index: 53 method index: 53
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL4 = param1;
         SetHandlers(LoadCompleteHandler4,ProgressHandler4,securityErrorHandler4,ioErrorHandler4,param1);
      }
      
      public static function LoadFromURL5(param1:String) : void
      {
         // method body index: 54 method index: 54
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL5 = param1;
         SetHandlers(LoadCompleteHandler5,ProgressHandler5,securityErrorHandler5,ioErrorHandler5,param1);
      }
      
      public static function LoadFromURL6(param1:String) : void
      {
         // method body index: 55 method index: 55
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL6 = param1;
         SetHandlers(LoadCompleteHandler6,ProgressHandler6,securityErrorHandler6,ioErrorHandler6,param1);
      }
      
      public static function LoadFromURL7(param1:String) : void
      {
         // method body index: 56 method index: 56
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL7 = param1;
         SetHandlers(LoadCompleteHandler7,ProgressHandler7,securityErrorHandler7,ioErrorHandler7,param1);
      }
      
      public static function LoadFromURL8(param1:String) : void
      {
         // method body index: 57 method index: 57
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL8 = param1;
         SetHandlers(LoadCompleteHandler8,ProgressHandler8,securityErrorHandler8,ioErrorHandler8,param1);
      }
      
      public static function LoadFromURL9(param1:String) : void
      {
         // method body index: 58 method index: 58
         G.log("LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL9 = param1;
         SetHandlers(LoadCompleteHandler9,ProgressHandler9,securityErrorHandler9,ioErrorHandler9,param1);
      }
      
      private static function LoadCompleteHandler1(param1:Event) : void
      {
         // method body index: 59 method index: 59
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL1);
            loadingURL1 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL1);
            loadingURL1 = null;
         }
      }
      
      private static function LoadCompleteHandler2(param1:Event) : void
      {
         // method body index: 60 method index: 60
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL2);
            loadingURL2 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL2);
            loadingURL2 = null;
         }
      }
      
      private static function LoadCompleteHandler3(param1:Event) : void
      {
         // method body index: 61 method index: 61
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL3);
            loadingURL3 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL3);
            loadingURL3 = null;
         }
      }
      
      private static function LoadCompleteHandler4(param1:Event) : void
      {
         // method body index: 62 method index: 62
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL4);
            loadingURL4 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL4);
            loadingURL4 = null;
         }
      }
      
      private static function LoadCompleteHandler5(param1:Event) : void
      {
         // method body index: 63 method index: 63
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL5);
            loadingURL5 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL5);
            loadingURL5 = null;
         }
      }
      
      private static function LoadCompleteHandler6(param1:Event) : void
      {
         // method body index: 64 method index: 64
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL6);
            loadingURL6 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL6);
            loadingURL6 = null;
         }
      }
      
      private static function LoadCompleteHandler7(param1:Event) : void
      {
         // method body index: 65 method index: 65
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL7);
            loadingURL7 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL7);
            loadingURL7 = null;
         }
      }
      
      private static function LoadCompleteHandler8(param1:Event) : void
      {
         // method body index: 66 method index: 66
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL8);
            loadingURL8 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL8);
            loadingURL8 = null;
         }
      }
      
      private static function LoadCompleteHandler9(param1:Event) : void
      {
         // method body index: 67 method index: 67
         var bytes:ByteArray = null;
         var event:Event = param1;
         RegisterRequiredClasses();
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL9);
            loadingURL9 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL9);
            loadingURL9 = null;
         }
      }
      
      public static function LoadFromCompressedBytes(param1:ByteArray, param2:String) : Spt
      {
         // method body index: 68 method index: 68
         if(Global.spt[param2] != null && Global.spt[param2] is Spt)
         {
            return Global.spt[param2];
         }
         Global.CountTimeStart(param2);
         RegisterRequiredClasses();
         var _loc3_:ByteArray = param1.readObject() as ByteArray;
         _loc3_.uncompress();
         return LoadFromBytes(_loc3_,param2);
      }
      
      private static function LoadFromBytes(param1:ByteArray, param2:String) : Spt
      {
         // method body index: 69 method index: 69
         if(Global.spt[param2] != null && Global.spt[param2] is Spt)
         {
            return Global.spt[param2];
         }
         tempspt = null;
         dbWarningShown = false;
         header = param1.readUTF();
         if(header != "Spt" && header != "SptO")
         {
            throw new Error("Invalid Sprite file.");
         }
         if(header == "Spt")
         {
            tempspt = AMF_util.AMFbytesToObject(param1.readObject() as ByteArray,Spt) as Spt;
         }
         else
         {
            AMF_util.RegisterClassAlias(Spt);
            tempspt = param1.readObject() as Spt;
         }
         tempspt.GenFH();
         tempspt.MatchSpriteLimb();
         refSpt_Spt = Global.sptHash[tempspt.refSpt] as Spt;
         tempName = "";
         ti = 0;
         while(ti < tempspt.frame.length)
         {
            tf = tempspt.frame[ti] as Frame;
            if(tf.rsi != -1 && tf.rsn != "" && refSpt_Spt != null)
            {
               if(refSpt_Spt.fh[tf.rsn] != null)
               {
                  tf.rsi = refSpt_Spt.fh[tf.rsn];
               }
               else
               {
                  tf.rsi = -1;
                  tf.rsn = "";
               }
            }
            if(tf.rsi != -1 && tf.rsn != "" && refSpt_Spt != null)
            {
               refSptF = refSpt_Spt.frame[tf.rsi] as Frame;
               if(refSptF != null)
               {
                  tf.limbPose = refSptF.limbPose;
                  tf.upLimbs = refSptF.upLimbs;
                  tf.lowLimbs = refSptF.lowLimbs;
                  tf.lowAtBottom = refSptF.lowAtBottom;
                  tf.ULseparate = refSptF.ULseparate;
                  tf.footA = refSptF.footA;
                  tf.footDy = refSptF.footDy;
                  tf.rootDx = refSptF.rootDx;
                  if(refSptF.refIndex > 0)
                  {
                     ri = tempspt.fh[refSpt_Spt.fn[refSptF.refIndex]];
                     if(ri > 0 && ri < tempspt.frame.length)
                     {
                        tf.refIndex = ri;
                     }
                     else
                     {
                        tf.refIndex = 0;
                     }
                  }
                  else
                  {
                     tf.refIndex = 0;
                  }
                  if(refSptF.refIndex_2 > 0)
                  {
                     ri = tempspt.fh[refSpt_Spt.fn[refSptF.refIndex_2]];
                     if(ri > 0 && ri < tempspt.frame.length)
                     {
                        tf.refIndex_2 = ri;
                     }
                     else
                     {
                        tf.refIndex_2 = 0;
                     }
                  }
                  else
                  {
                     tf.refIndex_2 = 0;
                  }
               }
            }
            if(tf.lmat == null)
            {
               tf.lmat = new Array();
               tj = 0;
               while(tj < tf.limbPose.length)
               {
                  tf.lmat.push((tf.limbPose[tj] as LimbPose).matrix);
                  (tf.limbPose[tj] as LimbPose).matrix = null;
                  ++tj;
               }
            }
            if(tf.refIndex > 0 && tf.refIndex < tempspt.frame.length)
            {
               tf.ref = tempspt.frame[tf.refIndex] as Frame;
            }
            if(tf.refIndex_2 > 0 && tf.refIndex_2 < tempspt.frame.length)
            {
               tf.ref_2 = tempspt.frame[tf.refIndex_2] as Frame;
            }
            if(tf.attack == null)
            {
               tf.attack = new Array();
            }
            if(tf.body == null)
            {
               tf.body = new Array();
            }
            if(tf.editAttack == null)
            {
               tf.editAttack = new Array();
            }
            if(tf.editBody == null)
            {
               tf.editBody = new Array();
            }
            CheckCopyRefPt(tf.cat);
            CheckCopyRefPt(tf.ite);
            if(tf.cre != null)
            {
               tj = 0;
               while(tj < tf.cre.length)
               {
                  CheckCopyRefPt(tf.cre[tj]);
                  ++tj;
               }
            }
            tpt = tf.cat as Pt;
            if(tpt != null)
            {
               if(tpt.refName == null && tpt.ref != -1)
               {
                  tpt.refName = (Global.pt[tpt.ref] as PtWithName).name;
               }
            }
            tpt = tf.ite as Pt;
            if(tpt != null)
            {
               if(tpt.refName == null && tpt.ref != -1)
               {
                  tpt.refName = (Global.pt[tpt.ref] as PtWithName).name;
               }
            }
            tj = 0;
            while(tj < tf.attack.length)
            {
               loadAtk = tf.attack[tj] as Box;
               if(Global.attackHash[loadAtk.refName] == null)
               {
                  trace("Warning! attackHash of " + loadAtk.refName + " in " + tf.index + " of " + tempspt.name + " not found!");
                  loadAtk.ref = -1;
               }
               else
               {
                  loadAtk.ref = Global.attackHash[loadAtk.refName];
               }
               ++tj;
            }
            if(tf.cat != null && tf.cat.vx != 0 && tf.cat.ref == -1)
            {
               trace("Warning - " + tempspt.name + ": Cat of frame " + ti + " has non-zero vx and not using ref.");
            }
            if(tf.dbx1 == 0 && !dbWarningShown)
            {
               dbWarningShown = true;
               trace("Warning - " + tempspt.name + ": has at least 1 frame (" + ti + ") without drawing bounding box.  Please click \'Crop\' at action page of sprite editor for it.");
            }
            if(tf.cx1 == -1 && tf.ref == null)
            {
               trace("Warning - " + tempspt.name + ": has a frame (" + ti + ") without Crop area measured (upper).");
            }
            if(tf.cx1_2 == -1 && tf.ULseparate && tf.ref_2 == null)
            {
               trace("Warning - " + tempspt.name + ": has a frame (" + ti + ") without Crop area measured (lower).");
            }
            ++ti;
         }
         if(G.pic_r > 1.1 && tempspt.id != "global" && tempspt.id != "item")
         {
            ti = 0;
            while(ti < tempspt.frame.length)
            {
               tf = tempspt.frame[ti] as Frame;
               r_limbs = tf.uz;
               if(r_limbs != null)
               {
                  r_j = 0;
                  while(r_j < r_limbs.length)
                  {
                     r_z = r_limbs[r_j] as LZ;
                     mat = Mrx.clone();
                     mat.concat(r_z.m);
                     r_z.m = mat.clone();
                     ++r_j;
                  }
               }
               r_limbs = tf.lz;
               if(r_limbs != null)
               {
                  r_j = 0;
                  while(r_j < r_limbs.length)
                  {
                     r_z = r_limbs[r_j] as LZ;
                     mat = Mrx.clone();
                     mat.concat(r_z.m);
                     r_z.m = mat.clone();
                     ++r_j;
                  }
               }
               ++ti;
            }
         }
         RestoreFrameInActons(tempspt);
         RestoreActionsInActonGroups(tempspt);
         if(tempspt.type == Spt.ITEM)
         {
            ti = 0;
            while(ti < tempspt.actionGroup.length)
            {
               loadAG = tempspt.actionGroup[ti] as ActionGroup;
               if(loadAG != null)
               {
                  if(loadAG.ite_atkName1 == "")
                  {
                     loadAG.ite_atk1 = 0;
                  }
                  else if(Global.attackHash[loadAG.ite_atkName1] == null)
                  {
                     trace("Warning! attackHash of " + loadAG.ite_atkName1 + " not found! (action group[" + ti + "]");
                     loadAG.ite_atk1 = 0;
                  }
                  else
                  {
                     loadAG.ite_atk1 = Global.attackHash[loadAG.ite_atkName1];
                  }
                  if(loadAG.ite_atkName2 == "")
                  {
                     loadAG.ite_atk2 = 0;
                  }
                  else if(Global.attackHash[loadAG.ite_atkName2] == null)
                  {
                     trace("Warning! attackHash of " + loadAG.ite_atkName2 + " not found! (action group[" + ti + "]");
                     loadAG.ite_atk2 = 0;
                  }
                  else
                  {
                     loadAG.ite_atk2 = Global.attackHash[loadAG.ite_atkName2];
                  }
                  tj = 0;
                  while(tj < loadAG.piece.length)
                  {
                     piece = loadAG.piece[tj] as Piece;
                     if(piece.i < globalSpt.action.length)
                     {
                        piece.fi = (globalSpt.action[piece.i] as Action).frameIndex;
                     }
                     else
                     {
                        trace("Warning! global spt piece action index out of range " + tempspt.name + " piece.i=" + piece.i + "!");
                     }
                     ++tj;
                  }
               }
               ++ti;
            }
         }
         if(tempspt.st_rate == 0)
         {
            tempspt.st_rate = tempspt.runSpeedX * tempspt.runSpeedX / 576;
            if(tempspt.st_rate > 1.3)
            {
               tempspt.st_rate = 1.3;
            }
            if(tempspt.st_rate < 0.7)
            {
               tempspt.st_rate = 0.7;
            }
         }
         if(tempspt.st_rate > 1.1)
         {
            tempspt.st_rate = 1.1;
         }
         if(tempspt.st_rate < 0.9)
         {
            tempspt.st_rate = 0.9;
         }
         tempspt.all_limb_loaded = [];
         if(param2 != null)
         {
            Global.spt[param2] = tempspt;
         }
         if(tempspt.id != null)
         {
            Global.sptHash[tempspt.id] = tempspt;
         }
         if(globalSpt == null && tempspt.id == "global")
         {
            globalSpt = tempspt;
         }
         if(itemSpt == null && tempspt.id == "item")
         {
            itemSpt = tempspt;
         }
         if(Global.spt_is_being_loaded[tempspt.id] == true)
         {
            Global.spt_is_being_loaded[tempspt.id] = false;
         }
         Global.CountTimeEnd(param2);
         tempspt.lmed = true;
         if(header != "SptO" && G.run_on_Mac)
         {
            trace("Save2( tempspt, \"" + "spt_data/_resave_" + tempspt.id + ".spt" + "\" );");
            Save2(tempspt,File.applicationDirectory.resolvePath("spt_data/_resave_" + tempspt.id + ".spt").nativePath);
         }
         return tempspt;
      }
      
      public static function CheckCopyRef(param1:Spt) : void
      {
         // method body index: 70 method index: 70
         var _loc2_:Frame = null;
         ccr_i = 0;
         while(ccr_i < param1.frame.length)
         {
            _loc2_ = param1.frame[ccr_i] as Frame;
            if(_loc2_.attack.length > 0)
            {
               CheckCopyRefAttack(_loc2_);
            }
            CheckCopyRefPt(_loc2_.cat);
            CheckCopyRefPt(_loc2_.ite);
            ++ccr_i;
         }
      }
      
      public static function CheckCopyRefPt(param1:Pt) : void
      {
         // method body index: 71 method index: 71
         if(param1 != null)
         {
            if(param1.refName != null && param1.ref != -1)
            {
               if(Global.ptHash[param1.refName] == null)
               {
                  trace("warning, ptHash of " + param1.refName + " not found!!!");
               }
               else
               {
                  param1.ref = Global.ptHash[param1.refName];
               }
            }
            if(param1.ref >= 0 && param1.ref < Global.pt.length)
            {
               Pt.CopyRefAttributes(param1,Global.pt[param1.ref] as Pt);
            }
         }
      }
      
      private static function CheckCopyRefAttack(param1:Frame) : void
      {
         // method body index: 72 method index: 72
      }
      
      public static function LMall() : void
      {
         // method body index: 73 method index: 73
         var _loc1_:int = 0;
         var _loc2_:String = null;
         for(_loc2_ in Global.sptHash)
         {
            trace("call lm " + _loc2_);
            (Global.sptHash[_loc2_] as Spt).LM();
         }
      }
      
      public static function ULMall() : void
      {
         // method body index: 74 method index: 74
         var _loc1_:int = 0;
         var _loc2_:String = null;
         for(_loc2_ in Global.sptHash)
         {
            (Global.sptHash[_loc2_] as Spt).ULM();
         }
      }
      
      public static function Save2(param1:Spt, param2:String) : void
      {
         // method body index: 75 method index: 75
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         Save(param1,new File(param2));
         if(param1.frame != null)
         {
            _loc4_ = new Array();
            _loc5_ = new Array();
            _loc6_ = new Array();
            _loc3_ = 0;
            while(_loc3_ < param1.frame.length)
            {
               _loc4_[_loc3_] = (param1.frame[_loc3_] as Frame).limbPose;
               (param1.frame[_loc3_] as Frame).limbPose = null;
               _loc5_[_loc3_] = (param1.frame[_loc3_] as Frame).upLimbs;
               (param1.frame[_loc3_] as Frame).upLimbs = null;
               _loc6_[_loc3_] = (param1.frame[_loc3_] as Frame).lowLimbs;
               (param1.frame[_loc3_] as Frame).lowLimbs = null;
               _loc3_++;
            }
            Save(param1,new File(param2 + "0"));
            SaveO(param1,new File(param2 + "o"));
            _loc3_ = 0;
            while(_loc3_ < param1.frame.length)
            {
               (param1.frame[_loc3_] as Frame).limbPose = _loc4_[_loc3_];
               (param1.frame[_loc3_] as Frame).lowLimbs = _loc6_[_loc3_];
               (param1.frame[_loc3_] as Frame).upLimbs = _loc5_[_loc3_];
               _loc3_++;
            }
         }
      }
      
      public static function Save(param1:Spt, param2:File) : void
      {
         // method body index: 76 method index: 76
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:SpriteLimb = null;
         var _loc8_:Frame = null;
         var _loc18_:Frame = null;
         Global.nowSaving = true;
         param1.ResetFrameIndex();
         RegisterRequiredClasses();
         var _loc6_:ByteArray = new ByteArray();
         _loc6_.writeUTF("Spt");
         var _loc9_:Array = new Array();
         var _loc10_:Array = new Array();
         var _loc11_:Array = param1.renderedPic;
         var _loc12_:Array = param1.renderedPic_2;
         var _loc13_:Array = param1.fh;
         var _loc14_:Array = param1.fn;
         param1.fh = null;
         param1.fn = null;
         param1.renderedPic = new Array();
         param1.renderedPic_2 = new Array();
         param1.renderedPicH = new Array();
         param1.renderedPic_2H = new Array();
         var _loc15_:Array = new Array();
         var _loc16_:Array = new Array();
         _loc3_ = 0;
         while(_loc3_ < param1.spriteLimb.length)
         {
            _loc7_ = param1.spriteLimb[_loc3_] as SpriteLimb;
            _loc9_.push(_loc7_.limb);
            _loc10_.push(_loc7_.limbs);
            _loc7_.limb = null;
            _loc7_.limbs = [];
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.frame.length)
         {
            _loc8_ = param1.frame[_loc3_] as Frame;
            _loc8_.rendered = [];
            _loc15_[_loc3_] = _loc8_.ref;
            _loc16_[_loc3_] = _loc8_.ref_2;
            _loc8_.ref = null;
            _loc8_.ref_2 = null;
            if(_loc8_.rsi != -1)
            {
               _loc8_.limbPose = new Array();
               _loc8_.upLimbs = new Array();
               _loc8_.lowLimbs = new Array();
            }
            _loc3_++;
         }
         ClearActionsInActionGroups(param1);
         ClearFrameInActons(param1);
         _loc6_.writeObject(AMF_util.ObjectToAMFbytes(param1,Spt));
         var _loc17_:Spt = Global.sptHash[param1.refSpt] as Spt;
         _loc3_ = 0;
         while(_loc3_ < param1.frame.length)
         {
            _loc8_ = param1.frame[_loc3_] as Frame;
            _loc8_.ref = _loc15_[_loc3_];
            _loc8_.ref_2 = _loc16_[_loc3_];
            if(_loc8_.rsi != -1 && _loc17_ != null)
            {
               _loc18_ = _loc17_.frame[_loc8_.rsi] as Frame;
               if(_loc18_ != null)
               {
                  _loc8_.limbPose = _loc18_.limbPose;
                  _loc8_.upLimbs = _loc18_.upLimbs;
                  _loc8_.lowLimbs = _loc18_.lowLimbs;
                  _loc8_.lowAtBottom = _loc18_.lowAtBottom;
                  _loc8_.ULseparate = _loc18_.ULseparate;
                  _loc8_.footA = _loc18_.footA;
                  _loc8_.footDy = _loc18_.footDy;
                  _loc8_.rootDx = _loc18_.rootDx;
               }
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.spriteLimb.length)
         {
            _loc7_ = param1.spriteLimb[_loc3_] as SpriteLimb;
            _loc7_.limb = _loc9_[_loc3_];
            _loc7_.limbs = _loc10_[_loc3_];
            _loc3_++;
         }
         RestoreFrameInActons(param1);
         RestoreActionsInActonGroups(param1);
         param1.renderedPic = _loc11_;
         param1.renderedPic_2 = _loc12_;
         param1.fh = _loc13_;
         param1.fn = _loc14_;
         _loc6_.compress();
         var _loc19_:FileStream = new FileStream();
         _loc19_.open(param2,FileMode.WRITE);
         _loc19_.writeObject(_loc6_);
         _loc19_.close();
         Global.spt[param2.nativePath] = param1;
         Global.sptHash[param1.id] = param1;
         Global.nowSaving = false;
      }
      
      public static function LoadFromFile(param1:File) : Spt
      {
         // method body index: 77 method index: 77
         RegisterRequiredClasses();
         var _loc2_:String = param1.nativePath.replace(File.applicationDirectory.nativePath + "/","").replace(File.applicationDirectory.nativePath + "\\","").split("\\").join("/");
         if(Global.spt[_loc2_] != null && Global.spt[_loc2_] is Spt)
         {
            return Global.spt[_loc2_] as Spt;
         }
         var _loc3_:FileStream = new FileStream();
         _loc3_.open(param1,FileMode.READ);
         var _loc4_:ByteArray = _loc3_.readObject() as ByteArray;
         _loc4_.uncompress();
         _loc3_.close();
         return LoadFromBytes(_loc4_,_loc2_);
      }
      
      public static function SaveO(param1:Spt, param2:File) : void
      {
         // method body index: 78 method index: 78
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:SpriteLimb = null;
         var _loc8_:Frame = null;
         var _loc18_:Frame = null;
         Global.nowSaving = true;
         param1.ResetFrameIndex();
         RegisterRequiredClasses();
         var _loc6_:ByteArray = new ByteArray();
         _loc6_.writeUTF("SptO");
         var _loc9_:Array = new Array();
         var _loc10_:Array = new Array();
         var _loc11_:Array = param1.renderedPic;
         var _loc12_:Array = param1.renderedPic_2;
         var _loc13_:Array = param1.fh;
         var _loc14_:Array = param1.fn;
         param1.fh = null;
         param1.fn = null;
         param1.renderedPic = new Array();
         param1.renderedPic_2 = new Array();
         param1.renderedPicH = new Array();
         param1.renderedPic_2H = new Array();
         var _loc15_:Array = new Array();
         var _loc16_:Array = new Array();
         _loc3_ = 0;
         while(_loc3_ < param1.spriteLimb.length)
         {
            _loc7_ = param1.spriteLimb[_loc3_] as SpriteLimb;
            _loc9_.push(_loc7_.limb);
            _loc10_.push(_loc7_.limbs);
            _loc7_.limb = null;
            _loc7_.limbs = [];
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.frame.length)
         {
            _loc8_ = param1.frame[_loc3_] as Frame;
            _loc8_.rendered = [];
            _loc15_[_loc3_] = _loc8_.ref;
            _loc16_[_loc3_] = _loc8_.ref_2;
            _loc8_.ref = null;
            _loc8_.ref_2 = null;
            if(_loc8_.rsi != -1)
            {
               _loc8_.limbPose = new Array();
               _loc8_.upLimbs = new Array();
               _loc8_.lowLimbs = new Array();
            }
            _loc3_++;
         }
         ClearActionsInActionGroups(param1);
         ClearFrameInActons(param1);
         _loc6_.writeObject(param1);
         var _loc17_:Spt = Global.sptHash[param1.refSpt] as Spt;
         _loc3_ = 0;
         while(_loc3_ < param1.frame.length)
         {
            _loc8_ = param1.frame[_loc3_] as Frame;
            _loc8_.ref = _loc15_[_loc3_];
            _loc8_.ref_2 = _loc16_[_loc3_];
            if(_loc8_.rsi != -1 && _loc17_ != null)
            {
               _loc18_ = _loc17_.frame[_loc8_.rsi] as Frame;
               if(_loc18_ != null)
               {
                  _loc8_.limbPose = _loc18_.limbPose;
                  _loc8_.upLimbs = _loc18_.upLimbs;
                  _loc8_.lowLimbs = _loc18_.lowLimbs;
                  _loc8_.lowAtBottom = _loc18_.lowAtBottom;
                  _loc8_.ULseparate = _loc18_.ULseparate;
                  _loc8_.footA = _loc18_.footA;
                  _loc8_.footDy = _loc18_.footDy;
                  _loc8_.rootDx = _loc18_.rootDx;
               }
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.spriteLimb.length)
         {
            _loc7_ = param1.spriteLimb[_loc3_] as SpriteLimb;
            _loc7_.limb = _loc9_[_loc3_];
            _loc7_.limbs = _loc10_[_loc3_];
            _loc3_++;
         }
         RestoreFrameInActons(param1);
         RestoreActionsInActonGroups(param1);
         param1.renderedPic = _loc11_;
         param1.renderedPic_2 = _loc12_;
         param1.fh = _loc13_;
         param1.fn = _loc14_;
         _loc6_.compress();
         var _loc19_:FileStream = new FileStream();
         _loc19_.open(param2,FileMode.WRITE);
         _loc19_.writeObject(_loc6_);
         _loc19_.close();
         Global.spt[param2.nativePath] = param1;
         Global.sptHash[param1.id] = param1;
         Global.nowSaving = false;
      }
      
      public function AddLmiFile(param1:String) : void
      {
         // method body index: 80 method index: 80
         found = false;
         alf_i = this.lmiFiles.length - 1;
         while(alf_i >= 0)
         {
            if(this.lmiFiles[alf_i] as String == param1)
            {
               found = true;
               break;
            }
            --alf_i;
         }
         if(!found)
         {
            this.lmiFiles.push(param1);
         }
      }
      
      public function RemoveLmiFile(param1:String) : void
      {
         // method body index: 81 method index: 81
         rlf_i = this.lmiFiles.length - 1;
         while(rlf_i >= 0)
         {
            if(this.lmiFiles[rlf_i] as String == param1)
            {
               this.lmiFiles.splice(rlf_i,1);
            }
            --rlf_i;
         }
      }
      
      public function MatchSpriteLimb() : void
      {
         // method body index: 82 method index: 82
         ti = 0;
         while(ti < this.lmiFiles.length)
         {
            if(this.lmiFiles[ti] != null)
            {
               this.lmiFiles[ti] = (this.lmiFiles[ti] as String).split("\\").join("/");
            }
            ++ti;
         }
         ti = 0;
         while(ti < this.spriteLimb.length)
         {
            tempSpriteLimb = this.spriteLimb[ti] as SpriteLimb;
            tempSpriteLimb.limb = Global.limb[tempSpriteLimb.limbName];
            if(tempSpriteLimb.limbNames["a"] != undefined)
            {
               tempSpriteLimb.limbs["a"] = Global.limb[tempSpriteLimb.limbNames["a"]];
            }
            if(tempSpriteLimb.limbNames["b"] != undefined)
            {
               tempSpriteLimb.limbs["b"] = Global.limb[tempSpriteLimb.limbNames["b"]];
            }
            if(tempSpriteLimb.limbNames["c"] != undefined)
            {
               tempSpriteLimb.limbs["c"] = Global.limb[tempSpriteLimb.limbNames["c"]];
            }
            if(tempSpriteLimb.limbNames["d"] != undefined)
            {
               tempSpriteLimb.limbs["d"] = Global.limb[tempSpriteLimb.limbNames["d"]];
            }
            if(tempSpriteLimb.limbNames["e"] != undefined)
            {
               tempSpriteLimb.limbs["e"] = Global.limb[tempSpriteLimb.limbNames["e"]];
            }
            if(tempSpriteLimb.limbNames["f"] != undefined)
            {
               tempSpriteLimb.limbs["f"] = Global.limb[tempSpriteLimb.limbNames["f"]];
            }
            ++ti;
         }
      }
      
      public function GenFH() : void
      {
         // method body index: 83 method index: 83
         gfh_temps = "";
         this.fh = new Array();
         this.fn = new Array();
         gfh_j = 0;
         gfh_i = 0;
         while(gfh_i < this.frame.length)
         {
            gfh_f = this.frame[gfh_i] as Frame;
            if(gfh_f != null)
            {
               if(gfh_f.name != "")
               {
                  gfh_temps = gfh_f.name;
                  gfh_j = 0;
               }
               if(this.fh[gfh_temps + "." + gfh_j] != null)
               {
                  gfh_f.name = "//<Err>Exists@" + this.fh[gfh_temps + "." + gfh_j] + "-" + gfh_f.name;
                  gfh_temps = gfh_f.name;
               }
               this.fh[gfh_temps + "." + gfh_j] = gfh_i;
               this.fn[gfh_i] = gfh_temps + "." + gfh_j;
            }
            else
            {
               this.fn[gfh_i] = "";
            }
            if(gfh_temps != "")
            {
               ++gfh_j;
            }
            ++gfh_i;
         }
      }
      
      public function SetRelatedLimbPosesToTheSameScale_Rotation_And_LimbPicIndex_And_Order(param1:int) : void
      {
         // method body index: 84 method index: 84
         this.SetLimbPosesToTheSameScale_Rotation_And_Dxy(param1,26,22);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,8,7);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,13,12);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,31,0);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,33,1);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,23,1);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,35,6);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,36,11);
         this.SetLimbPosesToTheSameScale_Rotation_And_Dxy(param1,37,15);
         this.SetLimbPosesToTheSameScale_Rotation_And_Dxy(param1,38,18);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,39,16);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,40,19);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,41,20);
         this.SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1,42,24);
      }
      
      public function SetLimbPosesOrderOneOver(param1:int, param2:int, param3:int) : void
      {
         // method body index: 85 method index: 85
         sl_f = this.frame[param1];
         sl_lp1 = sl_f.limbPose[param2] as LimbPose;
         sl_lp2 = sl_f.limbPose[param3] as LimbPose;
         if(sl_f.limbPose[param2] == null || sl_f.limbPose[param3] == null)
         {
            return;
         }
         if(sl_lp1 == null || sl_lp2 == null || sl_lp1.limbPicIndex == -1 || sl_lp2.limbPicIndex == -1)
         {
            return;
         }
         if(this.frame != null)
         {
            sl_ai = -1;
            sl_bi = -1;
            sl_i = 0;
            while(sl_i < sl_f.upLimbs.length)
            {
               if(sl_f.upLimbs[sl_i] == param2)
               {
                  sl_ai = sl_i;
               }
               if(sl_f.upLimbs[sl_i] == param3)
               {
                  sl_bi = sl_i;
               }
               ++sl_i;
            }
            if(sl_ai != -1 && sl_bi != -1)
            {
               if(sl_ai > sl_bi + 1)
               {
                  sl_i = sl_ai;
                  sl_j = 0;
                  while(sl_j < sl_ai - (sl_bi + 1))
                  {
                     sl_temp = sl_f.upLimbs[sl_i];
                     sl_f.upLimbs[sl_i] = sl_f.upLimbs[sl_i - 1];
                     sl_f.upLimbs[sl_i - 1] = sl_temp;
                     --sl_i;
                     ++sl_j;
                  }
               }
               else if(sl_ai < sl_bi)
               {
                  sl_i = sl_ai;
                  sl_j = 0;
                  while(sl_j < sl_bi - sl_ai)
                  {
                     sl_temp = sl_f.upLimbs[sl_i];
                     sl_f.upLimbs[sl_i] = sl_f.upLimbs[sl_i + 1];
                     sl_f.upLimbs[sl_i + 1] = sl_temp;
                     ++sl_i;
                     ++sl_j;
                  }
               }
            }
            else
            {
               sl_ai = -1;
               sl_bi = -1;
               sl_i = 0;
               while(sl_i < sl_f.lowLimbs.length)
               {
                  if(sl_f.lowLimbs[sl_i] == param2)
                  {
                     sl_ai = sl_i;
                  }
                  if(sl_f.lowLimbs[sl_i] == param3)
                  {
                     sl_bi = sl_i;
                  }
                  ++sl_i;
               }
               if(sl_ai != -1 && sl_bi != -1)
               {
                  if(sl_ai > sl_bi + 1)
                  {
                     sl_i = sl_ai;
                     sl_j = 0;
                     while(sl_j < sl_ai - (sl_bi + 1))
                     {
                        sl_temp = sl_f.lowLimbs[sl_i];
                        sl_f.lowLimbs[sl_i] = sl_f.lowLimbs[sl_i - 1];
                        sl_f.lowLimbs[sl_i - 1] = sl_temp;
                        --sl_i;
                        ++sl_j;
                     }
                  }
                  else if(sl_ai < sl_bi)
                  {
                     sl_i = sl_ai;
                     sl_j = 0;
                     while(sl_j < sl_bi - sl_ai)
                     {
                        sl_temp = sl_f.lowLimbs[sl_i];
                        sl_f.lowLimbs[sl_i] = sl_f.lowLimbs[sl_i + 1];
                        sl_f.lowLimbs[sl_i + 1] = sl_temp;
                        ++sl_i;
                        ++sl_j;
                     }
                  }
               }
            }
         }
      }
      
      public function SetLimbPosesToTheSameScale_Rotation_And_LimbPicIndex(param1:int, param2:int, param3:int) : void
      {
         // method body index: 86 method index: 86
         sp_f = this.frame[param1];
         sp_lp1 = sp_f.limbPose[param2] as LimbPose;
         sp_lp2 = sp_f.limbPose[param3] as LimbPose;
         sp_sptLimb = this.spriteLimb[param2] as SpriteLimb;
         if(sp_sptLimb == null || sp_sptLimb.limb == null)
         {
            return;
         }
         if(sp_lp1 != null && sp_lp2 != null)
         {
            sp_lp1.xScale = sp_lp2.xScale;
            sp_lp1.yScale = sp_lp2.yScale;
            sp_lp1.rotation = sp_lp2.rotation;
            sp_lp1.limbPicIndex = sp_lp2.limbPicIndex;
            if(sp_lp1.limbPicIndex >= sp_sptLimb.limb.limbPic.length || sp_sptLimb.limb.limbPic[sp_lp1.limbPicIndex] as LimbPic == null || (sp_sptLimb.limb.limbPic[sp_lp1.limbPicIndex] as LimbPic).disabled)
            {
               sp_lp1.limbPicIndex = -1;
            }
            sp_lp1.blurX = sp_lp2.blurX;
            sp_lp1.blurY = sp_lp2.blurY;
            sp_lp1.dpx = sp_lp2.dpx;
            sp_lp1.dpy = sp_lp2.dpy;
            if(param2 == 23)
            {
               sp_lp1.dpx = sp_lp1.dpy = 0;
            }
         }
      }
      
      public function SetLimbPosesToTheSameScale_Rotation_And_Dxy(param1:int, param2:int, param3:int) : void
      {
         // method body index: 87 method index: 87
         ss_f = this.frame[param1];
         ss_lp1 = ss_f.limbPose[param2] as LimbPose;
         ss_lp2 = ss_f.limbPose[param3] as LimbPose;
         ss_sptLimb = this.spriteLimb[param2] as SpriteLimb;
         if(ss_sptLimb == null || ss_sptLimb.limb == null)
         {
            return;
         }
         if(ss_lp1 != null && ss_lp2 != null)
         {
            ss_lp1.xScale = ss_lp2.xScale;
            ss_lp1.yScale = ss_lp2.yScale;
            ss_lp1.rotation = ss_lp2.rotation;
            ss_lp1.blurX = ss_lp2.blurX;
            ss_lp1.blurY = ss_lp2.blurY;
            ss_lp1.dpx = ss_lp2.dpx;
            ss_lp1.dpy = ss_lp2.dpy;
            if(param2 == 23 || param2 == 37 || param2 == 38)
            {
               ss_lp1.dpx = ss_lp1.dpy = 0;
            }
         }
      }
      
      public function SetRelatedSpriteLimbsToTheSameScale() : void
      {
         // method body index: 88 method index: 88
         this.SetSpriteLimbsToTheSameScale(26,22);
         this.SetSpriteLimbsToTheSameScale(8,7);
         this.SetSpriteLimbsToTheSameScale(13,12);
         this.SetSpriteLimbsToTheSameScale(31,0);
         this.SetSpriteLimbsToTheSameScale(33,1);
         this.SetSpriteLimbsToTheSameScale(34,3);
         this.SetSpriteLimbsToTheSameScale(35,6);
         this.SetSpriteLimbsToTheSameScale(36,11);
         this.SetSpriteLimbsToTheSameScale(37,15);
         this.SetSpriteLimbsToTheSameScale(38,18);
         this.SetSpriteLimbsToTheSameScale(39,16);
         this.SetSpriteLimbsToTheSameScale(40,19);
         this.SetSpriteLimbsToTheSameScale(41,20);
         this.SetSpriteLimbsToTheSameScale(42,24);
      }
      
      public function SetSpriteLimbsToTheSameScale(param1:int, param2:int) : void
      {
         // method body index: 89 method index: 89
         sss_sl1 = this.spriteLimb[param1] as SpriteLimb;
         sss_sl2 = this.spriteLimb[param2] as SpriteLimb;
         if(sss_sl1 != null && sss_sl2 != null)
         {
            sss_sl1.xScale = sss_sl2.xScale;
            sss_sl1.yScale = sss_sl2.yScale;
         }
      }
      
      public function ResetFrameIndex() : void
      {
         // method body index: 90 method index: 90
         rf_i = 0;
         while(rf_i < this.frame.length)
         {
            rf_f = this.frame[rf_i] as Frame;
            rf_f.index = rf_i;
            rf_f.rendered = [];
            ++rf_i;
         }
         rf_i = 0;
         while(rf_i < this.frame.length)
         {
            rf_f = this.frame[rf_i] as Frame;
            if(rf_f.ref != null)
            {
               rf_f.refIndex = rf_f.ref.index;
            }
            if(rf_f.ref_2 != null)
            {
               rf_f.refIndex_2 = rf_f.ref_2.index;
            }
            ++rf_i;
         }
         rf_i = 0;
         while(rf_i < this.action.length)
         {
            rf_a = this.action[rf_i] as Action;
            if(rf_a.frame != null)
            {
               rf_a.frameIndex = rf_a.frame.index;
            }
            ++rf_i;
         }
      }
      
      public function CalculatePoses(param1:int, param2:int, param3:int) : void
      {
         // method body index: 91 method index: 91
         var _loc4_:Frame = null;
         var _loc5_:LimbPose = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:LimbPose = null;
         var _loc12_:LP = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:SpriteLimb = null;
         var _loc16_:Limb = null;
         var _loc17_:int = 0;
         var _loc18_:LimbPic = null;
         var _loc19_:LZ = null;
         var _loc20_:SpriteLimb = null;
         var _loc21_:Object = null;
         var _loc22_:int = 0;
         var _loc23_:LimbPic = null;
         if(this.frame.length - 1 < param1)
         {
            if(param1 == 0)
            {
               this.frame.push(null);
            }
         }
         if(this.frame[param1] == null)
         {
            this.frame[param1] = new Frame(Limb.NumType(this.type));
            _loc4_ = this.frame[param1];
            _loc6_ = 0;
            while(_loc6_ < Limb.NumType(this.type))
            {
               _loc5_ = _loc4_.limbPose[_loc6_] as LimbPose;
               _loc5_.limbPicIndex = defaultLimbPic[this.type][_loc6_];
               _loc5_.rotation = 0;
               _loc5_.xScale = 1;
               _loc5_.yScale = 1;
               if(_loc6_ == 20 || _loc6_ == 24 || _loc6_ == 41 || _loc6_ == 42)
               {
                  _loc5_.rotation = 75;
               }
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < (Spt.defaultLimbOrder[this.type] as Array).length)
            {
               _loc4_.upLimbs.push(Spt.defaultLimbOrder[this.type][_loc6_]);
               _loc6_++;
            }
            if(param1 == 0)
            {
               _loc4_.last = true;
            }
         }
         else
         {
            _loc4_ = this.frame[param1] as Frame;
            if(_loc4_.limbPose.length < Limb.NumType(this.type))
            {
               if(param1 == 0)
               {
                  _loc4_.upLimbs = new Array();
                  _loc6_ = 0;
                  while(_loc6_ < (Spt.defaultLimbOrder[this.type] as Array).length)
                  {
                     _loc4_.upLimbs.push(Spt.defaultLimbOrder[this.type][_loc6_]);
                     _loc6_++;
                  }
               }
               else
               {
                  _loc6_ = int(_loc4_.limbPose.length);
                  while(_loc6_ < Limb.NumType(this.type))
                  {
                     _loc4_.upLimbs.push(_loc6_);
                     _loc6_++;
                  }
               }
               _loc6_ = int(_loc4_.limbPose.length);
               while(_loc6_ < Limb.NumType(this.type))
               {
                  _loc4_.limbPose[_loc6_] = new LimbPose();
                  _loc5_ = _loc4_.limbPose[_loc6_] as LimbPose;
                  _loc5_.limbPicIndex = defaultLimbPic[this.type][_loc6_];
                  _loc5_.rotation = 0;
                  _loc5_.xScale = 1;
                  _loc5_.yScale = 1;
                  if(_loc6_ == 20 || _loc6_ == 24 || _loc6_ == 41 || _loc6_ == 42)
                  {
                     _loc5_.rotation = 75;
                  }
                  _loc6_++;
               }
            }
         }
         var _loc9_:Object = Spt.limbLinkage[this.type][0];
         if(this.type == Spt.HUMAN)
         {
            this.SetRelatedLimbPosesToTheSameScale_Rotation_And_LimbPicIndex_And_Order(param1);
         }
         param2 += _loc4_.rootDx;
         this.SetLimbPose(_loc4_,param2,param3,_loc9_.toLimb,_loc9_.toJ);
         _loc6_ = 1;
         while(_loc6_ < (Spt.limbLinkage[this.type] as Array).length)
         {
            _loc9_ = Spt.limbLinkage[this.type][_loc6_];
            _loc20_ = this.spriteLimb[_loc9_.fromLimb] as SpriteLimb;
            if(!(_loc20_ == null || _loc20_.limb == null))
            {
               _loc21_ = (_loc4_.limbPose[_loc9_.fromLimb] as LimbPose).j[_loc9_.fromJ];
               if(_loc21_ != null)
               {
                  this.SetLimbPose(_loc4_,_loc21_.x,_loc21_.y,_loc9_.toLimb,_loc9_.toJ);
               }
            }
            _loc6_++;
         }
         var _loc10_:int = 0;
         if(_loc4_.limbPose != null)
         {
            if(_loc4_.footA)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc4_.upLimbs.length)
               {
                  _loc6_ = int(_loc4_.upLimbs[_loc7_]);
                  if(_loc4_.limbPose[_loc6_] != null)
                  {
                     _loc5_ = _loc4_.limbPose[_loc6_] as LimbPose;
                  }
                  _loc8_ = 0;
                  while(_loc8_ < _loc5_.j.length)
                  {
                     if(_loc5_.j[_loc8_].y > _loc10_)
                     {
                        _loc10_ = int(_loc5_.j[_loc8_].y);
                     }
                     _loc8_++;
                  }
                  _loc7_++;
               }
            }
            else if(this.type == Spt.EFFECT || this.type == Spt.ITEM)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc4_.limbPose[0].j.length)
               {
                  _loc5_ = _loc4_.limbPose[0] as LimbPose;
                  _loc22_ = _loc5_.limbPicIndex;
                  if(_loc22_ > -1)
                  {
                     _loc20_ = this.spriteLimb[0] as SpriteLimb;
                     _loc23_ = _loc20_.limb.limbPic[_loc22_] as LimbPic;
                     if(_loc23_.j != null)
                     {
                        if(_loc6_ < _loc23_.j.length)
                        {
                           if(_loc4_.limbPose[0].j[_loc6_].y > _loc10_)
                           {
                              _loc10_ = int(_loc4_.limbPose[0].j[_loc6_].y);
                           }
                        }
                     }
                  }
                  _loc6_++;
               }
            }
            else
            {
               if(_loc4_.limbPose[1].j.length > 1 && _loc4_.limbPose[1].j[1].y > _loc10_)
               {
                  _loc10_ = int(_loc4_.limbPose[1].j[1].y);
               }
               if(_loc4_.limbPose[1].j.length > 0 && _loc4_.limbPose[1].j[0].y > _loc10_)
               {
                  _loc10_ = int(_loc4_.limbPose[1].j[0].y);
               }
               if(_loc4_.limbPose[3].j.length > 3 && _loc4_.limbPose[3].j[3].y > _loc10_)
               {
                  _loc10_ = int(_loc4_.limbPose[3].j[3].y);
               }
               if(_loc4_.limbPose[16].j.length > 1 && _loc4_.limbPose[16].j[1].y > _loc10_)
               {
                  _loc10_ = int(_loc4_.limbPose[16].j[1].y);
               }
               if(_loc4_.limbPose[19].j.length > 1 && _loc4_.limbPose[19].j[1].y > _loc10_)
               {
                  _loc10_ = int(_loc4_.limbPose[19].j[1].y);
               }
               if(this.type == Spt.HORSE)
               {
                  if(_loc4_.limbPose[7].j.length > 1 && _loc4_.limbPose[7].j[1].y > _loc10_)
                  {
                     _loc10_ = int(_loc4_.limbPose[7].j[1].y);
                  }
                  if(_loc4_.limbPose[12].j.length > 1 && _loc4_.limbPose[12].j[1].y > _loc10_)
                  {
                     _loc10_ = int(_loc4_.limbPose[12].j[1].y);
                  }
               }
            }
            footLimb = limbLinkage[this.type][0].toLimb;
            footJ = limbLinkage[this.type][0].toJ;
            if(_loc4_.limbPose.length > footLimb && _loc4_.limbPose[footLimb] != null)
            {
               footLimbPose = _loc4_.limbPose[footLimb] as LimbPose;
               if(footLimbPose.j.length > footJ)
               {
                  _loc4_.footY = _loc10_ - footLimbPose.j[footJ].y - _loc4_.footDy;
               }
               else
               {
                  _loc4_.footY;
               }
            }
         }
         else
         {
            _loc4_.footY = 0;
         }
         _loc4_.ResetBoxes(this);
         r_frame = _loc4_;
         if(this.type == Spt.HUMAN || this.type == Spt.HORSE)
         {
            if(r_frame.limbPose.length > 1)
            {
               _loc11_ = r_frame.limbPose[1] as LimbPose;
               _loc12_ = r_frame.lp1;
               if(_loc12_ == null || _loc12_.rotation != _loc11_.rotation || _loc12_.xScale != _loc11_.xScale || _loc12_.yScale != _loc11_.yScale || _loc12_.dpx != _loc11_.dpx || _loc12_.dpy != _loc11_.dpy)
               {
                  if(_loc12_ == null)
                  {
                     _loc12_ = new LP();
                  }
                  _loc12_.rotation = _loc11_.rotation;
                  _loc12_.xScale = _loc11_.xScale;
                  _loc12_.yScale = _loc11_.yScale;
                  _loc12_.dpx = _loc11_.dpx;
                  _loc12_.dpy = _loc11_.dpy;
                  r_frame.lp1 = _loc12_;
               }
            }
            else if(r_frame.lp1 != null)
            {
               r_frame.lp1 = null;
            }
            if(r_frame.limbPose.length > 3)
            {
               _loc11_ = r_frame.limbPose[3] as LimbPose;
               _loc12_ = r_frame.lp3;
               if(_loc12_ == null || _loc12_.rotation != _loc11_.rotation || _loc12_.xScale != _loc11_.xScale || _loc12_.yScale != _loc11_.yScale || _loc12_.dpx != _loc11_.dpx || _loc12_.dpy != _loc11_.dpy)
               {
                  if(_loc12_ == null)
                  {
                     _loc12_ = new LP();
                  }
                  _loc12_.rotation = _loc11_.rotation;
                  _loc12_.xScale = _loc11_.xScale;
                  _loc12_.yScale = _loc11_.yScale;
                  _loc12_.dpx = _loc11_.dpx;
                  _loc12_.dpy = _loc11_.dpy;
                  r_frame.lp3 = _loc12_;
               }
            }
            else if(r_frame.lp3 != null)
            {
               r_frame.lp3 = null;
            }
         }
         else if(r_frame.limbPose.length > 0)
         {
            _loc11_ = r_frame.limbPose[0] as LimbPose;
            _loc12_ = r_frame.lp1;
            if(_loc12_ == null || _loc12_.rotation != _loc11_.rotation || _loc12_.xScale != _loc11_.xScale || _loc12_.yScale != _loc11_.yScale || _loc12_.dpx != _loc11_.dpx || _loc12_.dpy != _loc11_.dpy)
            {
               if(_loc12_ == null)
               {
                  _loc12_ = new LP();
               }
               _loc12_.rotation = _loc11_.rotation;
               _loc12_.xScale = _loc11_.xScale;
               _loc12_.yScale = _loc11_.yScale;
               _loc12_.dpx = _loc11_.dpx;
               _loc12_.dpy = _loc11_.dpy;
               r_frame.lp1 = _loc12_;
            }
         }
         else if(r_frame.lp1 != null)
         {
            r_frame.lp1 = null;
         }
         if(!r_frame.ULseparate)
         {
            if(r_frame.ref != null)
            {
               r_frame.lz = null;
               r_frame.uz = null;
            }
            else
            {
               r_frame.lz = null;
               r_frame.uz = new Array();
               _loc13_ = 0;
               while(_loc13_ < r_frame.upLimbs.length)
               {
                  _loc14_ = int(r_frame.upLimbs[_loc13_]);
                  _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
                  if(_loc15_ != null && _loc15_.limb != null)
                  {
                     _loc16_ = _loc15_.limb;
                     _loc17_ = (r_frame.limbPose[_loc14_] as LimbPose).limbPicIndex;
                     if(!(_loc17_ >= _loc16_.limbPic.length || _loc17_ < 0))
                     {
                        _loc18_ = _loc16_.limbPic[_loc17_] as LimbPic;
                        if(_loc18_ != null)
                        {
                           _loc19_ = new LZ();
                           _loc19_.i = _loc14_;
                           _loc19_.p = _loc17_;
                           _loc19_.x = (r_frame.limbPose[_loc14_] as LimbPose).blurX;
                           _loc19_.y = (r_frame.limbPose[_loc14_] as LimbPose).blurY;
                           _loc19_.m = (r_frame.lmat[_loc14_] as Matrix).clone();
                           r_frame.uz.push(_loc19_);
                        }
                     }
                  }
                  _loc13_++;
               }
            }
         }
         if(r_frame.ULseparate)
         {
            if(r_frame.ref != null)
            {
               r_frame.uz = null;
            }
            else
            {
               r_frame.uz = new Array();
               _loc13_ = 0;
               while(_loc13_ < r_frame.upLimbs.length)
               {
                  _loc14_ = int(r_frame.upLimbs[_loc13_]);
                  _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
                  if(_loc15_ != null && _loc15_.limb != null)
                  {
                     _loc16_ = _loc15_.limb;
                     _loc17_ = (r_frame.limbPose[_loc14_] as LimbPose).limbPicIndex;
                     if(!(_loc17_ >= _loc16_.limbPic.length || _loc17_ < 0))
                     {
                        _loc18_ = _loc16_.limbPic[_loc17_] as LimbPic;
                        if(_loc18_ != null)
                        {
                           _loc19_ = new LZ();
                           _loc19_.i = _loc14_;
                           _loc19_.p = _loc17_;
                           _loc19_.x = (r_frame.limbPose[_loc14_] as LimbPose).blurX;
                           _loc19_.y = (r_frame.limbPose[_loc14_] as LimbPose).blurY;
                           _loc19_.m = (r_frame.lmat[_loc14_] as Matrix).clone();
                           r_frame.uz.push(_loc19_);
                        }
                     }
                  }
                  _loc13_++;
               }
            }
            if(r_frame.ref_2 != null)
            {
               r_frame.lz = null;
            }
            else
            {
               r_frame.lz = new Array();
               _loc13_ = 0;
               while(_loc13_ < r_frame.lowLimbs.length)
               {
                  _loc14_ = int(r_frame.lowLimbs[_loc13_]);
                  _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
                  if(_loc15_ != null && _loc15_.limb != null)
                  {
                     _loc16_ = _loc15_.limb;
                     _loc17_ = (r_frame.limbPose[_loc14_] as LimbPose).limbPicIndex;
                     if(!(_loc17_ >= _loc16_.limbPic.length || _loc17_ < 0))
                     {
                        _loc18_ = _loc16_.limbPic[_loc17_] as LimbPic;
                        if(_loc18_ != null)
                        {
                           _loc19_ = new LZ();
                           _loc19_.i = _loc14_;
                           _loc19_.p = _loc17_;
                           _loc19_.x = (r_frame.limbPose[_loc14_] as LimbPose).blurX;
                           _loc19_.y = (r_frame.limbPose[_loc14_] as LimbPose).blurY;
                           _loc19_.m = (r_frame.lmat[_loc14_] as Matrix).clone();
                           r_frame.lz.push(_loc19_);
                        }
                     }
                  }
                  _loc13_++;
               }
            }
         }
      }
      
      public function SetLimbPose(param1:Frame, param2:int, param3:int, param4:int, param5:int) : void
      {
         // method body index: 92 method index: 92
         var _loc6_:int = 0;
         var _loc7_:Point = null;
         var _loc11_:LimbPose = null;
         var _loc8_:SpriteLimb = this.spriteLimb[param4] as SpriteLimb;
         if(_loc8_ == null || _loc8_.limb == null)
         {
            param1.lmat[param4] = 0;
            return;
         }
         var _loc9_:int = (param1.limbPose[param4] as LimbPose).limbPicIndex;
         if(_loc9_ >= _loc8_.limb.limbPic.length || _loc9_ < 0)
         {
            param1.lmat[param4] = 0;
            return;
         }
         var _loc10_:LimbPic = _loc8_.limb.limbPic[_loc9_] as LimbPic;
         if(_loc10_ == null)
         {
            param1.lmat[param4] = 0;
            return;
         }
         if(param4 > param1.limbPose.length - 1 || param1.limbPose[param4] == null)
         {
            param1.limbPose[param4] = new LimbPose();
         }
         _loc11_ = param1.limbPose[param4] as LimbPose;
         if(param1.lmat == null)
         {
            param1.lmat = new Array();
         }
         param1.lmat[param4] = new Matrix();
         var _loc12_:Matrix = new Matrix();
         (param1.lmat[param4] as Matrix).scale(1 / _loc10_.r,1 / _loc10_.r);
         (param1.lmat[param4] as Matrix).translate(-_loc10_.j[param5].x + _loc10_.cx,-_loc10_.j[param5].y + _loc10_.cy);
         _loc12_.translate(-_loc10_.j[param5].x + _loc10_.cx,-_loc10_.j[param5].y + _loc10_.cy);
         (param1.lmat[param4] as Matrix).scale(_loc11_.xScale * _loc8_.xScale,_loc11_.yScale * _loc8_.yScale);
         _loc12_.scale(_loc11_.xScale * _loc8_.xScale,_loc11_.yScale * _loc8_.yScale);
         (param1.lmat[param4] as Matrix).rotate(_loc11_.rotation * C.pi_180);
         _loc12_.rotate(_loc11_.rotation * C.pi_180);
         (param1.lmat[param4] as Matrix).translate(param2 + _loc11_.dpx,param3 + _loc11_.dpy);
         _loc12_.translate(param2 + _loc11_.dpx,param3 + _loc11_.dpy);
         if((!param1.ULseparate || Limb.LimbIsUpperBody(param4)) && param1.cx1 != -1)
         {
            (param1.lmat[param4] as Matrix).translate(-param1.cx1,-param1.cy1);
            (param1.lmat[param4] as Matrix).scale(param1.r,param1.r);
         }
         else if(param1.ULseparate && !Limb.LimbIsUpperBody(param4) && param1.cx1_2 != -1)
         {
            (param1.lmat[param4] as Matrix).translate(-param1.cx1_2,-param1.cy1_2);
            (param1.lmat[param4] as Matrix).scale(param1.r,param1.r);
         }
         _loc6_ = 0;
         while(_loc6_ < _loc10_.j.length)
         {
            _loc7_ = _loc12_.transformPoint(new Point(_loc10_.j[_loc6_].x - _loc10_.cx,_loc10_.j[_loc6_].y - _loc10_.cy));
            _loc11_.j[_loc6_] = {
               "x":_loc7_.x,
               "y":_loc7_.y
            };
            _loc6_++;
         }
      }
      
      public function RenderFrameOnBitmap(param1:String, param2:BitmapData, param3:int, param4:Boolean, param5:int, param6:int, param7:Boolean = true, param8:int = -1) : Boolean
      {
         // method body index: 93 method index: 93
         var _loc9_:LimbPose = null;
         var _loc10_:LP = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:SpriteLimb = null;
         var _loc16_:Limb = null;
         var _loc17_:int = 0;
         var _loc18_:LimbPic = null;
         var _loc19_:LZ = null;
         var _loc20_:uint = 0;
         var _loc21_:BitmapData = null;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         param2.fillRect(new Rectangle(0,0,C.rfW,C.rfH),0);
         if(param3 == -1)
         {
            return true;
         }
         r_frame = this.frame[param3] as Frame;
         if(this.type == Spt.HUMAN || this.type == Spt.HORSE)
         {
            if(r_frame.limbPose.length > 1)
            {
               _loc9_ = r_frame.limbPose[1] as LimbPose;
               _loc10_ = r_frame.lp1;
               if(_loc10_ == null || _loc10_.rotation != _loc9_.rotation || _loc10_.xScale != _loc9_.xScale || _loc10_.yScale != _loc9_.yScale || _loc10_.dpx != _loc9_.dpx || _loc10_.dpy != _loc9_.dpy)
               {
                  if(_loc10_ == null)
                  {
                     _loc10_ = new LP();
                  }
                  _loc10_.rotation = _loc9_.rotation;
                  _loc10_.xScale = _loc9_.xScale;
                  _loc10_.yScale = _loc9_.yScale;
                  _loc10_.dpx = _loc9_.dpx;
                  _loc10_.dpy = _loc9_.dpy;
                  r_frame.lp1 = _loc10_;
               }
            }
            else if(r_frame.lp1 != null)
            {
               r_frame.lp1 = null;
            }
            if(r_frame.limbPose.length > 3)
            {
               _loc9_ = r_frame.limbPose[3] as LimbPose;
               _loc10_ = r_frame.lp3;
               if(_loc10_ == null || _loc10_.rotation != _loc9_.rotation || _loc10_.xScale != _loc9_.xScale || _loc10_.yScale != _loc9_.yScale || _loc10_.dpx != _loc9_.dpx || _loc10_.dpy != _loc9_.dpy)
               {
                  if(_loc10_ == null)
                  {
                     _loc10_ = new LP();
                  }
                  _loc10_.rotation = _loc9_.rotation;
                  _loc10_.xScale = _loc9_.xScale;
                  _loc10_.yScale = _loc9_.yScale;
                  _loc10_.dpx = _loc9_.dpx;
                  _loc10_.dpy = _loc9_.dpy;
                  r_frame.lp3 = _loc10_;
               }
            }
            else if(r_frame.lp3 != null)
            {
               r_frame.lp3 = null;
            }
         }
         else if(r_frame.limbPose.length > 0)
         {
            _loc9_ = r_frame.limbPose[0] as LimbPose;
            _loc10_ = r_frame.lp1;
            if(_loc10_ == null || _loc10_.rotation != _loc9_.rotation || _loc10_.xScale != _loc9_.xScale || _loc10_.yScale != _loc9_.yScale || _loc10_.dpx != _loc9_.dpx || _loc10_.dpy != _loc9_.dpy)
            {
               if(_loc10_ == null)
               {
                  _loc10_ = new LP();
               }
               _loc10_.rotation = _loc9_.rotation;
               _loc10_.xScale = _loc9_.xScale;
               _loc10_.yScale = _loc9_.yScale;
               _loc10_.dpx = _loc9_.dpx;
               _loc10_.dpy = _loc9_.dpy;
               r_frame.lp1 = _loc10_;
            }
         }
         else if(r_frame.lp1 != null)
         {
            r_frame.lp1 = null;
         }
         if(!r_frame.ULseparate)
         {
            if(r_frame.ref != null)
            {
               r_frame.lz = null;
               r_frame.uz = null;
            }
            else
            {
               r_frame.lz = null;
               r_frame.uz = new Array();
               _loc12_ = 0;
               while(_loc12_ < r_frame.upLimbs.length)
               {
                  _loc14_ = int(r_frame.upLimbs[_loc12_]);
                  _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
                  if(_loc15_ != null && _loc15_.limb != null)
                  {
                     _loc16_ = _loc15_.limb;
                     _loc17_ = (r_frame.limbPose[_loc14_] as LimbPose).limbPicIndex;
                     if(!(_loc17_ >= _loc16_.limbPic.length || _loc17_ < 0))
                     {
                        _loc18_ = _loc16_.limbPic[_loc17_] as LimbPic;
                        if(_loc18_ != null)
                        {
                           _loc19_ = new LZ();
                           _loc19_.i = _loc14_;
                           _loc19_.p = _loc17_;
                           _loc19_.x = (r_frame.limbPose[_loc14_] as LimbPose).blurX;
                           _loc19_.y = (r_frame.limbPose[_loc14_] as LimbPose).blurY;
                           _loc19_.m = (r_frame.lmat[_loc14_] as Matrix).clone();
                           r_frame.uz.push(_loc19_);
                        }
                     }
                  }
                  _loc12_++;
               }
            }
         }
         if(r_frame.ULseparate)
         {
            if(r_frame.ref != null)
            {
               r_frame.uz = null;
            }
            else
            {
               r_frame.uz = new Array();
               _loc12_ = 0;
               while(_loc12_ < r_frame.upLimbs.length)
               {
                  _loc14_ = int(r_frame.upLimbs[_loc12_]);
                  _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
                  if(_loc15_ != null && _loc15_.limb != null)
                  {
                     _loc16_ = _loc15_.limb;
                     _loc17_ = (r_frame.limbPose[_loc14_] as LimbPose).limbPicIndex;
                     if(!(_loc17_ >= _loc16_.limbPic.length || _loc17_ < 0))
                     {
                        _loc18_ = _loc16_.limbPic[_loc17_] as LimbPic;
                        if(_loc18_ != null)
                        {
                           _loc19_ = new LZ();
                           _loc19_.i = _loc14_;
                           _loc19_.p = _loc17_;
                           _loc19_.x = (r_frame.limbPose[_loc14_] as LimbPose).blurX;
                           _loc19_.y = (r_frame.limbPose[_loc14_] as LimbPose).blurY;
                           _loc19_.m = (r_frame.lmat[_loc14_] as Matrix).clone();
                           r_frame.uz.push(_loc19_);
                        }
                     }
                  }
                  _loc12_++;
               }
            }
            if(r_frame.ref_2 != null)
            {
               r_frame.lz = null;
            }
            else
            {
               r_frame.lz = new Array();
               _loc12_ = 0;
               while(_loc12_ < r_frame.lowLimbs.length)
               {
                  _loc14_ = int(r_frame.lowLimbs[_loc12_]);
                  _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
                  if(_loc15_ != null && _loc15_.limb != null)
                  {
                     _loc16_ = _loc15_.limb;
                     _loc17_ = (r_frame.limbPose[_loc14_] as LimbPose).limbPicIndex;
                     if(!(_loc17_ >= _loc16_.limbPic.length || _loc17_ < 0))
                     {
                        _loc18_ = _loc16_.limbPic[_loc17_] as LimbPic;
                        if(_loc18_ != null)
                        {
                           _loc19_ = new LZ();
                           _loc19_.i = _loc14_;
                           _loc19_.p = _loc17_;
                           _loc19_.x = (r_frame.limbPose[_loc14_] as LimbPose).blurX;
                           _loc19_.y = (r_frame.limbPose[_loc14_] as LimbPose).blurY;
                           _loc19_.m = (r_frame.lmat[_loc14_] as Matrix).clone();
                           r_frame.lz.push(_loc19_);
                        }
                     }
                  }
                  _loc12_++;
               }
            }
         }
         r_loading = false;
         if(param7)
         {
            r_limbs = r_frame.uz;
         }
         else
         {
            r_limbs = r_frame.lz;
         }
         if(this.all_limb_loaded[param1] != true)
         {
            _loc14_ = 0;
            while(_loc14_ < this.spriteLimb.length)
            {
               _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
               if(_loc15_ != null && _loc15_.limb != null)
               {
                  if(_loc15_.limbs[param1] == undefined)
                  {
                     _loc16_ = _loc15_.limb;
                  }
                  else
                  {
                     _loc16_ = _loc15_.limbs[param1];
                  }
                  r_j = 0;
                  while(r_j < _loc16_.limbPic.length)
                  {
                     _loc18_ = _loc16_.limbPic[r_j] as LimbPic;
                     if(!(_loc18_ == null || _loc18_.disabled || !_loc18_.embeded && _loc18_.bmRefIndex == -1))
                     {
                        if(Global.bitmapData[_loc18_.filename] == null || !(Global.bitmapData[_loc18_.filename] is BitmapData))
                        {
                           r_loading = true;
                        }
                        else
                        {
                           _loc18_.bitmap = Global.bitmapData[_loc18_.filename];
                        }
                     }
                     ++r_j;
                  }
               }
               _loc14_++;
            }
            if(r_loading)
            {
               return true;
            }
            this.all_limb_loaded[param1] = true;
         }
         if(r_frame.onGround && param4)
         {
            r_groundY = param2.height / 2 + r_frame.footY;
            r_shape = new Shape();
            r_shape.graphics.lineStyle(5,5592405);
            r_shape.graphics.moveTo(0,r_groundY);
            r_shape.graphics.lineTo(param2.width,r_groundY);
            param2.draw(r_shape);
         }
         ct = null;
         if(r_frame.effect > 0)
         {
            if(r_frame.effect == 1)
            {
               ct = new ColorTransform(0.75,0.8,1,1,0,0.33,0.1,0);
            }
            else if(r_frame.effect == 2)
            {
               ct = new ColorTransform(0.5,0.6,1,1,0,0.66,0.2,0);
            }
            else if(r_frame.effect == 3)
            {
               ct = new ColorTransform(0.2,0.4,1,1,0,0.1,0.3,0);
            }
            else if(r_frame.effect == 10 || r_frame.effect == 11)
            {
               ct = new ColorTransform(1,0.4,0.07,1,0.3,0.1,0,0);
            }
            else if(r_frame.effect == 20 || r_frame.effect == 21)
            {
               ct = new ColorTransform(0.7,0.1,0.7,1,0.2,0,0.2,0);
            }
         }
         if(r_limbs != null)
         {
            r_j = 0;
            while(r_j < r_limbs.length)
            {
               r_z = r_limbs[r_j] as LZ;
               _loc14_ = r_z.i;
               _loc15_ = this.spriteLimb[_loc14_] as SpriteLimb;
               if(_loc15_ != null && _loc15_.limb != null && r_frame != null)
               {
                  if(_loc15_.limbs[param1] == undefined)
                  {
                     _loc16_ = _loc15_.limb;
                  }
                  else
                  {
                     _loc16_ = _loc15_.limbs[param1];
                  }
                  _loc17_ = r_z.p;
                  _loc18_ = _loc16_.limbPic[_loc17_] as LimbPic;
                  if(_loc18_ != null)
                  {
                     if(_loc18_.bitmap == null)
                     {
                        if(Global.bitmapData[_loc18_.filename] == null)
                        {
                           if(G.pic_r > 1.1 && this != globalSpt && this != itemSpt)
                           {
                              Global.bmp_need_halved[_loc18_.filename] = true;
                           }
                           Global.LoadBitmapData(_loc18_.filename);
                        }
                        else if(Global.bitmapData[_loc18_.filename] is BitmapData)
                        {
                           _loc18_.bitmap = Global.bitmapData[_loc18_.filename];
                        }
                     }
                     if(_loc18_.bitmap != null && _loc18_.bitmap is BitmapData)
                     {
                        r_bmd = _loc18_.bitmap;
                        if(param4 && param6 == _loc14_ && param5 < 6)
                        {
                           mat = r_z.m.clone();
                           if(r_frame.cx1 != -1 && param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1,r_frame.cy1);
                           }
                           else if(r_frame.ULseparate && r_frame.cx1_2 != -1 && !param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1_2,r_frame.cy1_2);
                           }
                           _loc20_ = 16711680;
                           if(param5 % 6 < 2)
                           {
                              _loc20_ = 255;
                           }
                           else if(param5 % 6 < 4)
                           {
                              _loc20_ = 52224;
                           }
                           bmd2 = new BitmapData(r_bmd.width,r_bmd.height,true,0);
                           bmd2.applyFilter(r_bmd,new Rectangle(0,0,r_bmd.width,r_bmd.height),new Point(0,0),new GlowFilter(_loc20_,1,5,5,50,1));
                           if(r_z.x == 0 && r_z.y == 0)
                           {
                              if(r_frame.effect > 0)
                              {
                                 if(_loc14_ == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(bmd2,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(bmd2,mat,_loc14_ != 22 && _loc14_ != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(bmd2,mat,null,null,null,this.smoothing);
                              }
                           }
                           else if(r_z.x == -10)
                           {
                              param2.draw(bmd2,mat,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              _loc21_ = new BitmapData(bmd2.width,bmd2.height,true,0);
                              _loc21_.applyFilter(bmd2,new Rectangle(0,0,bmd2.width,bmd2.height),new Point(0,0),new BlurFilter(r_z.x,r_z.y,1));
                              if(r_frame.effect > 0)
                              {
                                 if(_loc14_ == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(_loc21_,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(_loc21_,mat,_loc14_ != 22 && _loc14_ != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(_loc21_,mat,null,null,null,this.smoothing);
                              }
                           }
                        }
                        else
                        {
                           mat = r_z.m.clone();
                           if(r_frame.cx1 != -1 && param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1,r_frame.cy1);
                           }
                           else if(r_frame.ULseparate && r_frame.cx1_2 != -1 && !param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1_2,r_frame.cy1_2);
                           }
                           if(r_z.x == 0 && r_z.y == 0)
                           {
                              if(r_frame.effect > 0)
                              {
                                 if(_loc14_ == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(r_bmd,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(r_bmd,mat,_loc14_ != 22 && _loc14_ != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(r_bmd,mat,null,null,null,this.smoothing);
                              }
                           }
                           else if(r_z.x == -10)
                           {
                              param2.draw(r_bmd,mat,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              bmd2 = new BitmapData(r_bmd.width,r_bmd.height,true,0);
                              bmd2.applyFilter(r_bmd,new Rectangle(0,0,r_bmd.width,r_bmd.height),new Point(0,0),new BlurFilter(r_z.x,r_z.y,1));
                              if(r_frame.effect > 0)
                              {
                                 if(_loc14_ == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(bmd2,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(bmd2,mat,_loc14_ != 22 && _loc14_ != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(bmd2,mat,null,null,null,this.smoothing);
                              }
                              bmd2 = null;
                           }
                        }
                     }
                  }
               }
               ++r_j;
            }
         }
         if(param4 && param6 >= 0 && param6 < this.spriteLimb.length)
         {
            _loc15_ = this.spriteLimb[param6] as SpriteLimb;
            r_limbPose = r_frame.limbPose[param6] as LimbPose;
            if(param8 >= 0 && param8 < r_limbPose.j.length)
            {
               _loc20_ = 16711680;
               if(param5 % 6 < 2)
               {
                  _loc20_ = 255;
               }
               else if(param5 % 6 < 4)
               {
                  _loc20_ = 52224;
               }
               _loc22_ = int(r_limbPose.j[param8].x);
               _loc23_ = int(r_limbPose.j[param8].y);
               r_shape = new Shape();
               r_shape.graphics.lineStyle(2,_loc20_);
               r_shape.graphics.moveTo(_loc22_ - 17,_loc23_);
               r_shape.graphics.lineTo(_loc22_ + 17,_loc23_);
               r_shape.graphics.moveTo(_loc22_,_loc23_ - 17);
               r_shape.graphics.lineTo(_loc22_,_loc23_ + 17);
               param2.draw(r_shape);
            }
         }
         if(param4)
         {
            Global.DrawText(param2,40,40,400,400,"" + r_frame.footY,"l","t",16756224,35,6,10829312,7);
         }
         return r_loading;
      }
      
      public function RenderFrameOnBitmap_old(param1:String, param2:BitmapData, param3:int, param4:Boolean, param5:int, param6:int, param7:Boolean = true, param8:int = -1) : Boolean
      {
         // method body index: 94 method index: 94
         var _loc9_:uint = 0;
         var _loc10_:BitmapData = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         param2.fillRect(new Rectangle(0,0,C.rfW,C.rfH),0);
         if(param3 == -1)
         {
            return true;
         }
         r_frame = this.frame[param3] as Frame;
         r_loading = false;
         if(param7)
         {
            r_limbs = r_frame.upLimbs;
         }
         else
         {
            r_limbs = r_frame.lowLimbs;
         }
         if(this.all_limb_loaded[param1] != true)
         {
            r_j = 0;
            while(r_j < r_limbs.length)
            {
               r_i = r_limbs[r_j];
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_limbPicIndex = (r_frame.limbPose[r_i] as LimbPose).limbPicIndex;
                  if(!(r_limbPicIndex >= r_limb.limbPic.length || r_limbPicIndex < 0))
                  {
                     r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
                     if(r_limbPic != null)
                     {
                        if(Global.bitmapData[r_limbPic.filename] == null || !(Global.bitmapData[r_limbPic.filename] is BitmapData))
                        {
                           r_loading = true;
                        }
                        else
                        {
                           r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                        }
                     }
                  }
               }
               ++r_j;
            }
            if(r_loading)
            {
               return true;
            }
            this.all_limb_loaded[param1] = true;
         }
         if(r_frame.onGround && param4)
         {
            r_groundY = param2.height / 2 + r_frame.footY;
            r_shape = new Shape();
            r_shape.graphics.lineStyle(5,5592405);
            r_shape.graphics.moveTo(0,r_groundY);
            r_shape.graphics.lineTo(param2.width,r_groundY);
            param2.draw(r_shape);
         }
         ct = null;
         if(r_frame.effect > 0)
         {
            if(r_frame.effect == 1)
            {
               ct = new ColorTransform(0.75,0.8,1,1,0,0.33,0.1,0);
            }
            else if(r_frame.effect == 2)
            {
               ct = new ColorTransform(0.5,0.6,1,1,0,0.66,0.2,0);
            }
            else if(r_frame.effect == 3)
            {
               ct = new ColorTransform(0.2,0.4,1,1,0,0.1,0.3,0);
            }
            else if(r_frame.effect == 10 || r_frame.effect == 11)
            {
               ct = new ColorTransform(1,0.4,0.07,1,0.3,0.1,0,0);
            }
            else if(r_frame.effect == 20 || r_frame.effect == 21)
            {
               ct = new ColorTransform(0.7,0.1,0.7,1,0.2,0,0.2,0);
            }
         }
         r_j = 0;
         while(r_j < r_limbs.length)
         {
            r_i = r_limbs[r_j];
            r_sl = this.spriteLimb[r_i] as SpriteLimb;
            if(r_sl != null && r_sl.limb != null && r_frame != null)
            {
               if(r_sl.limbs[param1] == undefined)
               {
                  r_limb = r_sl.limb;
               }
               else
               {
                  r_limb = r_sl.limbs[param1];
               }
               r_limbPicIndex = (r_frame.limbPose[r_i] as LimbPose).limbPicIndex;
               if(!(r_limbPicIndex >= r_limb.limbPic.length || r_limbPicIndex < 0))
               {
                  r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
                  if(r_limbPic != null)
                  {
                     if(r_limbPic.bitmap == null)
                     {
                        if(Global.bitmapData[r_limbPic.filename] == null)
                        {
                           Global.LoadBitmapData(r_limbPic.filename);
                        }
                        else if(Global.bitmapData[r_limbPic.filename] is BitmapData)
                        {
                           r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                        }
                     }
                     if(r_limbPic.bitmap != null && r_limbPic.bitmap is BitmapData)
                     {
                        r_bmd = r_limbPic.bitmap;
                        r_limbPose = r_frame.limbPose[r_i] as LimbPose;
                        if(param4 && param6 == r_i && param5 < 6)
                        {
                           mat = (r_frame.lmat[r_i] as Matrix).clone();
                           if(r_frame.cx1 != -1 && param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1,r_frame.cy1);
                           }
                           else if(r_frame.ULseparate && r_frame.cx1_2 != -1 && !param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1_2,r_frame.cy1_2);
                           }
                           _loc9_ = 16711680;
                           if(param5 % 6 < 2)
                           {
                              _loc9_ = 255;
                           }
                           else if(param5 % 6 < 4)
                           {
                              _loc9_ = 52224;
                           }
                           bmd2 = new BitmapData(r_bmd.width,r_bmd.height,true,0);
                           bmd2.applyFilter(r_bmd,new Rectangle(0,0,r_bmd.width,r_bmd.height),new Point(0,0),new GlowFilter(_loc9_,1,5,5,50,1));
                           if(r_limbPose.blurX == 0 && r_limbPose.blurY == 0)
                           {
                              if(r_frame.effect > 0)
                              {
                                 if(r_i == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(bmd2,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(bmd2,mat,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(bmd2,mat,null,null,null,this.smoothing);
                              }
                           }
                           else if(r_limbPose.blurX == -10)
                           {
                              param2.draw(bmd2,mat,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              _loc10_ = new BitmapData(bmd2.width,bmd2.height,true,0);
                              _loc10_.applyFilter(bmd2,new Rectangle(0,0,bmd2.width,bmd2.height),new Point(0,0),new BlurFilter(r_limbPose.blurX,r_limbPose.blurY,1));
                              if(r_frame.effect > 0)
                              {
                                 if(r_i == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(_loc10_,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(_loc10_,mat,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(_loc10_,mat,null,null,null,this.smoothing);
                              }
                           }
                        }
                        else
                        {
                           mat = (r_frame.lmat[r_i] as Matrix).clone();
                           if(r_frame.cx1 != -1 && param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1,r_frame.cy1);
                           }
                           else if(r_frame.ULseparate && r_frame.cx1_2 != -1 && !param7)
                           {
                              mat.scale(1 / r_frame.r,1 / r_frame.r);
                              mat.translate(r_frame.cx1_2,r_frame.cy1_2);
                           }
                           if(r_limbPose.blurX == 0 && r_limbPose.blurY == 0)
                           {
                              if(r_frame.effect > 0)
                              {
                                 if(r_i == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(r_bmd,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(r_bmd,mat,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(r_bmd,mat,null,null,null,this.smoothing);
                              }
                           }
                           else if(r_limbPose.blurX == -10)
                           {
                              param2.draw(r_bmd,mat,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              bmd2 = new BitmapData(r_bmd.width,r_bmd.height,true,0);
                              bmd2.applyFilter(r_bmd,new Rectangle(0,0,r_bmd.width,r_bmd.height),new Point(0,0),new BlurFilter(r_limbPose.blurX,r_limbPose.blurY,1));
                              if(r_frame.effect > 0)
                              {
                                 if(r_i == 26 && r_frame.effect >= 10)
                                 {
                                    param2.draw(bmd2,mat,null,"screen",null,this.smoothing);
                                 }
                                 else
                                 {
                                    param2.draw(bmd2,mat,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                                 }
                              }
                              else
                              {
                                 param2.draw(bmd2,mat,null,null,null,this.smoothing);
                              }
                              bmd2 = null;
                           }
                        }
                     }
                  }
               }
            }
            ++r_j;
         }
         if(param4 && param6 >= 0 && param6 < this.spriteLimb.length)
         {
            r_sl = this.spriteLimb[param6] as SpriteLimb;
            r_limbPose = r_frame.limbPose[param6] as LimbPose;
            if(param8 >= 0 && param8 < r_limbPose.j.length)
            {
               _loc9_ = 16711680;
               if(param5 % 6 < 2)
               {
                  _loc9_ = 255;
               }
               else if(param5 % 6 < 4)
               {
                  _loc9_ = 52224;
               }
               _loc11_ = int(r_limbPose.j[param8].x);
               _loc12_ = int(r_limbPose.j[param8].y);
               r_shape = new Shape();
               r_shape.graphics.lineStyle(2,_loc9_);
               r_shape.graphics.moveTo(_loc11_ - 17,_loc12_);
               r_shape.graphics.lineTo(_loc11_ + 17,_loc12_);
               r_shape.graphics.moveTo(_loc11_,_loc12_ - 17);
               r_shape.graphics.lineTo(_loc11_,_loc12_ + 17);
               param2.draw(r_shape);
            }
         }
         if(param4)
         {
            Global.DrawText(param2,40,40,400,400,"" + r_frame.footY,"l","t",16756224,35,6,10829312,7);
         }
         return r_loading;
      }
      
      public function CropAndStoreRenderedFrame(param1:BitmapData, param2:String, param3:int, param4:int, param5:int, param6:Number, param7:Boolean = true) : void
      {
         // method body index: 95 method index: 95
         c_x1 = -1;
         c_y1 = -1;
         c_x2 = -1;
         c_y2 = -1;
         c_frame = this.frame[param3] as Frame;
         if(c_frame.cx1 != -1 && param7)
         {
            c_x1 = c_frame.cx1;
            c_x2 = c_frame.cx2;
            c_y1 = c_frame.cy1;
            c_y2 = c_frame.cy2;
         }
         else if(c_frame.cx1_2 != -1 && !param7)
         {
            c_x1 = c_frame.cx1_2;
            c_x2 = c_frame.cx2_2;
            c_y1 = c_frame.cy1_2;
            c_y2 = c_frame.cy2_2;
         }
         else
         {
            trace("Warning -  Spt[" + this.name + "] Now measuring cropping area of frame[" + c_frame.index + "]" + (param7 ? "" : ".Lower"));
            if(this.id != "global")
            {
               c_j = 0;
               while(c_j < 800)
               {
                  c_i = 100;
                  while(c_i < 900)
                  {
                     if(param1.getPixel32(c_i,c_j) >> 24 > 20 || param1.getPixel32(c_i,c_j) >> 24 == -1)
                     {
                        c_y1 = c_j;
                        break;
                     }
                     ++c_i;
                  }
                  if(c_y1 != -1)
                  {
                     break;
                  }
                  c_j += 2;
               }
               if(c_y1 != -1)
               {
                  c_i = 0;
                  while(c_i < 1000)
                  {
                     c_j = c_y1;
                     while(c_j < 600)
                     {
                        if(param1.getPixel32(c_i,c_j) >> 24 > 20 || param1.getPixel32(c_i,c_j) >> 24 == -1)
                        {
                           c_x1 = c_i;
                           break;
                        }
                        ++c_j;
                     }
                     if(c_x1 != -1)
                     {
                        break;
                     }
                     c_i += 2;
                  }
               }
               if(c_y1 != -1)
               {
                  c_i = 999;
                  while(c_i >= 0)
                  {
                     c_j = c_y1;
                     while(c_j < 600)
                     {
                        if(param1.getPixel32(c_i,c_j) >> 24 > 20 || param1.getPixel32(c_i,c_j) >> 24 == -1)
                        {
                           c_x2 = c_i;
                           break;
                        }
                        ++c_j;
                     }
                     if(c_x2 != -1)
                     {
                        break;
                     }
                     c_i -= 2;
                  }
               }
               if(c_y1 != -1)
               {
                  c_j = 799;
                  while(c_j >= 0)
                  {
                     c_i = c_x1;
                     while(c_i <= c_x2)
                     {
                        if(param1.getPixel32(c_i,c_j) >> 24 > 20 || param1.getPixel32(c_i,c_j) >> 24 == -1)
                        {
                           c_y2 = c_j;
                           break;
                        }
                        ++c_i;
                     }
                     if(c_y2 != -1)
                     {
                        break;
                     }
                     c_j -= 2;
                  }
               }
            }
            else
            {
               c_j = 0;
               while(c_j < 800)
               {
                  c_i = 100;
                  while(c_i < 900)
                  {
                     if(param1.getPixel32(c_i,c_j) >> 24 != 0)
                     {
                        c_y1 = c_j;
                        break;
                     }
                     ++c_i;
                  }
                  if(c_y1 != -1)
                  {
                     break;
                  }
                  c_j += 2;
               }
               if(c_y1 != -1)
               {
                  c_i = 0;
                  while(c_i < 1000)
                  {
                     c_j = c_y1;
                     while(c_j < 600)
                     {
                        if(param1.getPixel32(c_i,c_j) >> 24 != 0)
                        {
                           c_x1 = c_i;
                           break;
                        }
                        ++c_j;
                     }
                     if(c_x1 != -1)
                     {
                        break;
                     }
                     c_i += 2;
                  }
               }
               if(c_y1 != -1)
               {
                  c_i = 999;
                  while(c_i >= 0)
                  {
                     c_j = c_y1;
                     while(c_j < 600)
                     {
                        if(param1.getPixel32(c_i,c_j) >> 24 != 0)
                        {
                           c_x2 = c_i;
                           break;
                        }
                        ++c_j;
                     }
                     if(c_x2 != -1)
                     {
                        break;
                     }
                     c_i -= 2;
                  }
               }
               if(c_y1 != -1)
               {
                  c_j = 799;
                  while(c_j >= 0)
                  {
                     c_i = c_x1;
                     while(c_i <= c_x2)
                     {
                        if(param1.getPixel32(c_i,c_j) >> 24 != 0)
                        {
                           c_y2 = c_j;
                           break;
                        }
                        ++c_i;
                     }
                     if(c_y2 != -1)
                     {
                        break;
                     }
                     c_j -= 2;
                  }
               }
            }
            if(c_x1 == -1 && c_y1 == -1 && c_x2 == -1 && c_y2 == -1)
            {
               c_x1 = 0;
               c_y1 = 0;
               c_x2 = 0;
               c_y2 = 0;
            }
            if(param7)
            {
               c_frame.cx1 = c_x1;
               c_frame.cx2 = c_x2;
               c_frame.cy1 = c_y1;
               c_frame.cy2 = c_y2;
            }
            else
            {
               c_frame.cx1_2 = c_x1;
               c_frame.cx2_2 = c_x2;
               c_frame.cy1_2 = c_y1;
               c_frame.cy2_2 = c_y2;
            }
            this.CalculatePoses(param3,C.rfW_2,C.rfH_2);
         }
         c_x1 = Math.floor(Math.floor(c_x1 * param6) / param6);
         c_y1 = Math.floor(Math.floor(c_y1 * param6) / param6);
         c_w = Math.ceil((c_x2 - c_x1 + 1) * param6);
         c_h = Math.ceil((c_y2 - c_y1 + 1) * param6);
         c_matrix.identity();
         c_croppedBitmap = new BitmapData(c_w,c_h,true,0);
         c_matrix.scale(param6,param6);
         c_matrix.translate(-c_x1 * param6,-c_y1 * param6);
         c_croppedBitmap.draw(param1,c_matrix,null,null,new Rectangle(0,0,c_w,c_h),renderSmoothing);
         if(param7)
         {
            if(this.renderedPic[param2] == null)
            {
               this.renderedPic[param2] = new Array();
               this.renderedPicH[param2] = new Array();
            }
            if(param3 >= this.renderedPic[param2].length || this.renderedPic[param2][param3] == null)
            {
               this.renderedPic[param2][param3] = new RenderedPic();
            }
            c_rp = this.renderedPic[param2][param3] as RenderedPic;
         }
         else
         {
            if(this.renderedPic_2[param2] == null)
            {
               this.renderedPic_2[param2] = new Array();
               this.renderedPic_2H[param2] = new Array();
            }
            if(param3 >= this.renderedPic_2[param2].length || this.renderedPic_2[param2][param3] == null)
            {
               this.renderedPic_2[param2][param3] = new RenderedPic();
            }
            c_rp = this.renderedPic_2[param2][param3] as RenderedPic;
         }
         c_rp.bitmap = c_croppedBitmap;
         c_rp.rootX = (param4 - c_x1) * param6;
         c_rp.rootY = (param5 - c_y1) * param6;
      }
      
      public function DrawCombinedFrame(param1:String, param2:int, param3:Boolean, param4:Number, param5:Matrix, param6:String = null) : Boolean
      {
         // method body index: 96 method index: 96
         if(param2 == -1)
         {
            return true;
         }
         r_frame = this.frame[param2] as Frame;
         if(r_frame == null)
         {
            return true;
         }
         r_loading = false;
         if(param3)
         {
            r_limbs = r_frame.uz;
         }
         else
         {
            r_limbs = r_frame.lz;
         }
         if(r_limbs != null)
         {
            r_j = 0;
            while(r_j < r_limbs.length)
            {
               r_z = r_limbs[r_j] as LZ;
               r_i = r_z.i;
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_limbPicIndex = r_z.p;
                  r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
                  if(r_limbPic != null)
                  {
                     if(r_limbPic.bitmap != null)
                     {
                        r_bmd = r_limbPic.bitmap;
                        if(G.bm_i < G.bm_len)
                        {
                           temp_bm = G.bm[G.bm_i] as Bitmap;
                           temp_bm.visible = true;
                           temp_bm.bitmapData = r_limbPic.bitmap;
                           mat = r_z.m.clone();
                           mat.concat(param5);
                           temp_bm.transform.matrix = mat;
                           if(param6 == null)
                           {
                              temp_bm.blendMode = BlendMode.NORMAL;
                           }
                           else
                           {
                              temp_bm.blendMode = BlendMode.ADD;
                           }
                           temp_bm = null;
                           ++G.bm_i;
                        }
                        else
                        {
                           trace("Spt G.bm_i over!!! " + this.id);
                        }
                     }
                     else if(Global.bitmapData[r_limbPic.filename] == null)
                     {
                        if(G.pic_r > 1.1 && this != globalSpt && this != itemSpt)
                        {
                           Global.bmp_need_halved[r_limbPic.filename] = true;
                        }
                        Global.LoadBitmapData(r_limbPic.filename);
                     }
                     else if(!(Global.bitmapData[r_limbPic.filename] is BitmapData))
                     {
                        elapsedTime = getTimer() - Global.startLoadTime[r_limbPic.filename];
                        reloadTimeLimit = Global.reloadTime + Global.reloadTime * Global.reloadTrial[r_limbPic.filename] + Math.random() * Global.reloadTime;
                        if(elapsedTime > reloadTimeLimit)
                        {
                           Global.LoadBitmapData(r_limbPic.filename);
                        }
                     }
                     else if(Global.bitmapData[r_limbPic.filename] is BitmapData)
                     {
                        r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                        if(r_limbPic.bitmap != null)
                        {
                           r_bmd = r_limbPic.bitmap;
                           if(G.bm_i < G.bm_len)
                           {
                              temp_bm = G.bm[G.bm_i] as Bitmap;
                              temp_bm.visible = true;
                              temp_bm.bitmapData = r_limbPic.bitmap;
                              mat = r_z.m.clone();
                              mat.concat(param5);
                              temp_bm.transform.matrix = mat;
                              if(param6 == null)
                              {
                                 temp_bm.blendMode = BlendMode.NORMAL;
                              }
                              else
                              {
                                 temp_bm.blendMode = BlendMode.ADD;
                              }
                              temp_bm = null;
                              ++G.bm_i;
                           }
                           else
                           {
                              trace("Spt G.bm_i over!!! " + this.id);
                           }
                        }
                     }
                  }
               }
               ++r_j;
            }
         }
         return false;
      }
      
      public function RenderFrameRootXYonly(param1:String, param2:int, param3:Boolean, param4:Number) : Boolean
      {
         // method body index: 97 method index: 97
         if(param2 == -1)
         {
            return true;
         }
         r_frame = this.frame[param2] as Frame;
         if(r_frame.cx1 != -1 && param3)
         {
            c_x1 = r_frame.cx1;
            c_x2 = r_frame.cx2;
            c_y1 = r_frame.cy1;
            c_y2 = r_frame.cy2;
         }
         else if(r_frame.cx1_2 != -1 && !param3)
         {
            c_x1 = r_frame.cx1_2;
            c_x2 = r_frame.cx2_2;
            c_y1 = r_frame.cy1_2;
            c_y2 = r_frame.cy2_2;
         }
         c_x1 = Math.floor(Math.floor(c_x1 * param4) / param4);
         c_y1 = Math.floor(Math.floor(c_y1 * param4) / param4);
         c_w = Math.ceil((c_x2 - c_x1 + 1) * param4);
         c_h = Math.ceil((c_y2 - c_y1 + 1) * param4);
         if(param3)
         {
            if(this.renderedPic[param1] == null)
            {
               this.renderedPic[param1] = new Array();
               this.renderedPicH[param1] = new Array();
            }
            if(this.renderedPic[param1][param2] == null)
            {
               this.renderedPic[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic[param1][param2] as RenderedPic;
         }
         else
         {
            if(this.renderedPic_2[param1] == null)
            {
               this.renderedPic_2[param1] = new Array();
               this.renderedPic_2H[param1] = new Array();
            }
            if(this.renderedPic_2[param1][param2] == null)
            {
               this.renderedPic_2[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic_2[param1][param2] as RenderedPic;
         }
         c_rp.bitmap = null;
         c_rp.rootX = (C.rfW_2 - c_x1) * param4;
         c_rp.rootY = (C.rfH_2 - c_y1) * param4;
         return false;
      }
      
      public function RenderFrame(param1:String, param2:int, param3:Boolean, param4:Number) : Boolean
      {
         // method body index: 98 method index: 98
         if(param2 == -1)
         {
            return true;
         }
         r_frame = this.frame[param2] as Frame;
         if(r_frame.cx1 != -1 && param3)
         {
            c_x1 = r_frame.cx1;
            c_x2 = r_frame.cx2;
            c_y1 = r_frame.cy1;
            c_y2 = r_frame.cy2;
         }
         else
         {
            if(!(r_frame.cx1_2 != -1 && !param3))
            {
               return this.RenderFrame0(param1,param2,param3,param4);
            }
            c_x1 = r_frame.cx1_2;
            c_x2 = r_frame.cx2_2;
            c_y1 = r_frame.cy1_2;
            c_y2 = r_frame.cy2_2;
         }
         c_x1 = Math.floor(Math.floor(c_x1 * param4) / param4);
         c_y1 = Math.floor(Math.floor(c_y1 * param4) / param4);
         c_w = Math.ceil((c_x2 - c_x1 + 1) * param4);
         c_h = Math.ceil((c_y2 - c_y1 + 1) * param4);
         c_matrix.identity();
         c_croppedBitmap = new BitmapData(Math.ceil(c_w / G.ren_r),Math.ceil(c_h / G.ren_r),true,0);
         if(r_frame == null)
         {
            return true;
         }
         r_loading = false;
         if(param3)
         {
            r_limbs = r_frame.uz;
         }
         else
         {
            r_limbs = r_frame.lz;
         }
         if(this.all_limb_loaded[param1] != true)
         {
            r_i = 0;
            while(r_i < this.spriteLimb.length)
            {
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_j = 0;
                  while(r_j < r_limb.limbPic.length)
                  {
                     r_limbPic = r_limb.limbPic[r_j] as LimbPic;
                     if(!(r_limbPic == null || r_limbPic.disabled || !r_limbPic.embeded && r_limbPic.bmRefIndex == -1))
                     {
                        if(Global.bitmapData[r_limbPic.filename] == null || !(Global.bitmapData[r_limbPic.filename] is BitmapData))
                        {
                           r_loading = true;
                        }
                        else
                        {
                           r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                        }
                     }
                     ++r_j;
                  }
               }
               else if(r_sl != null && r_sl.limb == null && r_sl.limbName != "")
               {
                  r_loading = true;
               }
               ++r_i;
            }
            if(r_loading)
            {
               return true;
            }
            this.all_limb_loaded[param1] = true;
         }
         ct = null;
         if(r_frame.effect > 0)
         {
            if(r_frame.effect == 1)
            {
               ct = new ColorTransform(0.75,0.8,1,1,0,0.33,0.1,0);
            }
            else if(r_frame.effect == 2)
            {
               ct = new ColorTransform(0.5,0.6,1,1,0,0.66,0.2,0);
            }
            else if(r_frame.effect == 3)
            {
               ct = new ColorTransform(0.2,0.4,1,1,0,0.1,0.3,0);
            }
            else if(r_frame.effect == 10 || r_frame.effect == 11)
            {
               ct = new ColorTransform(1,0.4,0.07,1,0.3,0.1,0,0);
            }
            else if(r_frame.effect == 20 || r_frame.effect == 21)
            {
               ct = new ColorTransform(0.7,0.1,0.7,1,0.2,0,0.2,0);
            }
         }
         if(r_limbs != null)
         {
            r_j = 0;
            while(r_j < r_limbs.length)
            {
               r_z = r_limbs[r_j] as LZ;
               r_i = r_z.i;
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_limbPicIndex = r_z.p;
                  r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
                  if(r_limbPic != null)
                  {
                     if(r_limbPic.bitmap == null)
                     {
                        if(Global.bitmapData[r_limbPic.filename] == null)
                        {
                           if(G.pic_r > 1.1 && this != globalSpt && this != itemSpt)
                           {
                              Global.bmp_need_halved[r_limbPic.filename] = true;
                           }
                           Global.LoadBitmapData(r_limbPic.filename);
                           return true;
                        }
                        if(Global.bitmapData[r_limbPic.filename] is BitmapData)
                        {
                           r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                        }
                     }
                     if(r_limbPic.bitmap != null && r_limbPic.bitmap is BitmapData)
                     {
                        r_bmd = r_limbPic.bitmap;
                        if(r_bmd == null)
                        {
                           r_bmd = r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                           trace(r_limbPic.filename + " not yet loaded. ");
                        }
                        if(G.ren_r > 1)
                        {
                           c_matrix = r_z.m.clone();
                           c_matrix.scale(1 / G.ren_r,1 / G.ren_r);
                           c_croppedBitmap.draw(r_bmd,c_matrix,null,null,null,this.smoothing);
                        }
                        else
                        {
                           c_croppedBitmap.draw(r_bmd,r_z.m,null,null,null,this.smoothing);
                        }
                     }
                  }
               }
               ++r_j;
            }
         }
         if(param3)
         {
            if(this.renderedPic[param1] == null)
            {
               this.renderedPic[param1] = new Array();
               this.renderedPicH[param1] = new Array();
            }
            if(this.renderedPic[param1][param2] == null)
            {
               this.renderedPic[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic[param1][param2] as RenderedPic;
         }
         else
         {
            if(this.renderedPic_2[param1] == null)
            {
               this.renderedPic_2[param1] = new Array();
               this.renderedPic_2H[param1] = new Array();
            }
            if(this.renderedPic_2[param1][param2] == null)
            {
               this.renderedPic_2[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic_2[param1][param2] as RenderedPic;
         }
         c_rp.bitmap = c_croppedBitmap;
         c_rp.rootX = (C.rfW_2 - c_x1) * param4;
         c_rp.rootY = (C.rfH_2 - c_y1) * param4;
         return false;
      }
      
      public function RenderFrame_old(param1:String, param2:int, param3:Boolean, param4:Number) : Boolean
      {
         // method body index: 99 method index: 99
         if(param2 == -1)
         {
            return true;
         }
         r_frame = this.frame[param2] as Frame;
         if(r_frame.cx1 != -1 && param3)
         {
            c_x1 = r_frame.cx1;
            c_x2 = r_frame.cx2;
            c_y1 = r_frame.cy1;
            c_y2 = r_frame.cy2;
         }
         else
         {
            if(!(r_frame.cx1_2 != -1 && !param3))
            {
               return this.RenderFrame0(param1,param2,param3,param4);
            }
            c_x1 = r_frame.cx1_2;
            c_x2 = r_frame.cx2_2;
            c_y1 = r_frame.cy1_2;
            c_y2 = r_frame.cy2_2;
         }
         c_x1 = Math.floor(Math.floor(c_x1 * param4) / param4);
         c_y1 = Math.floor(Math.floor(c_y1 * param4) / param4);
         c_w = Math.ceil((c_x2 - c_x1 + 1) * param4);
         c_h = Math.ceil((c_y2 - c_y1 + 1) * param4);
         c_matrix.identity();
         c_croppedBitmap = new BitmapData(c_w,c_h,true,0);
         if(r_frame == null)
         {
            return true;
         }
         r_loading = false;
         if(param3)
         {
            r_limbs = r_frame.upLimbs;
         }
         else
         {
            r_limbs = r_frame.lowLimbs;
         }
         if(this.all_limb_loaded[param1] != true)
         {
            r_j = 0;
            while(r_j < r_limbs.length)
            {
               r_i = r_limbs[r_j];
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_limbPicIndex = (r_frame.limbPose[r_i] as LimbPose).limbPicIndex;
                  r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
                  if(!(r_limbPic == null || r_limbPic.disabled || !r_limbPic.embeded && r_limbPic.bmRefIndex == -1))
                  {
                     if(Global.bitmapData[r_limbPic.filename] == null || !(Global.bitmapData[r_limbPic.filename] is BitmapData))
                     {
                        r_loading = true;
                     }
                     else
                     {
                        r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                     }
                  }
               }
               ++r_j;
            }
            if(r_loading)
            {
               return true;
            }
            this.all_limb_loaded[param1] = true;
         }
         ct = null;
         if(r_frame.effect > 0)
         {
            if(r_frame.effect == 1)
            {
               ct = new ColorTransform(0.75,0.8,1,1,0,0.33,0.1,0);
            }
            else if(r_frame.effect == 2)
            {
               ct = new ColorTransform(0.5,0.6,1,1,0,0.66,0.2,0);
            }
            else if(r_frame.effect == 3)
            {
               ct = new ColorTransform(0.2,0.4,1,1,0,0.1,0.3,0);
            }
            else if(r_frame.effect == 10 || r_frame.effect == 11)
            {
               ct = new ColorTransform(1,0.4,0.07,1,0.3,0.1,0,0);
            }
            else if(r_frame.effect == 20 || r_frame.effect == 21)
            {
               ct = new ColorTransform(0.7,0.1,0.7,1,0.2,0,0.2,0);
            }
         }
         r_j = 0;
         while(r_j < r_limbs.length)
         {
            r_i = r_limbs[r_j];
            r_sl = this.spriteLimb[r_i] as SpriteLimb;
            if(r_sl != null && r_sl.limb != null)
            {
               if(r_sl.limbs[param1] == undefined)
               {
                  r_limb = r_sl.limb;
               }
               else
               {
                  r_limb = r_sl.limbs[param1];
               }
               r_limbPicIndex = (r_frame.limbPose[r_i] as LimbPose).limbPicIndex;
               r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
               if(r_limbPic != null)
               {
                  if(r_limbPic.bitmap == null)
                  {
                     if(Global.bitmapData[r_limbPic.filename] == null)
                     {
                        Global.LoadBitmapData(r_limbPic.filename);
                     }
                     else if(Global.bitmapData[r_limbPic.filename] is BitmapData)
                     {
                        r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                     }
                  }
                  if(r_limbPic.bitmap != null && r_limbPic.bitmap is BitmapData)
                  {
                     r_bmd = r_limbPic.bitmap;
                     r_limbPose = r_frame.limbPose[r_i] as LimbPose;
                     if(r_limbPose.blurX == 0 && r_limbPose.blurY == 0)
                     {
                        if(r_frame.effect > 0)
                        {
                           if(r_i == 26 && r_frame.effect >= 10)
                           {
                              c_croppedBitmap.draw(r_bmd,r_frame.lmat[r_i] as Matrix,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              c_croppedBitmap.draw(r_bmd,r_frame.lmat[r_i] as Matrix,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                           }
                        }
                        else
                        {
                           c_croppedBitmap.draw(r_bmd,r_frame.lmat[r_i] as Matrix,null,null,null,this.smoothing);
                        }
                     }
                     else if(r_limbPose.blurX == -10)
                     {
                        c_croppedBitmap.draw(r_bmd,r_frame.lmat[r_i] as Matrix,null,"screen",null,this.smoothing);
                     }
                     else
                     {
                        bmd2 = new BitmapData(r_bmd.width,r_bmd.height,true,0);
                        bmd2.applyFilter(r_bmd,new Rectangle(0,0,r_bmd.width,r_bmd.height),new Point(0,0),new BlurFilter(r_limbPose.blurX,r_limbPose.blurY,1));
                        if(r_frame.effect > 0)
                        {
                           if(r_i == 26 && r_frame.effect >= 10)
                           {
                              c_croppedBitmap.draw(bmd2,r_frame.lmat[r_i] as Matrix,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              c_croppedBitmap.draw(bmd2,r_frame.lmat[r_i] as Matrix,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                           }
                        }
                        else
                        {
                           c_croppedBitmap.draw(bmd2,r_frame.lmat[r_i] as Matrix,null,null,null,this.smoothing);
                        }
                        bmd2 = null;
                     }
                  }
               }
            }
            ++r_j;
         }
         if(param3)
         {
            if(this.renderedPic[param1] == null)
            {
               this.renderedPic[param1] = new Array();
               this.renderedPicH[param1] = new Array();
            }
            if(this.renderedPic[param1][param2] == null)
            {
               this.renderedPic[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic[param1][param2] as RenderedPic;
         }
         else
         {
            if(this.renderedPic_2[param1] == null)
            {
               this.renderedPic_2[param1] = new Array();
               this.renderedPic_2H[param1] = new Array();
            }
            if(this.renderedPic_2[param1][param2] == null)
            {
               this.renderedPic_2[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic_2[param1][param2] as RenderedPic;
         }
         c_rp.bitmap = c_croppedBitmap;
         c_rp.rootX = (C.rfW_2 - c_x1) * param4;
         c_rp.rootY = (C.rfH_2 - c_y1) * param4;
         return false;
      }
      
      public function RenderFrame0(param1:String, param2:int, param3:Boolean, param4:Number) : Boolean
      {
         // method body index: 100 method index: 100
         if(param2 == -1)
         {
            return true;
         }
         frameBitmapData.fillRect(new Rectangle(0,0,C.rfW,C.rfH),0);
         r_frame = this.frame[param2] as Frame;
         if(r_frame == null)
         {
            return true;
         }
         r_loading = false;
         if(param3)
         {
            r_limbs = r_frame.uz;
         }
         else
         {
            r_limbs = r_frame.lz;
         }
         if(this.all_limb_loaded[param1] != true)
         {
            r_i = 0;
            while(r_i < this.spriteLimb.length)
            {
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_j = 0;
                  while(r_j < r_limb.limbPic.length)
                  {
                     r_limbPic = r_limb.limbPic[r_j] as LimbPic;
                     if(!(r_limbPic == null || r_limbPic.disabled || !r_limbPic.embeded && r_limbPic.bmRefIndex == -1))
                     {
                        if(Global.bitmapData[r_limbPic.filename] == null || !(Global.bitmapData[r_limbPic.filename] is BitmapData))
                        {
                           r_loading = true;
                        }
                        else
                        {
                           r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                        }
                     }
                     ++r_j;
                  }
               }
               ++r_i;
            }
            if(r_loading)
            {
               return true;
            }
            this.all_limb_loaded[param1] = true;
         }
         ct = null;
         if(r_frame.effect > 0)
         {
            if(r_frame.effect == 1)
            {
               ct = new ColorTransform(0.75,0.8,1,1,0,0.33,0.1,0);
            }
            else if(r_frame.effect == 2)
            {
               ct = new ColorTransform(0.5,0.6,1,1,0,0.66,0.2,0);
            }
            else if(r_frame.effect == 3)
            {
               ct = new ColorTransform(0.2,0.4,1,1,0,0.1,0.3,0);
            }
            else if(r_frame.effect == 10 || r_frame.effect == 11)
            {
               ct = new ColorTransform(1,0.4,0.07,1,0.3,0.1,0,0);
            }
            else if(r_frame.effect == 20 || r_frame.effect == 21)
            {
               ct = new ColorTransform(0.7,0.1,0.7,1,0.2,0,0.2,0);
            }
         }
         if(r_limbs != null)
         {
            r_j = 0;
            while(r_j < r_limbs.length)
            {
               r_z = r_limbs[r_j] as LZ;
               r_i = r_z.i;
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_limbPicIndex = r_z.p;
                  r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
                  if(r_limbPic != null)
                  {
                     if(r_limbPic.bitmap == null)
                     {
                        if(G.pic_r > 1.1 && this != globalSpt && this != itemSpt)
                        {
                           Global.bmp_need_halved[r_limbPic.filename] = true;
                        }
                        if(Global.bitmapData[r_limbPic.filename] == null)
                        {
                           Global.LoadBitmapData(r_limbPic.filename);
                        }
                        else if(Global.bitmapData[r_limbPic.filename] is BitmapData)
                        {
                           r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                        }
                     }
                     if(r_limbPic.bitmap != null && r_limbPic.bitmap is BitmapData)
                     {
                        r_bmd = r_limbPic.bitmap;
                        mat = r_z.m.clone();
                        if(r_frame.cx1 != -1 && param3 || r_frame.cx1_2 != -1 && !param3)
                        {
                           mat.scale(1 / r_frame.r,1 / r_frame.r);
                           mat.translate(r_frame.cx1,r_frame.cy1);
                        }
                        frameBitmapData.draw(r_bmd,mat,null,null,null,this.smoothing);
                     }
                  }
               }
               ++r_j;
            }
         }
         c_x1 = -1;
         c_y1 = -1;
         c_x2 = -1;
         c_y2 = -1;
         if(r_frame.cx1 != -1 && param3)
         {
            c_x1 = r_frame.cx1;
            c_x2 = r_frame.cx2;
            c_y1 = r_frame.cy1;
            c_y2 = r_frame.cy2;
         }
         else if(r_frame.cx1_2 != -1 && !param3)
         {
            c_x1 = r_frame.cx1_2;
            c_x2 = r_frame.cx2_2;
            c_y1 = r_frame.cy1_2;
            c_y2 = r_frame.cy2_2;
         }
         else
         {
            trace("Warning -  Spt[" + this.name + "] Now measuring cropping area of frame[" + r_frame.index + "]" + (param3 ? "" : ".Lower"));
            c_j = 0;
            while(c_j < frameBitmapData.height)
            {
               c_i = 0;
               while(c_i < frameBitmapData.width)
               {
                  if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                  {
                     c_y1 = c_j;
                     break;
                  }
                  ++c_i;
               }
               if(c_y1 != -1)
               {
                  break;
               }
               ++c_j;
            }
            if(c_y1 != -1)
            {
               c_i = 0;
               while(c_i < frameBitmapData.width)
               {
                  c_j = c_y1;
                  while(c_j < frameBitmapData.height)
                  {
                     if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                     {
                        c_x1 = c_i;
                        break;
                     }
                     ++c_j;
                  }
                  if(c_x1 != -1)
                  {
                     break;
                  }
                  ++c_i;
               }
            }
            if(c_y1 != -1)
            {
               c_i = frameBitmapData.width - 1;
               while(c_i >= 0)
               {
                  c_j = c_y1;
                  while(c_j < frameBitmapData.height)
                  {
                     if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                     {
                        c_x2 = c_i;
                        break;
                     }
                     ++c_j;
                  }
                  if(c_x2 != -1)
                  {
                     break;
                  }
                  --c_i;
               }
            }
            if(c_y1 != -1)
            {
               c_j = frameBitmapData.height - 1;
               while(c_j >= 0)
               {
                  c_i = c_x1;
                  while(c_i <= c_x2)
                  {
                     if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                     {
                        c_y2 = c_j;
                        break;
                     }
                     ++c_i;
                  }
                  if(c_y2 != -1)
                  {
                     break;
                  }
                  --c_j;
               }
            }
            if(c_x1 == -1 && c_y1 == -1 && c_x2 == -1 && c_y2 == -1)
            {
               c_x1 = 0;
               c_y1 = 0;
               c_x2 = 0;
               c_y2 = 0;
            }
            if(param3)
            {
               r_frame.cx1 = c_x1;
               r_frame.cx2 = c_x2;
               r_frame.cy1 = c_y1;
               r_frame.cy2 = c_y2;
            }
            else
            {
               r_frame.cx1_2 = c_x1;
               r_frame.cx2_2 = c_x2;
               r_frame.cy1_2 = c_y1;
               r_frame.cy2_2 = c_y2;
            }
            this.CalculatePoses(param2,C.rfW_2,C.rfH_2);
         }
         c_x1 = Math.floor(Math.floor(c_x1 * param4) / param4);
         c_y1 = Math.floor(Math.floor(c_y1 * param4) / param4);
         c_w = Math.ceil((c_x2 - c_x1 + 1) * param4);
         c_h = Math.ceil((c_y2 - c_y1 + 1) * param4);
         c_matrix.identity();
         c_croppedBitmap = new BitmapData(c_w,c_h,true,0);
         c_matrix.scale(param4,param4);
         c_matrix.translate(-c_x1 * param4,-c_y1 * param4);
         c_croppedBitmap.draw(frameBitmapData,c_matrix,null,null,new Rectangle(0,0,c_w,c_h),renderSmoothing);
         if(param3)
         {
            if(this.renderedPic[param1] == null)
            {
               this.renderedPic[param1] = new Array();
               this.renderedPicH[param1] = new Array();
            }
            if(this.renderedPic[param1][param2] == null)
            {
               this.renderedPic[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic[param1][param2] as RenderedPic;
         }
         else
         {
            if(this.renderedPic_2[param1] == null)
            {
               this.renderedPic_2[param1] = new Array();
               this.renderedPic_2H[param1] = new Array();
            }
            if(this.renderedPic_2[param1][param2] == null)
            {
               this.renderedPic_2[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic_2[param1][param2] as RenderedPic;
         }
         c_rp.bitmap = c_croppedBitmap;
         c_rp.rootX = (C.rfW_2 - c_x1) * param4;
         c_rp.rootY = (C.rfH_2 - c_y1) * param4;
         return false;
      }
      
      public function RenderFrame0_old(param1:String, param2:int, param3:Boolean, param4:Number) : Boolean
      {
         // method body index: 101 method index: 101
         if(param2 == -1)
         {
            return true;
         }
         frameBitmapData.fillRect(new Rectangle(0,0,C.rfW,C.rfH),0);
         r_frame = this.frame[param2] as Frame;
         if(r_frame == null)
         {
            return true;
         }
         r_loading = false;
         if(param3)
         {
            r_limbs = r_frame.upLimbs;
         }
         else
         {
            r_limbs = r_frame.lowLimbs;
         }
         if(this.all_limb_loaded[param1] != true)
         {
            r_j = 0;
            while(r_j < r_limbs.length)
            {
               r_i = r_limbs[r_j];
               r_sl = this.spriteLimb[r_i] as SpriteLimb;
               if(r_sl != null && r_sl.limb != null)
               {
                  if(r_sl.limbs[param1] == undefined)
                  {
                     r_limb = r_sl.limb;
                  }
                  else
                  {
                     r_limb = r_sl.limbs[param1];
                  }
                  r_limbPicIndex = (r_frame.limbPose[r_i] as LimbPose).limbPicIndex;
                  r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
                  if(!(r_limbPic == null || r_limbPic.disabled || !r_limbPic.embeded && r_limbPic.bmRefIndex == -1))
                  {
                     if(Global.bitmapData[r_limbPic.filename] == null || !(Global.bitmapData[r_limbPic.filename] is BitmapData))
                     {
                        r_loading = true;
                     }
                     else
                     {
                        r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                     }
                  }
               }
               ++r_j;
            }
            if(r_loading)
            {
               return true;
            }
            this.all_limb_loaded[param1] = true;
         }
         ct = null;
         if(r_frame.effect > 0)
         {
            if(r_frame.effect == 1)
            {
               ct = new ColorTransform(0.75,0.8,1,1,0,0.33,0.1,0);
            }
            else if(r_frame.effect == 2)
            {
               ct = new ColorTransform(0.5,0.6,1,1,0,0.66,0.2,0);
            }
            else if(r_frame.effect == 3)
            {
               ct = new ColorTransform(0.2,0.4,1,1,0,0.1,0.3,0);
            }
            else if(r_frame.effect == 10 || r_frame.effect == 11)
            {
               ct = new ColorTransform(1,0.4,0.07,1,0.3,0.1,0,0);
            }
            else if(r_frame.effect == 20 || r_frame.effect == 21)
            {
               ct = new ColorTransform(0.7,0.1,0.7,1,0.2,0,0.2,0);
            }
         }
         r_j = 0;
         while(r_j < r_limbs.length)
         {
            r_i = r_limbs[r_j];
            r_sl = this.spriteLimb[r_i] as SpriteLimb;
            if(r_sl != null && r_sl.limb != null)
            {
               if(r_sl.limbs[param1] == undefined)
               {
                  r_limb = r_sl.limb;
               }
               else
               {
                  r_limb = r_sl.limbs[param1];
               }
               r_limbPicIndex = (r_frame.limbPose[r_i] as LimbPose).limbPicIndex;
               r_limbPic = r_limb.limbPic[r_limbPicIndex] as LimbPic;
               if(r_limbPic != null)
               {
                  if(r_limbPic.bitmap == null)
                  {
                     if(Global.bitmapData[r_limbPic.filename] == null)
                     {
                        Global.LoadBitmapData(r_limbPic.filename);
                     }
                     else if(Global.bitmapData[r_limbPic.filename] is BitmapData)
                     {
                        r_limbPic.bitmap = Global.bitmapData[r_limbPic.filename];
                     }
                  }
                  if(r_limbPic.bitmap != null && r_limbPic.bitmap is BitmapData)
                  {
                     r_bmd = r_limbPic.bitmap;
                     r_limbPose = r_frame.limbPose[r_i] as LimbPose;
                     mat = (r_frame.lmat[r_i] as Matrix).clone();
                     if(r_frame.cx1 != -1 && param3 || r_frame.cx1_2 != -1 && !param3)
                     {
                        mat.scale(1 / r_frame.r,1 / r_frame.r);
                        mat.translate(r_frame.cx1,r_frame.cy1);
                     }
                     if(r_limbPose.blurX == 0 && r_limbPose.blurY == 0)
                     {
                        if(r_frame.effect > 0)
                        {
                           if(r_i == 26 && r_frame.effect >= 10)
                           {
                              frameBitmapData.draw(r_bmd,mat,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              frameBitmapData.draw(r_bmd,mat,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                           }
                        }
                        else
                        {
                           frameBitmapData.draw(r_bmd,mat,null,null,null,this.smoothing);
                        }
                     }
                     else if(r_limbPose.blurX == -10)
                     {
                        frameBitmapData.draw(r_bmd,mat,null,"screen",null,this.smoothing);
                     }
                     else
                     {
                        bmd2 = new BitmapData(r_bmd.width,r_bmd.height,true,0);
                        bmd2.applyFilter(r_bmd,new Rectangle(0,0,r_bmd.width,r_bmd.height),new Point(0,0),new BlurFilter(r_limbPose.blurX,r_limbPose.blurY,1));
                        if(r_frame.effect > 0)
                        {
                           if(r_i == 26 && r_frame.effect >= 10)
                           {
                              frameBitmapData.draw(bmd2,mat,null,"screen",null,this.smoothing);
                           }
                           else
                           {
                              frameBitmapData.draw(bmd2,mat,r_i != 22 && r_i != 26 ? ct : null,null,null,this.smoothing);
                           }
                        }
                        else
                        {
                           frameBitmapData.draw(bmd2,mat,null,null,null,this.smoothing);
                        }
                        bmd2 = null;
                     }
                  }
               }
            }
            ++r_j;
         }
         c_x1 = -1;
         c_y1 = -1;
         c_x2 = -1;
         c_y2 = -1;
         if(r_frame.cx1 != -1 && param3)
         {
            c_x1 = r_frame.cx1;
            c_x2 = r_frame.cx2;
            c_y1 = r_frame.cy1;
            c_y2 = r_frame.cy2;
         }
         else if(r_frame.cx1_2 != -1 && !param3)
         {
            c_x1 = r_frame.cx1_2;
            c_x2 = r_frame.cx2_2;
            c_y1 = r_frame.cy1_2;
            c_y2 = r_frame.cy2_2;
         }
         else
         {
            trace("Warning -  Spt[" + this.name + "] Now measuring cropping area of frame[" + r_frame.index + "]" + (param3 ? "" : ".Lower"));
            c_j = 0;
            while(c_j < frameBitmapData.height)
            {
               c_i = 0;
               while(c_i < frameBitmapData.width)
               {
                  if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                  {
                     c_y1 = c_j;
                     break;
                  }
                  ++c_i;
               }
               if(c_y1 != -1)
               {
                  break;
               }
               ++c_j;
            }
            if(c_y1 != -1)
            {
               c_i = 0;
               while(c_i < frameBitmapData.width)
               {
                  c_j = c_y1;
                  while(c_j < frameBitmapData.height)
                  {
                     if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                     {
                        c_x1 = c_i;
                        break;
                     }
                     ++c_j;
                  }
                  if(c_x1 != -1)
                  {
                     break;
                  }
                  ++c_i;
               }
            }
            if(c_y1 != -1)
            {
               c_i = frameBitmapData.width - 1;
               while(c_i >= 0)
               {
                  c_j = c_y1;
                  while(c_j < frameBitmapData.height)
                  {
                     if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                     {
                        c_x2 = c_i;
                        break;
                     }
                     ++c_j;
                  }
                  if(c_x2 != -1)
                  {
                     break;
                  }
                  --c_i;
               }
            }
            if(c_y1 != -1)
            {
               c_j = frameBitmapData.height - 1;
               while(c_j >= 0)
               {
                  c_i = c_x1;
                  while(c_i <= c_x2)
                  {
                     if(frameBitmapData.getPixel32(c_i,c_j) >> 24 > 20 || frameBitmapData.getPixel32(c_i,c_j) >> 24 == -1)
                     {
                        c_y2 = c_j;
                        break;
                     }
                     ++c_i;
                  }
                  if(c_y2 != -1)
                  {
                     break;
                  }
                  --c_j;
               }
            }
            if(c_x1 == -1 && c_y1 == -1 && c_x2 == -1 && c_y2 == -1)
            {
               c_x1 = 0;
               c_y1 = 0;
               c_x2 = 0;
               c_y2 = 0;
            }
            if(param3)
            {
               r_frame.cx1 = c_x1;
               r_frame.cx2 = c_x2;
               r_frame.cy1 = c_y1;
               r_frame.cy2 = c_y2;
            }
            else
            {
               r_frame.cx1_2 = c_x1;
               r_frame.cx2_2 = c_x2;
               r_frame.cy1_2 = c_y1;
               r_frame.cy2_2 = c_y2;
            }
            this.CalculatePoses(param2,C.rfW_2,C.rfH_2);
         }
         c_x1 = Math.floor(Math.floor(c_x1 * param4) / param4);
         c_y1 = Math.floor(Math.floor(c_y1 * param4) / param4);
         c_w = Math.ceil((c_x2 - c_x1 + 1) * param4);
         c_h = Math.ceil((c_y2 - c_y1 + 1) * param4);
         c_matrix.identity();
         c_croppedBitmap = new BitmapData(c_w,c_h,true,0);
         c_matrix.scale(param4,param4);
         c_matrix.translate(-c_x1 * param4,-c_y1 * param4);
         c_croppedBitmap.draw(frameBitmapData,c_matrix,null,null,new Rectangle(0,0,c_w,c_h),renderSmoothing);
         if(param3)
         {
            if(this.renderedPic[param1] == null)
            {
               this.renderedPic[param1] = new Array();
               this.renderedPicH[param1] = new Array();
            }
            if(this.renderedPic[param1][param2] == null)
            {
               this.renderedPic[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic[param1][param2] as RenderedPic;
         }
         else
         {
            if(this.renderedPic_2[param1] == null)
            {
               this.renderedPic_2[param1] = new Array();
               this.renderedPic_2H[param1] = new Array();
            }
            if(this.renderedPic_2[param1][param2] == null)
            {
               this.renderedPic_2[param1][param2] = new RenderedPic();
            }
            c_rp = this.renderedPic_2[param1][param2] as RenderedPic;
         }
         c_rp.bitmap = c_croppedBitmap;
         c_rp.rootX = (C.rfW_2 - c_x1) * param4;
         c_rp.rootY = (C.rfH_2 - c_y1) * param4;
         return false;
      }
      
      public function OnChangeUIseparate(param1:int) : void
      {
         // method body index: 102 method index: 102
         var _loc2_:* = 0;
         var _loc3_:Frame = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         _loc3_ = null;
         if(param1 >= 0 && param1 < this.frame.length)
         {
            _loc3_ = this.frame[param1] as Frame;
         }
         if(_loc3_ == null)
         {
            return;
         }
         if(this.type != Spt.HUMAN)
         {
            return;
         }
         if(_loc3_.ULseparate)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.upLimbs.length)
            {
               if(!Limb.LimbIsUpperBody(_loc3_.upLimbs[_loc2_]))
               {
                  if(!_loc3_.lowAtBottom)
                  {
                     _loc3_.lowLimbs.push(_loc3_.upLimbs[_loc2_]);
                  }
                  else
                  {
                     _loc4_ = _loc3_.lowLimbs;
                     _loc5_ = [];
                     _loc3_.lowLimbs = _loc5_.concat([_loc3_.upLimbs[_loc2_]],_loc4_);
                  }
               }
               _loc2_++;
            }
            _loc2_ = int(_loc3_.upLimbs.length - 1);
            while(_loc2_ >= 0)
            {
               if(!Limb.LimbIsUpperBody(_loc3_.upLimbs[_loc2_]))
               {
                  _loc3_.upLimbs.splice(_loc2_,1);
               }
               _loc2_--;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.lowLimbs.length)
            {
               if(!_loc3_.lowAtBottom)
               {
                  _loc3_.upLimbs.push(_loc3_.lowLimbs[_loc2_]);
               }
               else
               {
                  _loc4_ = _loc3_.upLimbs;
                  _loc5_ = [];
                  _loc3_.upLimbs = _loc5_.concat([_loc3_.lowLimbs[_loc2_]],_loc4_);
               }
               _loc2_++;
            }
            _loc3_.lowLimbs = [];
         }
      }
      
      public function SearchNativeAction(param1:int, param2:String) : Boolean
      {
         // method body index: 103 method index: 103
         var _loc3_:ActionGroup = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         searchingResultAgi = param1;
         param2 = param2.toUpperCase();
         searchingResultAi = -1;
         if(this.actionGroup == null || this.actionGroup[param1] == null)
         {
            return false;
         }
         _loc3_ = this.actionGroup[param1] as ActionGroup;
         if(Action.ActionOriginName[_loc3_.type] == null)
         {
            return false;
         }
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc4_ = _loc3_.action[_loc5_] as Array;
            if(_loc4_ != null)
            {
               if(Action.ActionOriginName[_loc3_.type][_loc5_] != null)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     if(Action.ActionOriginName[_loc3_.type][_loc5_][_loc6_] != null)
                     {
                        _loc7_ = Action.ActionOriginName[_loc3_.type][_loc5_][_loc6_];
                        if(!(_loc7_ == null || _loc7_ == ""))
                        {
                           if(!(_loc7_.charAt(0) == "/" || _loc7_.charAt(0) == "-"))
                           {
                              if(!(_loc3_.type > 0 && _loc7_.length < 5))
                              {
                                 if(_loc7_ == param2)
                                 {
                                    searchingResultAti = _loc5_;
                                    searchingResultAi = _loc6_;
                                    return true;
                                 }
                                 if(_loc3_.type > 0)
                                 {
                                    _loc7_ = _loc7_.substr(5,_loc7_.length - 5);
                                    if(_loc7_ == param2)
                                    {
                                       searchingResultAti = _loc5_;
                                       searchingResultAi = _loc6_;
                                       return true;
                                    }
                                 }
                              }
                           }
                        }
                     }
                     _loc6_++;
                  }
               }
            }
            _loc5_++;
         }
         return false;
      }
      
      public function SearchCustomAction(param1:int, param2:String) : Boolean
      {
         // method body index: 104 method index: 104
         var _loc3_:ActionGroup = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Action = null;
         var _loc8_:String = null;
         param2 = param2.toUpperCase();
         searchingResultAi = -1;
         if(this.actionGroup == null || this.actionGroup[param1] == null)
         {
            return false;
         }
         _loc3_ = this.actionGroup[param1] as ActionGroup;
         _loc5_ = 3;
         _loc4_ = _loc3_.action[_loc5_] as Array;
         if(_loc4_ == null)
         {
            return false;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc7_ = _loc4_[_loc6_] as Action;
            if(!(_loc7_ == null || _loc7_.frame == null))
            {
               _loc8_ = _loc7_.name;
               if(!(_loc8_.charAt(0) == "/" || _loc8_.charAt(0) == "-"))
               {
                  if(_loc8_.charAt(0) == "_" && _loc8_.length > 5)
                  {
                     _loc8_ = _loc8_.substr(5,_loc8_.length - 5);
                  }
                  if(_loc8_.toUpperCase() == param2)
                  {
                     searchingResultAti = _loc5_;
                     searchingResultAi = _loc6_;
                     return true;
                  }
               }
            }
            _loc6_++;
         }
         return false;
      }
      
      public function ClearBitmapCache() : void
      {
         // method body index: 105 method index: 105
         this.renderedPic = new Array();
         this.renderedPicH = new Array();
         this.renderedPic_2 = new Array();
         this.renderedPic_2H = new Array();
      }
      
      public function LM() : void
      {
         // method body index: 106 method index: 106
         if(this.lmed)
         {
            return;
         }
         this.lmed = true;
         if(Global.pow[this.id] != null && Global.pow[this.id].i <= 3)
         {
            return;
         }
         if(this.action != null)
         {
            lmj = 0;
            while(lmj < this.action.length)
            {
               lma = this.action[lmj] as Action;
               if(lma != null && lma.a_keyTgr != null)
               {
                  lmk = 0;
                  while(lmk < lma.a_keyTgr.length)
                  {
                     lmkt = lma.a_keyTgr[lmk] as A_KeyTgr;
                     lmkt.k = lmkt.k.replace("a","A");
                     lmkt.k = lmkt.k.replace("j","J");
                     lmkt.kr = lmkt.k;
                     lmkt.kr = lmkt.kr.replace(/r/g,"t");
                     lmkt.kr = lmkt.kr.replace(/l/g,"r");
                     lmkt.kr = lmkt.kr.replace(/t/g,"l");
                     ++lmk;
                  }
               }
               ++lmj;
            }
         }
      }
      
      public function ULM() : void
      {
         // method body index: 107 method index: 107
         if(!this.lmed)
         {
            return;
         }
         this.lmed = false;
         if(this.action != null)
         {
            lmj = 0;
            while(lmj < this.action.length)
            {
               lma = this.action[lmj] as Action;
               if(lma != null && lma.a_keyTgr != null)
               {
                  lmk = 0;
                  while(lmk < lma.a_keyTgr.length)
                  {
                     lmkt = lma.a_keyTgr[lmk] as A_KeyTgr;
                     lmkt.k = lmkt.k.replace("A","a");
                     lmkt.k = lmkt.k.replace("J","j");
                     if(lmkt.k == "gua")
                     {
                        lmkt.k = "guA";
                     }
                     if(lmkt.k == "gda")
                     {
                        lmkt.k = "gdA";
                     }
                     if(lmkt.k == "gra")
                     {
                        lmkt.k = "grA";
                     }
                     if(lmkt.k == "gla")
                     {
                        lmkt.k = "glA";
                     }
                     if(lmkt.k == "guj")
                     {
                        lmkt.k = "guJ";
                     }
                     if(lmkt.k == "gdj")
                     {
                        lmkt.k = "gdJ";
                     }
                     if(lmkt.k == "grj")
                     {
                        lmkt.k = "grJ";
                     }
                     if(lmkt.k == "glj")
                     {
                        lmkt.k = "glJ";
                     }
                     if(lmkt.k == "rrj")
                     {
                        lmkt.k = "rrJ";
                     }
                     if(lmkt.k == "rra")
                     {
                        lmkt.k = "rrA";
                     }
                     if(lmkt.k == "rrja")
                     {
                        lmkt.k = "rrJA";
                     }
                     if(lmkt.k == "lla")
                     {
                        lmkt.k = "llA";
                     }
                     if(lmkt.k == "llja")
                     {
                        lmkt.k = "llJA";
                     }
                     if(lmkt.k == "grju")
                     {
                        lmkt.k = "grJu";
                     }
                     if(lmkt.k == "grjd")
                     {
                        lmkt.k = "grJd";
                     }
                     if(lmkt.k == "grau")
                     {
                        lmkt.k = "grAu";
                     }
                     if(lmkt.k == "grad")
                     {
                        lmkt.k = "grAd";
                     }
                     lmkt.kr = lmkt.k;
                     lmkt.kr = lmkt.kr.replace(/r/g,"t");
                     lmkt.kr = lmkt.kr.replace(/l/g,"r");
                     lmkt.kr = lmkt.kr.replace(/t/g,"l");
                     ++lmk;
                  }
               }
               ++lmj;
            }
         }
      }
   }
}

