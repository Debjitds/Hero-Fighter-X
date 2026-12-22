package Game
{
   import Data.*;
   import NetworkData.ManList;
   import flash.display.*;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.*;
   
   public class ObjH extends Obj
   {
      
      public static var tempO:ObjH;
      
      private static var lp:LP;
      
      private static var bmX:int;
      
      private static var bmY:int;
      
      private static var skipDrawF:Boolean;
      
      private static var skipDrawBar:Boolean;
      
      private static var tempW:int;
      
      private static var CB:Boolean;
      
      private static var CBx:Number;
      
      private static var CBy:Number;
      
      private static var CB2:Boolean;
      
      private static var CBx2:Number;
      
      private static var CBy2:Number;
      
      private static var tempf:Number;
      
      public static var bm_upper:Bitmap;
      
      public static var bm_lower:Bitmap;
      
      public static var bm_shadow:Bitmap;
      
      public static var bm_hpbars:Bitmap;
      
      public static var sori:int;
      
      private static var pi:int;
      
      private static var pj:int;
      
      private static var pk:int;
      
      private static var px:Number;
      
      private static var newObj:ObjE;
      
      private static var ii:int;
      
      private static var aa:Action;
      
      private static var oo:Obj;
      
      private static var oo2:Obj;
      
      private static var ooh:ObjH;
      
      private static var rr:Number;
      
      private static var shtp:int;
      
      private static var shtph:int;
      
      private static var shtpi:int;
      
      private static var tempi:int;
      
      private static var tempj:int;
      
      private static var tempi2:int;
      
      private static var tempi3:int;
      
      private static var faceTg:Boolean;
      
      private static var dramaai_gi:int;
      
      private static var dramaai_ti:int;
      
      private static var dramaai_tempA:Array;
      
      private static var dramaai_ai:int;
      
      private static var dramaai_tempAc:Action;
      
      private static var dramaai_ag:ActionGroup;
      
      private static var comNewObjE:ObjE;
      
      private static var tempr:int;
      
      private static var re:Bg_region;
      
      private static var kp1:Bg_keypoint;
      
      // method body index: 1410 method index: 1772
      public static var tempA:Array = // method body index: 1410 method index: 1772
      null;
      
      public static var diff:int = // method body index: 1410 method index: 1772
      0;
      
      public static var diff02:Number = // method body index: 1410 method index: 1772
      0;
      
      public static var diff01:Number = // method body index: 1410 method index: 1772
      0;
      
      public static var diff30_add1:Number = // method body index: 1410 method index: 1772
      0;
      
      public static var hp_recover:int = // method body index: 1410 method index: 1772
      0;
      
      public static var mp_recover:int = // method body index: 1410 method index: 1772
      0;
      
      public static var st_recover:int = // method body index: 1410 method index: 1772
      0;
      
      public static var temps:String = // method body index: 1410 method index: 1772
      null;
      
      public static var temps2:String = // method body index: 1410 method index: 1772
      null;
      
      private static var tempRect:Rectangle = // method body index: 1410 method index: 1772
      new Rectangle();
      
      private static var bars:Class = // method body index: 1410 method index: 1772
      ObjH_bars;
      
      private static var barsH:Class = // method body index: 1410 method index: 1772
      ObjH_barsH;
      
      private static const stRollDeducted:int = // method body index: 1410 method index: 1772
      150;
      
      private static const stDashDeducted:int = // method body index: 1410 method index: 1772
      150;
      
      private static const stJumpDeducted:int = // method body index: 1410 method index: 1772
      100;
      
      private static var barsBm:BitmapData = // method body index: 1410 method index: 1772
      new bars().bitmapData;
      
      private static var barsBmH:BitmapData = // method body index: 1410 method index: 1772
      new barsH().bitmapData;
      
      private static const smokeLimit:int = // method body index: 1410 method index: 1772
      2;
      
      private static const dustLimit:int = // method body index: 1410 method index: 1772
      8;
      
      public static var nameBmHash:Array = // method body index: 1410 method index: 1772
      new Array();
      
      public static var nameBmHashH:Array = // method body index: 1410 method index: 1772
      new Array();
      
      public static const cmd_KeepClose:int = // method body index: 1410 method index: 1772
      0;
      
      public static const cmd_Come:int = // method body index: 1410 method index: 1772
      1;
      
      public static const cmd_Stay:int = // method body index: 1410 method index: 1772
      2;
      
      public static const cmd_GoThere:int = // method body index: 1410 method index: 1772
      3;
      
      public static const cmd_FreeMove:int = // method body index: 1410 method index: 1772
      4;
      
      public static const cmd_GoThereThenFree:int = // method body index: 1410 method index: 1772
      5;
      
      private static var matrix:Matrix = // method body index: 1410 method index: 1772
      new Matrix();
      
      private static var matrix_2:Matrix = // method body index: 1410 method index: 1772
      new Matrix();
      
      private static var matrixH:Matrix = // method body index: 1410 method index: 1772
      new Matrix();
      
      private static var drawX:int = // method body index: 1410 method index: 1772
      0;
      
      private static var drawZ:int = // method body index: 1410 method index: 1772
      0;
      
      private static var refF:Frame = // method body index: 1410 method index: 1772
      null;
      
      private static var refI:int = // method body index: 1410 method index: 1772
      -1;
      
      private static var dir:Number = // method body index: 1410 method index: 1772
      -1;
      
      public static var wobj:Array = // method body index: 1410 method index: 1772
      null;
      
      public static var wobjZ:Array = // method body index: 1410 method index: 1772
      null;
      
      private static var tgDash:Boolean = // method body index: 1410 method index: 1772
      false;
      
      public var st_s:Number = 0;
      
      public var allowsom:Boolean = true;
      
      public var rn:Boolean = false;
      
      private var facingb4:int = 0;
      
      public var normalAg:ActionGroup;
      
      public var guardAg:ActionGroup;
      
      public var catchAg:ActionGroup;
      
      public var heavyAg:ActionGroup;
      
      public var rideAg:ActionGroup;
      
      public var horseOwner:ObjH = null;
      
      public var ownHorse:ObjH = null;
      
      public var dust:int = 0;
      
      private var nameBm:BitmapData = null;
      
      private var nameBmW2:int = 0;
      
      private var nameBmW:int = 0;
      
      private var nameBmH:int = 0;
      
      private var nameBm_H:BitmapData = null;
      
      private var nameBmW2_H:int = 0;
      
      private var nameBmW_H:int = 0;
      
      private var nameBmH_H:int = 0;
      
      private const rotateC0:int = 1;
      
      private var rotateC:int = 1;
      
      private var rotateCmin:int = -1;
      
      private const ridTurnL:int = 4;
      
      private var ridTurnC:int = 0;
      
      private var AiApproach:Function;
      
      private var AiAttack:Function;
      
      private var noBreakFallC:int = 0;
      
      public var horseLife:int = 0;
      
      public var pollWait:int = 0;
      
      public var rebornTime:int = 0;
      
      public var runstopTime:int = 0;
      
      public var invCwhenDoneRoll:int = 0;
      
      public var invC2whenDoneRoll:int = 0;
      
      public var approachGoPoint:Boolean = false;
      
      public var commanding:int = 0;
      
      public var commandhowmany:int = 0;
      
      public var commandcounter:int = 0;
      
      public var LabelBig:int = 0;
      
      public var half_i:int = 1;
      
      public var gox:int;
      
      public var goz:int;
      
      public var gor:int = 0;
      
      public var gos:int = -1;
      
      public var goAI:int = 0;
      
      public var have_fall_action:Boolean = true;
      
      public var wasHorse:Boolean = false;
      
      public var lhw:Boolean = false;
      
      public var listenAllHuman:Boolean = false;
      
      private var rp:RenderedPic = null;
      
      private var rp_2:RenderedPic = null;
      
      private var nextAgi:int;
      
      private var nextAti:int;
      
      private var nextAi:int;
      
      public var keyP:int = 0;
      
      public var keyS:String = "----------";
      
      public var keyS1:String = "";
      
      public var keyS2:String = "";
      
      public var keyS3:String = "";
      
      public var keyS4:String = "";
      
      public var keyS5:String = "";
      
      public var keyL:Array = // method body index: 1411 method index: 1773
      [-100,-100,-100,-100,-100,-100,-100,-100,-100,-100];
      
      public var pU:Boolean;
      
      public var pD:Boolean;
      
      public var pL:Boolean;
      
      public var pR:Boolean;
      
      private var rPA:Array = null;
      
      private var rPA_2:Array = null;
      
      private var rPAH:Array = null;
      
      private var rPA_2H:Array = null;
      
      private var newHorse:ObjH;
      
      private const defDashAttackVy:Number = -2;
      
      private const diaDiv:Number = 0.7;
      
      private const zDiv:Number = 0.5;
      
      private const zDiaDiv:Number = 0.35;
      
      private const diaDivDash:Number = 0.9;
      
      private const zDivDash:Number = 0.25;
      
      private const zDiaDivDash:Number = 0.225;
      
      private var xx:Number = 0;
      
      private var zz:Number = 0;
      
      private var yy:Number = 0;
      
      private var lastSmokeTime:int = 0;
      
      private var lastDustTime:int = 0;
      
      private var lfooty:int = 0;
      
      private var faceFwdVx:Boolean = false;
      
      private const fall1y:int = -15;
      
      private const fall2y:int = 10;
      
      private const fall3y:int = 35;
      
      private const bfVx:int = 15;
      
      private const bfVy:int = -27;
      
      private const rebThes:int = 40;
      
      private const rebVy:int = -30;
      
      private const rebStun:int = 3;
      
      private const fall6y:int = -20;
      
      private const spin2y:Number = 20;
      
      private var fAgi:int;
      
      private var di:int;
      
      private var hpRate:Number;
      
      private var atiA:Array;
      
      private var aFunc:Function;
      
      private var brkI:int;
      
      private var creI:int;
      
      private var cre:Pt;
      
      private var atgr_i:int;
      
      private var atgr:A_KeyTgr;
      
      private var newObjI:ObjI;
      
      private var newAb:Box;
      
      private var newB:Body;
      
      private var rebornDist:int;
      
      private var rebornNearHero:ObjH;
      
      private var rebornShortestDist:int;
      
      private var rebornCastle:Obj;
      
      private var rebornShortestDist2:int;
      
      private var rebornDist2:int;
      
      private var rebornNearSoldier:ObjH;
      
      private var temptroop:Bt_troop;
      
      private var rod_f:Frame;
      
      private var rod_f_rid:Pt;
      
      private var f_rid:Pt;
      
      private var f_cat:Pt;
      
      private var catAb:Box;
      
      private var catB:Body;
      
      private var f_ite:Pt;
      
      private var iteAb:Box;
      
      private var iteB:Body;
      
      private var cgB:Body;
      
      private var standedO:Obj;
      
      private var idk_con:int;
      
      private var aiki:int;
      
      private var aikl:int;
      
      private var aikc:String;
      
      private var funcs:Array = // method body index: 1411 method index: 1773
      new Array();
      
      public var tg:Obj = null;
      
      public var tgh:Obj = null;
      
      public var tgi:Obj = null;
      
      private var tgdxzA:int;
      
      private var tgdx:int;
      
      private var tgdxA:int;
      
      private var tgdz:int;
      
      private var tgdzA:int;
      
      private var godx:int;
      
      private var godxA:int;
      
      private var godz:int;
      
      private var godzA:int;
      
      private var cmdx:int;
      
      private var cmdxA:int;
      
      private var cmdz:int;
      
      private var cmdzA:int;
      
      private var sameLine:Boolean = false;
      
      private var escTg:Boolean = false;
      
      private var withFriend:Boolean = false;
      
      private var aiAtk:Boolean = false;
      
      private var tgRQ:int = 0;
      
      private var myRQ:int = 0;
      
      private var hasCommander:Boolean = false;
      
      private var inFallAct:Boolean = false;
      
      public function ObjH(param1:String, param2:World, param3:Spt, param4:String = "com", param5:int = -1, param6:int = -1, param7:int = -1)
      {
         // method body index: 1411 method index: 1773
         super(param1,param2,param3,param4,param5,param6,param7);
         this.AssignFunc();
         this.SetSpt(param3);
         this.GenNameBitmap();
      }
      
      override public function SetSpt(param1:Spt) : void
      {
         // method body index: 1412 method index: 1774
         spt = param1;
         this.normalAg = spt.actionGroup[C._nor] as ActionGroup;
         this.guardAg = spt.actionGroup[C._gua] as ActionGroup;
         this.catchAg = spt.actionGroup[C._cat] as ActionGroup;
         this.heavyAg = spt.actionGroup[C._hea] as ActionGroup;
         if(this.heavyAg != null && (this.heavyAg.action[C._basic] as Array)[C._picked_item] == null)
         {
            this.heavyAg = null;
         }
         this.rideAg = spt.actionGroup[C._rid] as ActionGroup;
         sfxHurt = spt.sfxHurt;
         sfxGuard = spt.guardSfx;
         shadowR = spt.shadowR;
         if(spt.renderedPic[app] == null)
         {
            spt.renderedPic[app] = [];
         }
         if(spt.renderedPic_2[app] == null)
         {
            spt.renderedPic_2[app] = [];
         }
         if(spt.renderedPicH[app] == null)
         {
            spt.renderedPicH[app] = [];
         }
         if(spt.renderedPic_2H[app] == null)
         {
            spt.renderedPic_2H[app] = [];
         }
         this.rPA = spt.renderedPic[app];
         this.rPA_2 = spt.renderedPic_2[app];
         this.rPAH = spt.renderedPicH[app];
         this.rPA_2H = spt.renderedPic_2H[app];
         if(spt.id == "shawn" || spt.id == "z_archer01" || spt.id == "z_woman01" || spt.id == "z_dagger01")
         {
            this.AiApproach = this.AiApproachRange;
            this.AiAttack = this.AiAttackRange;
            this.rn = true;
         }
         else
         {
            this.AiApproach = this.AiApproachMelee;
            this.AiAttack = this.AiAttackMelee;
            this.rn = false;
         }
         if((this.normalAg.action[C._hurt] as Array)[C._fall1] == null)
         {
            this.have_fall_action = false;
         }
         else
         {
            this.have_fall_action = true;
         }
         if(param1.type == Spt.HORSE)
         {
            this.wasHorse = true;
            this.horseLife = 3;
            if(Global.battleMode)
            {
               this.horseLife = 2;
            }
         }
         super.SetSpt(param1);
      }
      
      override public function SetApp(param1:String) : void
      {
         // method body index: 1413 method index: 1775
         if(spt.renderedPic[param1] == null)
         {
            spt.renderedPic[param1] = [];
         }
         if(spt.renderedPic_2[param1] == null)
         {
            spt.renderedPic_2[param1] = [];
         }
         if(spt.renderedPicH[param1] == null)
         {
            spt.renderedPicH[param1] = [];
         }
         if(spt.renderedPic_2H[param1] == null)
         {
            spt.renderedPic_2H[param1] = [];
         }
         this.rPA = spt.renderedPic[param1];
         this.rPA_2 = spt.renderedPic_2[param1];
         this.rPAH = spt.renderedPicH[param1];
         this.rPA_2H = spt.renderedPic_2H[param1];
         super.SetApp(param1);
      }
      
      override public function SetLevel(param1:Number, param2:int = 100) : void
      {
         // method body index: 1414 method index: 1776
         if(param1 < 1)
         {
            param1 = 1;
         }
         super.SetLevel(param1);
         Global.CalcObjLevel(this,param1,param2);
         this.GenNameBitmap();
      }
      
      public function TryLoadUpperBody(param1:int) : void
      {
         // method body index: 1415 method index: 1777
         spt.RenderFrame(app,param1,true,f.r);
      }
      
      public function TryLoadLowerBody(param1:int) : void
      {
         // method body index: 1416 method index: 1778
         spt.RenderFrame(app,param1,false,f.r);
      }
      
      final override public function DrawCombinedOnStage() : void
      {
         // method body index: 1417 method index: 1779
         wScale = world.scale;
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         skipDrawF = false;
         if(dieCounter > 150)
         {
            return;
         }
         if(facing == 0 && (x + f.dbx1 > world.sclX2 || x + f.dbx2 < world.sclX))
         {
            skipDrawF = true;
         }
         else if(facing == 1 && (x - f.dbx2 > world.sclX2 || x - f.dbx1 < world.sclX))
         {
            skipDrawF = true;
         }
         else if(z + y + f.dby1 > world.sclY2 || z + y + f.dby2 < world.sclY)
         {
            skipDrawF = true;
         }
         if(skipDrawF)
         {
            if(this.LabelBig == -1 && cloneParent == null)
            {
               this.LabelBig = 40;
            }
         }
         if(stun > 0)
         {
            drawX += world.stunDx;
         }
         if(con >= 0 || World.skipEff == 0 || World.di % 2 == World.drawdig2 && (!isSoldier || y < landY))
         {
            if(rid == null && standOn == null)
            {
               if(G.bm_i < G.bm_len)
               {
                  bm_shadow = G.bm[G.bm_i] as Bitmap;
                  bm_shadow.visible = true;
                  bm_shadow.bitmapData = Global.shadowBm;
                  bm_shadow.rotation = 0;
                  bm_shadow.x = (drawX - halfShadowWidth * 2 * shadowR) * wScale;
                  bm_shadow.y = (drawZ - halfShadowHeight * 2 + landY) * wScale;
                  bm_shadow.scaleX = wScale * 2 * shadowR;
                  bm_shadow.scaleY = wScale * 2;
                  bm_shadow.blendMode = BlendMode.NORMAL;
                  bm_shadow = null;
                  ++G.bm_i;
               }
            }
         }
         if(!skipDrawF && (invC >= 0 && invC2 == 0 || World.dig6 < 3 && g0 >= 0 || ai == C._getup))
         {
            if(f.ULseparate && f.lowAtBottom)
            {
               if(f.ref_2 == null)
               {
                  if(this.rPA_2[fi] == null)
                  {
                     spt.RenderFrameRootXYonly(app,fi,false,f.r);
                  }
                  if(this.rPA_2[fi] != null)
                  {
                     this.rp_2 = this.rPA_2[fi] as RenderedPic;
                     matrix_2.identity();
                     if(f.onGround)
                     {
                        matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY - f.footY * f.r);
                     }
                     else
                     {
                        matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                     }
                     if(o != 0)
                     {
                        matrix_2.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix_2.scale(-f.r1,f.r1);
                     }
                     else
                     {
                        matrix_2.scale(f.r1,f.r1);
                     }
                     matrix_2.translate(drawX,drawZ + y);
                     matrix_2.scale(wScale,wScale);
                     spt.DrawCombinedFrame(app,fi,false,f.r,matrix_2);
                  }
               }
               else if(f.ref_2.ULseparate)
               {
                  refF = f.ref_2;
                  refI = refF.index;
                  if(this.rPA_2[refI] == null)
                  {
                     spt.RenderFrameRootXYonly(app,refI,false,refF.r);
                  }
                  if(this.rPA_2[refI] != null)
                  {
                     this.rp_2 = this.rPA_2[refI] as RenderedPic;
                     if(f.lp3 != null)
                     {
                        lp = f.lp3;
                     }
                     matrix_2.identity();
                     matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                     if(o != 0)
                     {
                        matrix_2.rotate(o * C.pi_180);
                     }
                     if(lp != null)
                     {
                        matrix_2.scale(lp.xScale,lp.yScale);
                        matrix_2.rotate(lp.rotation * C.pi_180);
                        matrix_2.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                     }
                     if(f.onGround)
                     {
                        matrix_2.translate(0,-refF.footY * refF.r);
                     }
                     if(facing == 1)
                     {
                        matrix_2.scale(-refF.r1,refF.r1);
                     }
                     else
                     {
                        matrix_2.scale(refF.r1,refF.r1);
                     }
                     matrix_2.translate(drawX,drawZ + y);
                     matrix_2.scale(wScale,wScale);
                     spt.DrawCombinedFrame(app,refI,false,refF.r,matrix_2);
                  }
               }
            }
            if(f.ref == null)
            {
               if(this.rPA[fi] == null)
               {
                  spt.RenderFrameRootXYonly(app,fi,true,f.r);
               }
               if(this.rPA[fi] != null)
               {
                  this.rp = this.rPA[fi] as RenderedPic;
                  matrix.identity();
                  if(f.onGround)
                  {
                     if(f.ref_2 != null && f.ULseparate)
                     {
                        matrix.translate(-this.rp.rootX,-this.rp.rootY - (f.ref_2 as Frame).footY * f.r);
                     }
                     else
                     {
                        matrix.translate(-this.rp.rootX,-this.rp.rootY - f.footY * f.r);
                     }
                  }
                  else
                  {
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                  }
                  if(o != 0)
                  {
                     matrix.rotate(o * C.pi_180);
                  }
                  if(facing == 1)
                  {
                     matrix.scale(-f.r1,f.r1);
                  }
                  else
                  {
                     matrix.scale(f.r1,f.r1);
                  }
                  matrix.translate(drawX,drawZ + y);
                  matrix.scale(wScale,wScale);
                  spt.DrawCombinedFrame(app,fi,true,f.r,matrix);
               }
            }
            else
            {
               refF = f.ref;
               refI = refF.index;
               if(this.rPA[refI] == null)
               {
                  spt.RenderFrameRootXYonly(app,refI,true,f.r);
               }
               if(this.rPA[refI] != null)
               {
                  if(f.lp1 != null)
                  {
                     lp = f.lp1;
                  }
                  this.rp = this.rPA[refI] as RenderedPic;
                  matrix.identity();
                  matrix.translate(-this.rp.rootX,-this.rp.rootY);
                  if(o != 0)
                  {
                     matrix.rotate(o * C.pi_180);
                  }
                  if(lp != null)
                  {
                     matrix.scale(lp.xScale,lp.yScale);
                     matrix.rotate(lp.rotation * C.pi_180);
                     matrix.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                  }
                  if(f.onGround)
                  {
                     if(f.ref_2 != null && f.ULseparate)
                     {
                        matrix.translate(0,-(f.ref_2 as Frame).footY * refF.r);
                     }
                     else if(f.ULseparate)
                     {
                        matrix.translate(0,-f.footY * refF.r);
                     }
                     else if(!f.ULseparate)
                     {
                        matrix.translate(0,-refF.footY * refF.r);
                     }
                  }
                  if(facing == 1)
                  {
                     matrix.scale(-refF.r1,refF.r1);
                  }
                  else
                  {
                     matrix.scale(refF.r1,refF.r1);
                  }
                  matrix.translate(drawX,drawZ + y);
                  matrix.scale(wScale,wScale);
               }
               spt.DrawCombinedFrame(app,refI,true,f.r,matrix);
            }
            if(f.ULseparate && !f.lowAtBottom)
            {
               if(f.ref_2 == null)
               {
                  if(this.rPA_2[fi] == null)
                  {
                     spt.RenderFrameRootXYonly(app,fi,false,f.r);
                  }
                  if(this.rPA_2[fi] != null)
                  {
                     this.rp_2 = this.rPA_2[fi] as RenderedPic;
                     matrix_2.identity();
                     if(f.onGround)
                     {
                        matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY - f.footY * f.r);
                     }
                     else
                     {
                        matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                     }
                     if(o != 0)
                     {
                        matrix_2.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix_2.scale(-f.r1,f.r1);
                     }
                     else
                     {
                        matrix_2.scale(f.r1,f.r1);
                     }
                     matrix_2.translate(drawX,drawZ + y);
                     matrix_2.scale(wScale,wScale);
                     spt.DrawCombinedFrame(app,fi,false,f.r,matrix_2);
                  }
               }
               else if(f.ref_2.ULseparate)
               {
                  refF = f.ref_2;
                  refI = refF.index;
                  if(this.rPA_2[refI] == null)
                  {
                     spt.RenderFrameRootXYonly(app,refI,false,refF.r);
                     this.rPA = spt.renderedPic[app];
                     this.rPA_2 = spt.renderedPic_2[app];
                  }
                  if(this.rPA_2[refI] != null)
                  {
                     this.rp_2 = this.rPA_2[refI] as RenderedPic;
                     if(f.lp3 != null)
                     {
                        lp = f.lp3;
                     }
                     matrix_2.identity();
                     matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                     if(o != 0)
                     {
                        matrix_2.rotate(o * C.pi_180);
                     }
                     if(lp != null)
                     {
                        matrix_2.scale(lp.xScale,lp.yScale);
                        matrix_2.rotate(lp.rotation * C.pi_180);
                        matrix_2.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                     }
                     if(f.onGround)
                     {
                        matrix_2.translate(0,-refF.footY * refF.r);
                     }
                     if(facing == 1)
                     {
                        matrix_2.scale(-refF.r1,refF.r1);
                     }
                     else
                     {
                        matrix_2.scale(refF.r1,refF.r1);
                     }
                     matrix_2.translate(drawX,drawZ + y);
                     matrix_2.scale(wScale,wScale);
                     spt.DrawCombinedFrame(app,refI,false,refF.r,matrix_2);
                  }
               }
            }
         }
         if(!world.playingDrama)
         {
            this.DrawHpBar();
         }
      }
      
      public function DrawOnStage() : void
      {
         // method body index: 1418 method index: 1780
         wScale = world.scale;
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         skipDrawF = false;
         if(dieCounter > 150)
         {
            return;
         }
         if(facing == 0 && (x + f.dbx1 > world.sclX2 || x + f.dbx2 < world.sclX))
         {
            skipDrawF = true;
         }
         else if(facing == 1 && (x - f.dbx2 > world.sclX2 || x - f.dbx1 < world.sclX))
         {
            skipDrawF = true;
         }
         else if(z + y + f.dby1 > world.sclY2 || z + y + f.dby2 < world.sclY)
         {
            skipDrawF = true;
         }
         if(skipDrawF)
         {
            if(this.LabelBig == -1 && cloneParent == null)
            {
               this.LabelBig = 40;
            }
         }
         if(stun > 0)
         {
            drawX += world.stunDx;
         }
         if(con >= 0 || World.skipEff == 0 || World.di % 2 == World.drawdig2 && (!isSoldier || y < landY))
         {
            if(rid == null && standOn == null)
            {
               if(G.bm_i < G.bm_len)
               {
                  bm_shadow = G.bm[G.bm_i] as Bitmap;
                  bm_shadow.visible = true;
                  bm_shadow.bitmapData = Global.shadowBm;
                  bm_shadow.rotation = 0;
                  bm_shadow.x = (drawX - halfShadowWidth * 2 * shadowR) * wScale;
                  bm_shadow.y = (drawZ - halfShadowHeight * 2 + landY) * wScale;
                  bm_shadow.scaleX = wScale * 2 * shadowR;
                  bm_shadow.scaleY = wScale * 2;
                  bm_shadow.blendMode = BlendMode.NORMAL;
                  bm_shadow = null;
                  ++G.bm_i;
               }
            }
         }
         if(!skipDrawF && (invC >= 0 && invC2 == 0 || World.dig6 < 3 && g0 >= 0 || ai == C._getup))
         {
            this.rp = this.rp_2 = null;
            if(f == null)
            {
               return;
            }
            if(f.ref == null)
            {
               if(this.rPA[fi] == null || (this.rPA[fi] as RenderedPic).bitmap == null)
               {
                  this.TryLoadUpperBody(fi);
                  if(this.rPAH[fi] != null && (this.rPAH[fi] as RenderedPic).bitmap != null)
                  {
                     (this.rPAH[fi] as RenderedPic).bitmap = null;
                  }
               }
               if(this.rPA[fi] != null && (this.rPA[fi] as RenderedPic).bitmap != null)
               {
                  this.rp = this.rPA[fi] as RenderedPic;
                  CB = false;
                  matrix.identity();
                  matrix.scale(G.ren_r,G.ren_r);
                  if(f.onGround)
                  {
                     if(f.ref_2 != null && f.ULseparate)
                     {
                        matrix.translate(-this.rp.rootX,-this.rp.rootY - (f.ref_2 as Frame).footY * f.r);
                     }
                     else
                     {
                        matrix.translate(-this.rp.rootX,-this.rp.rootY - f.footY * f.r);
                     }
                  }
                  else
                  {
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                  }
                  if(o != 0)
                  {
                     matrix.rotate(o * C.pi_180);
                  }
                  if(facing == 1)
                  {
                     matrix.scale(-f.r1,f.r1);
                  }
                  else
                  {
                     matrix.scale(f.r1,f.r1);
                  }
                  matrix.translate(drawX,drawZ + y);
                  matrix.scale(wScale,wScale);
               }
            }
            if(f.ref_2 == null && f.ULseparate)
            {
               if(this.rPA_2[fi] == null || (this.rPA_2[fi] as RenderedPic).bitmap == null)
               {
                  this.TryLoadLowerBody(fi);
                  if(this.rPA_2H[fi] != null && (this.rPA_2H[fi] as RenderedPic).bitmap != null)
                  {
                     (this.rPA_2H[fi] as RenderedPic).bitmap = null;
                  }
               }
               if(this.rPA_2[fi] != null && (this.rPA_2[fi] as RenderedPic).bitmap != null)
               {
                  this.rp_2 = this.rPA_2[fi] as RenderedPic;
                  CB2 = false;
                  matrix_2.identity();
                  matrix_2.scale(G.ren_r,G.ren_r);
                  if(f.onGround)
                  {
                     matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY - f.footY * f.r);
                  }
                  else
                  {
                     matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                  }
                  if(o != 0)
                  {
                     matrix_2.rotate(o * C.pi_180);
                  }
                  if(facing == 1)
                  {
                     matrix_2.scale(-f.r1,f.r1);
                  }
                  else
                  {
                     matrix_2.scale(f.r1,f.r1);
                  }
                  matrix_2.translate(drawX,drawZ + y);
                  matrix_2.scale(wScale,wScale);
               }
            }
            if(f.ref != null)
            {
               refF = f.ref;
               refI = refF.index;
               if(this.rPA[refI] == null || (this.rPA[refI] as RenderedPic).bitmap == null)
               {
                  this.TryLoadUpperBody(refI);
                  if(this.rPAH[refI] != null && (this.rPAH[refI] as RenderedPic).bitmap != null)
                  {
                     (this.rPAH[refI] as RenderedPic).bitmap = null;
                  }
               }
               if(this.rPA[refI] != null && (this.rPA[refI] as RenderedPic).bitmap != null)
               {
                  this.rp = this.rPA[refI] as RenderedPic;
                  if(f.lp1 != null)
                  {
                     lp = f.lp1;
                  }
                  CB = false;
                  matrix.identity();
                  matrix.scale(G.ren_r,G.ren_r);
                  matrix.translate(-this.rp.rootX,-this.rp.rootY);
                  if(o != 0)
                  {
                     matrix.rotate(o * C.pi_180);
                  }
                  if(lp != null)
                  {
                     matrix.scale(lp.xScale,lp.yScale);
                     matrix.rotate(lp.rotation * C.pi_180);
                     matrix.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                  }
                  if(f.onGround)
                  {
                     if(f.ref_2 != null && f.ULseparate)
                     {
                        matrix.translate(0,-(f.ref_2 as Frame).footY * refF.r);
                     }
                     else if(f.ULseparate)
                     {
                        matrix.translate(0,-f.footY * refF.r);
                     }
                     else if(!f.ULseparate)
                     {
                        matrix.translate(0,-refF.footY * refF.r);
                     }
                  }
                  if(facing == 1)
                  {
                     matrix.scale(-refF.r1,refF.r1);
                  }
                  else
                  {
                     matrix.scale(refF.r1,refF.r1);
                  }
                  matrix.translate(drawX,drawZ + y);
                  matrix.scale(wScale,wScale);
               }
            }
            if(f.ref_2 != null && f.ULseparate && f.ref_2.ULseparate)
            {
               refF = f.ref_2;
               refI = refF.index;
               if(this.rPA_2[refI] == null || (this.rPA_2[refI] as RenderedPic).bitmap == null)
               {
                  this.TryLoadLowerBody(refI);
                  if(this.rPA_2H[refI] != null && (this.rPA_2H[refI] as RenderedPic).bitmap != null)
                  {
                     (this.rPA_2H[refI] as RenderedPic).bitmap = null;
                  }
               }
               if(this.rPA_2[refI] != null && (this.rPA_2[refI] as RenderedPic).bitmap != null)
               {
                  this.rp_2 = this.rPA_2[refI] as RenderedPic;
                  if(f.lp3 != null)
                  {
                     lp = f.lp3;
                  }
                  CB2 = false;
                  matrix_2.identity();
                  matrix_2.scale(G.ren_r,G.ren_r);
                  matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                  if(o != 0)
                  {
                     matrix_2.rotate(o * C.pi_180);
                  }
                  if(lp != null)
                  {
                     matrix_2.scale(lp.xScale,lp.yScale);
                     matrix_2.rotate(lp.rotation * C.pi_180);
                     matrix_2.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                  }
                  if(f.onGround)
                  {
                     matrix_2.translate(0,-refF.footY * refF.r);
                  }
                  if(facing == 1)
                  {
                     matrix_2.scale(-refF.r1,refF.r1);
                  }
                  else
                  {
                     matrix_2.scale(refF.r1,refF.r1);
                  }
                  matrix_2.translate(drawX,drawZ + y);
                  matrix_2.scale(wScale,wScale);
               }
            }
            if(f.ULseparate && f.lowAtBottom)
            {
               if(this.rp_2 != null)
               {
                  if(G.bm_i < G.bm_len)
                  {
                     bm_lower = G.bm[G.bm_i] as Bitmap;
                     bm_lower.visible = true;
                     bm_lower.bitmapData = this.rp_2.bitmap;
                     bm_lower.transform.matrix = matrix_2;
                     bm_lower.blendMode = BlendMode.NORMAL;
                     bm_lower.smoothing = true;
                     bm_lower = null;
                     ++G.bm_i;
                  }
               }
            }
            if(this.rp != null)
            {
               if(G.bm_i < G.bm_len)
               {
                  bm_upper = G.bm[G.bm_i] as Bitmap;
                  bm_upper.visible = true;
                  bm_upper.bitmapData = this.rp.bitmap;
                  bm_upper.transform.matrix = matrix;
                  bm_upper.blendMode = BlendMode.NORMAL;
                  bm_upper.smoothing = true;
                  bm_upper = null;
                  ++G.bm_i;
               }
            }
            if(f.ULseparate && !f.lowAtBottom)
            {
               if(this.rp_2 != null)
               {
                  if(G.bm_i < G.bm_len)
                  {
                     bm_lower = G.bm[G.bm_i] as Bitmap;
                     bm_lower.visible = true;
                     bm_lower.bitmapData = this.rp_2.bitmap;
                     bm_lower.transform.matrix = matrix_2;
                     bm_lower.blendMode = BlendMode.NORMAL;
                     bm_lower.smoothing = true;
                     bm_lower = null;
                     ++G.bm_i;
                  }
               }
            }
         }
         if(!world.playingDrama)
         {
            this.DrawHpBar();
         }
      }
      
      public function DrawHpBar() : void
      {
         // method body index: 1419 method index: 1781
         if(this.type == Spt.HORSE || isSoldier && (Global.vsMode || Global.battleMode))
         {
            return;
         }
         if(this.LabelBig >= 0)
         {
            if(dieCounter == 0 || World.dig6 < 3)
            {
               if(this.commanding <= 1 || this.commanding >= 5)
               {
                  bmX = (x - world.sclX) * wScale - G.player_label_w / 2;
                  if(bmX < G.player_label_w * 0.1)
                  {
                     if(bmX < -G.player_label_w * 1.2)
                     {
                        tempj = 8;
                     }
                     else
                     {
                        tempj = 0;
                     }
                     bmX = G.player_label_w * 0.1;
                  }
                  else if(bmX > world.sw - G.player_label_w * 1.1)
                  {
                     if(bmX > world.sw + G.player_label_w * 0.2)
                     {
                        tempj = 16;
                     }
                     else
                     {
                        tempj = 0;
                     }
                     bmX = world.sw - G.player_label_w * 1.1;
                  }
                  else
                  {
                     tempj = 0;
                  }
                  if(tempj == 0)
                  {
                     bmY = (z + y - (ai == C._lie || ai == C._kneel ? spt.defBodyH * 0.75 : (f.onGround ? spt.defBodyH : spt.defBodyH / 2)) - world.sclY) * wScale - G.player_label_h * 1.2;
                  }
                  else
                  {
                     bmY = (drawZ + landY - 160) * wScale;
                  }
                  if(bmY < G.player_label_h * 0.05)
                  {
                     if(tempj == 0 && bmY < -G.player_label_h * 1.5)
                     {
                        tempj = 24;
                     }
                     bmY = G.player_label_h * 0.05;
                  }
                  else if(bmY > world.sh - G.player_label_h * 1.05)
                  {
                     bmY = world.sh - G.player_label_h * 1.05;
                  }
                  matrix_2.identity();
                  if(this.LabelBig > 0)
                  {
                     --this.LabelBig;
                     tempf = Math.sin(this.LabelBig / 20 * 2 * Math.PI + Math.PI * 1.5) * 0.3 + 1.3;
                     if(con >= 0)
                     {
                        tempf *= 1.3;
                     }
                     if(Global.storyMode && (team == 0 && isSoldier || team == 1 && storyO != null && !world.grpForBoss[storyO.grp]))
                     {
                        if(Global.playing_act == 0 && team == 0 && isSoldier && this.LabelBig < 40)
                        {
                           this.LabelBig = 40;
                        }
                        else if(tempj != 0 && this.LabelBig > -2 && this.LabelBig < 40)
                        {
                           this.LabelBig = 40;
                        }
                        else
                        {
                           if(tempj == 0 && this.LabelBig > 60 && ai != C._kneel)
                           {
                              this.LabelBig = 40 + this.LabelBig % 20;
                           }
                           if(this.LabelBig < 10)
                           {
                              tempf = tempf * this.LabelBig / 10;
                           }
                           if(this.LabelBig == 0)
                           {
                              this.LabelBig = -1;
                           }
                        }
                     }
                     if(tempj == 8)
                     {
                        matrix_2.translate(-G.player_label_w / 2,-G.player_label_h / 2);
                        matrix_2.rotate(Math.PI / 2);
                        matrix_2.scale(tempf,tempf);
                        matrix_2.translate(G.player_label_w * 0.55 - (1 - tempf) * G.player_label_h / 2,G.player_label_h / 2);
                     }
                     else if(tempj == 16)
                     {
                        matrix_2.translate(-G.player_label_w / 2,-G.player_label_h / 2);
                        matrix_2.rotate(-Math.PI / 2);
                        matrix_2.scale(tempf,tempf);
                        matrix_2.translate(G.player_label_w * 0.45 + (1 - tempf) * G.player_label_h / 2,G.player_label_h / 2);
                     }
                     else
                     {
                        matrix_2.scale(tempf,tempf);
                        matrix_2.translate((1 - tempf) * G.player_label_w / 2,(1 - tempf) * G.player_label_h);
                     }
                  }
                  else
                  {
                     if(con >= 0)
                     {
                        tempf = 1.2;
                     }
                     else
                     {
                        tempf = 1;
                     }
                     if(tempj == 8)
                     {
                        matrix_2.translate(-G.player_label_w / 2,-G.player_label_h / 2);
                        matrix_2.rotate(Math.PI / 2);
                        matrix_2.scale(tempf,tempf);
                        matrix_2.translate(G.player_label_w * 0.55 - (1 - tempf) * G.player_label_h / 2,G.player_label_h / 2);
                     }
                     else if(tempj == 16)
                     {
                        matrix_2.translate(-G.player_label_w / 2,-G.player_label_h / 2);
                        matrix_2.rotate(-Math.PI / 2);
                        matrix_2.scale(tempf,tempf);
                        matrix_2.translate(G.player_label_w * 0.45 + (1 - tempf) * G.player_label_h / 2,G.player_label_h / 2);
                     }
                     else
                     {
                        matrix_2.scale(tempf,tempf);
                        matrix_2.translate((1 - tempf) * G.player_label_w / 2,(1 - tempf) * G.player_label_h);
                     }
                  }
                  matrix_2.translate(bmX,bmY);
                  if(G.bm_i < G.bm_len)
                  {
                     bm_hpbars = G.bm[G.bm_i] as Bitmap;
                     bm_hpbars.visible = true;
                     bm_hpbars.bitmapData = G.player_label_bmps[tempj + (Global.battleMode ? (bt_team == 0 ? (con >= 0 ? 0 : (ai == C._kneel && ati == C._basic ? 3 : 1)) : (team == 0 ? 7 : 3 + bt_team)) : (team == 0 ? (con >= 0 ? 0 : (ai == C._kneel && ati == C._basic ? 3 : 1)) : (storyO != null && Boolean(world.grpForBoss[storyO.grp]) ? 2 : 4)))] as BitmapData;
                     bm_hpbars.transform.matrix = matrix_2;
                     bm_hpbars.blendMode = BlendMode.NORMAL;
                     bm_hpbars.smoothing = true;
                     if(con >= 0)
                     {
                        World.playerLabel = bm_hpbars;
                     }
                     bm_hpbars = null;
                     ++G.bm_i;
                  }
               }
               if(this.commanding > 1)
               {
                  tempf = Math.sin(this.commandcounter / 20 * 2 * Math.PI + Math.PI * 1.5) * 0.15 + 1.15;
                  if(this.commanding == 5 || this.commanding == 6)
                  {
                     bmX = (G.command_label_x - world.sclX) * wScale - G.command_label_w / 2;
                     bmY = (G.command_label_z - 120 - world.sclY) * wScale - G.command_label_h * 1.2;
                     if(this.commandcounter < 10)
                     {
                        tempf = tempf * this.commandcounter / 10;
                     }
                  }
                  else
                  {
                     bmX = (x - world.sclX) * wScale - G.command_label_w / 2;
                     bmY = (z + y - (f.onGround ? spt.defBodyH : spt.defBodyH / 2) - world.sclY) * wScale - G.command_label_h * 1.2;
                  }
                  if(this.commanding < 5)
                  {
                     if(bmX < G.command_label_w * 0.1)
                     {
                        bmX = G.command_label_w * 0.1;
                     }
                     else if(bmX > world.sw - G.command_label_w * 1.1)
                     {
                        bmX = world.sw - G.command_label_w * 1.1;
                     }
                     if(bmY < G.command_label_h * 0.05)
                     {
                        bmY = G.command_label_h * 0.05;
                     }
                     else if(bmY > world.sh - G.command_label_h * 1.05)
                     {
                        bmY = world.sh - G.command_label_h * 1.05;
                     }
                  }
                  matrix_2.identity();
                  matrix_2.scale(tempf,tempf);
                  matrix_2.translate((1 - tempf) * G.command_label_w / 2,(1 - tempf) * G.command_label_h);
                  matrix_2.translate(bmX,bmY);
                  if(G.bm_i < G.bm_len)
                  {
                     bm_hpbars = G.bm[G.bm_i] as Bitmap;
                     bm_hpbars.visible = true;
                     bm_hpbars.bitmapData = G.command_label_bmps[G.lang_i + (this.commanding == 2 ? 0 : (this.commanding == 3 ? 2 : 4))] as BitmapData;
                     bm_hpbars.transform.matrix = matrix_2;
                     bm_hpbars.blendMode = BlendMode.NORMAL;
                     bm_hpbars.smoothing = true;
                     bm_hpbars = null;
                     ++G.bm_i;
                  }
               }
            }
         }
         if(!isSoldier || con >= 0)
         {
            if(!skipDrawF || World.skipEff == 0 || World.di % 2 == World.drawdig2)
            {
               if(!die)
               {
                  skipDrawBar = false;
                  bmX = (x - world.sclX) * wScale - G.hp_bars_w / 2;
                  bmY = (drawZ + 19 + landY) * wScale;
                  if(bmX < G.hp_bars_w * 0.05)
                  {
                     if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                     {
                        bmX = G.hp_bars_w * 0.05;
                     }
                     else if(bmX < -world.sh)
                     {
                        skipDrawBar = true;
                     }
                     else
                     {
                        bmX = G.hp_bars_w * 0.05;
                     }
                  }
                  else if(bmX > world.sw - G.hp_bars_w * 1.05)
                  {
                     if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                     {
                        bmX = world.sw - G.hp_bars_w * 1.05;
                     }
                     else if(bmX > world.sw + world.sh)
                     {
                        skipDrawBar = true;
                     }
                     else
                     {
                        bmX = world.sw - G.hp_bars_w * 1.05;
                     }
                  }
                  if(bmY < G.hp_bars_h * 1.05)
                  {
                     if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                     {
                        bmY = G.hp_bars_h * 1.05;
                     }
                     else if(bmY < -world.sh * 0.6)
                     {
                        skipDrawBar = true;
                     }
                     else
                     {
                        bmY = G.hp_bars_h * 1.05;
                     }
                  }
                  else if(bmY > world.sh - G.hp_bars_h * 2.55)
                  {
                     if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                     {
                        bmY = world.sh - G.hp_bars_h * 2.55;
                     }
                     else if(bmY > world.sh * 1.6 - G.hp_bars_h * 2.55)
                     {
                        skipDrawBar = true;
                     }
                     else
                     {
                        bmY = world.sh - G.hp_bars_h * 2.55;
                     }
                  }
                  if(!skipDrawBar)
                  {
                     if(G.hp_bars_bmps != null)
                     {
                        matrix_2.identity();
                        matrix_2.translate(bmX,bmY);
                        if(G.bm_i < G.bm_len)
                        {
                           bm_hpbars = G.bm[G.bm_i] as Bitmap;
                           bm_hpbars.visible = true;
                           bm_hpbars.bitmapData = G.hp_bars_bmps[9] as BitmapData;
                           bm_hpbars.transform.matrix = matrix_2;
                           bm_hpbars.blendMode = BlendMode.NORMAL;
                           bm_hpbars.smoothing = true;
                           bm_hpbars = null;
                           ++G.bm_i;
                        }
                        if(G.bm_i < G.bm_len - 1 && hp > 0)
                        {
                           if(hp <= mHpRed)
                           {
                              matrix_2.identity();
                              matrix_2.scale(hp / mHpRed,1);
                              matrix_2.translate(bmX,bmY);
                              bm_hpbars = G.bm[G.bm_i] as Bitmap;
                              bm_hpbars.visible = true;
                              bm_hpbars.bitmapData = G.hp_bars_bmps[hp_add > 0 && Boolean(World.drawdig4) ? 3 : 0] as BitmapData;
                              bm_hpbars.transform.matrix = matrix_2;
                              bm_hpbars.blendMode = BlendMode.NORMAL;
                              bm_hpbars.smoothing = true;
                              bm_hpbars = null;
                              ++G.bm_i;
                           }
                           else
                           {
                              matrix_2.identity();
                              matrix_2.scale(1,1);
                              matrix_2.translate(bmX,bmY);
                              bm_hpbars = G.bm[G.bm_i] as Bitmap;
                              bm_hpbars.visible = true;
                              bm_hpbars.bitmapData = G.hp_bars_bmps[hp <= mHpRed * 2 ? 0 : (hp <= mHpRed * 3 ? 5 : (hp <= mHpRed * 4 ? 6 : 7))] as BitmapData;
                              bm_hpbars.transform.matrix = matrix_2;
                              bm_hpbars.blendMode = BlendMode.NORMAL;
                              bm_hpbars.smoothing = true;
                              bm_hpbars = null;
                              ++G.bm_i;
                              matrix_2.identity();
                              tempf = (hp - Math.floor(hp / mHpRed) * mHpRed) / mHpRed;
                              matrix_2.scale(tempf == 0 ? 1 : tempf,1);
                              matrix_2.translate(bmX,bmY);
                              bm_hpbars = G.bm[G.bm_i] as Bitmap;
                              bm_hpbars.visible = true;
                              bm_hpbars.bitmapData = G.hp_bars_bmps[hp_add > 0 && Boolean(World.drawdig4) ? 3 : (hp <= mHpRed * 2 ? 5 : (hp <= mHpRed * 3 ? 6 : (hp <= mHpRed * 4 ? 7 : 8)))] as BitmapData;
                              bm_hpbars.transform.matrix = matrix_2;
                              bm_hpbars.blendMode = BlendMode.NORMAL;
                              bm_hpbars.smoothing = true;
                              bm_hpbars = null;
                              ++G.bm_i;
                           }
                        }
                        if(G.bm_i < G.bm_len && mp > 0)
                        {
                           matrix_2.identity();
                           matrix_2.scale(mp / mMp,1);
                           matrix_2.translate(bmX,bmY);
                           bm_hpbars = G.bm[G.bm_i] as Bitmap;
                           bm_hpbars.visible = true;
                           bm_hpbars.bitmapData = G.hp_bars_bmps[(mpu > 0 || mp_add > 0) && Boolean(World.drawdig4) ? 4 : 1] as BitmapData;
                           bm_hpbars.transform.matrix = matrix_2;
                           bm_hpbars.blendMode = BlendMode.NORMAL;
                           bm_hpbars.smoothing = true;
                           bm_hpbars = null;
                           ++G.bm_i;
                        }
                        if(G.bm_i < G.bm_len && st > 0)
                        {
                           matrix_2.identity();
                           matrix_2.scale(st / mSt,1);
                           matrix_2.translate(bmX,bmY);
                           bm_hpbars = G.bm[G.bm_i] as Bitmap;
                           bm_hpbars.visible = true;
                           bm_hpbars.bitmapData = G.hp_bars_bmps[2] as BitmapData;
                           bm_hpbars.transform.matrix = matrix_2;
                           bm_hpbars.blendMode = BlendMode.NORMAL;
                           bm_hpbars.smoothing = true;
                           bm_hpbars = null;
                           ++G.bm_i;
                        }
                     }
                     if(this.type == Spt.HUMAN)
                     {
                        if(this.horseLife > 1)
                        {
                           if(G.bm_i < G.bm_len)
                           {
                              bm_hpbars = G.bm[G.bm_i] as Bitmap;
                              bm_hpbars.visible = true;
                              bm_hpbars.bitmapData = G.x_num_bmps[this.horseLife - 1] as BitmapData;
                              bm_hpbars.scaleX = 1;
                              bm_hpbars.scaleY = 1;
                              bm_hpbars.rotation = 0;
                              bm_hpbars.x = bmX + G.hp_bars_w / 2 - (G.x_num_bmps[this.horseLife - 1] as BitmapData).width / 2;
                              bm_hpbars.y = (drawZ + landY + 10) * wScale + G.hp_bars_h * 1.1;
                              bm_hpbars.blendMode = BlendMode.NORMAL;
                              bm_hpbars.smoothing = true;
                              bm_hpbars = null;
                              ++G.bm_i;
                           }
                        }
                        else if(this.bt_troop != null && this.bt_troop.reserved > 0 && bt_troop.troop_type == C._troopType_hero)
                        {
                           if(G.bm_i < G.bm_len)
                           {
                              bm_hpbars = G.bm[G.bm_i] as Bitmap;
                              bm_hpbars.visible = true;
                              bm_hpbars.bitmapData = G.x_num_bmps[this.bt_troop.reserved] as BitmapData;
                              bm_hpbars.scaleX = 1;
                              bm_hpbars.scaleY = 1;
                              bm_hpbars.rotation = 0;
                              bm_hpbars.x = bmX + G.hp_bars_w / 2 - (G.x_num_bmps[this.bt_troop.reserved] as BitmapData).width / 2;
                              bm_hpbars.y = (drawZ + landY + 10) * wScale + G.hp_bars_h * 1.1;
                              bm_hpbars.blendMode = BlendMode.NORMAL;
                              bm_hpbars.smoothing = true;
                              bm_hpbars = null;
                              ++G.bm_i;
                           }
                        }
                     }
                  }
               }
            }
         }
         else if(this.type == Spt.HUMAN && this.horseLife > 1)
         {
            bmX = drawX * wScale - (G.x_num_bmps[this.horseLife - 1] as BitmapData).width / 2;
            bmY = (drawZ + landY + 10) * wScale;
            if(bmX > -G.hp_bars_w && bmY > -G.hp_bars_h && bmX < world.sw && bmY < world.sh)
            {
               if(G.bm_i < G.bm_len)
               {
                  bm_hpbars = G.bm[G.bm_i] as Bitmap;
                  bm_hpbars.visible = true;
                  bm_hpbars.bitmapData = G.x_num_bmps[this.horseLife - 1] as BitmapData;
                  bm_hpbars.scaleX = 1;
                  bm_hpbars.scaleY = 1;
                  bm_hpbars.rotation = 0;
                  bm_hpbars.x = bmX;
                  bm_hpbars.y = bmY;
                  bm_hpbars.blendMode = BlendMode.NORMAL;
                  bm_hpbars.smoothing = true;
                  bm_hpbars = null;
                  ++G.bm_i;
               }
            }
         }
      }
      
      override public function Draw(param1:BitmapData) : void
      {
         // method body index: 1420 method index: 1782
         var _loc2_:* = 0;
         trace("Draw " + spt.id);
         wScale = world.scale;
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         skipDrawF = false;
         if(dieCounter > 150)
         {
            return;
         }
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || x + f.dbx2 < world.sclX)
            {
               skipDrawF = true;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || x - f.dbx1 < world.sclX)
         {
            skipDrawF = true;
         }
         if(stun > 0)
         {
            drawX += world.stunDx;
         }
         if(con >= 0 || World.skipEff == 0 || World.di % 2 == World.drawdig2 && (!isSoldier || y < landY))
         {
            if(rid == null && standOn == null)
            {
               Global.DrawPictureBm(param1,Global.shadowBm,drawX / 2 / shadowR - halfShadowWidth,drawZ / 2 - halfShadowHeight + landY / 2,null,wScale * 2 * shadowR,wScale * 2);
            }
         }
         if(!skipDrawF && (invC >= 0 || World.dig6 < 3 && g0 >= 0))
         {
            if(!(z + y + f.dby1 > world.sclY2 || z + y + f.dby2 < world.sclY))
            {
               this.rp = this.rp_2 = null;
               if(f == null)
               {
                  return;
               }
               if(f.ref == null)
               {
                  if(this.rPA[fi] == null || (this.rPA[fi] as RenderedPic).bitmap == null)
                  {
                     this.TryLoadUpperBody(fi);
                     if(this.rPAH[fi] != null && (this.rPAH[fi] as RenderedPic).bitmap != null)
                     {
                        (this.rPAH[fi] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPA[fi] != null && (this.rPA[fi] as RenderedPic).bitmap != null)
                  {
                     this.rp = this.rPA[fi] as RenderedPic;
                     if(facing == 0 && f.r1 * wScale > 0.999 && f.r1 * wScale < 1.001 && o == 0)
                     {
                        CB = true;
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              CBx = -this.rp.rootX;
                              CBy = -this.rp.rootY - (f.ref_2 as Frame).footY * f.r;
                           }
                           else
                           {
                              CBx = -this.rp.rootX;
                              CBy = -this.rp.rootY - f.footY * f.r;
                           }
                        }
                        else
                        {
                           CBx = -this.rp.rootX;
                           CBy = -this.rp.rootY;
                        }
                        CBx = (CBx * f.r1 + drawX) * wScale;
                        CBy = (CBy * f.r1 + drawZ + y) * wScale;
                     }
                     else
                     {
                        CB = false;
                        matrix.identity();
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              matrix.translate(-this.rp.rootX,-this.rp.rootY - (f.ref_2 as Frame).footY * f.r);
                           }
                           else
                           {
                              matrix.translate(-this.rp.rootX,-this.rp.rootY - f.footY * f.r);
                           }
                        }
                        else
                        {
                           matrix.translate(-this.rp.rootX,-this.rp.rootY);
                        }
                        if(o != 0)
                        {
                           matrix.rotate(o * C.pi_180);
                        }
                        if(facing == 1)
                        {
                           matrix.scale(-f.r1,f.r1);
                        }
                        else
                        {
                           matrix.scale(f.r1,f.r1);
                        }
                        matrix.translate(drawX,drawZ + y);
                        matrix.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ref_2 == null && f.ULseparate)
               {
                  if(this.rPA_2[fi] == null || (this.rPA_2[fi] as RenderedPic).bitmap == null)
                  {
                     this.TryLoadLowerBody(fi);
                     if(this.rPA_2H[fi] != null && (this.rPA_2H[fi] as RenderedPic).bitmap != null)
                     {
                        (this.rPA_2H[fi] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPA_2[fi] != null && (this.rPA_2[fi] as RenderedPic).bitmap != null)
                  {
                     this.rp_2 = this.rPA_2[fi] as RenderedPic;
                     if(facing == 0 && f.r1 * wScale > 0.999 && f.r1 * wScale < 1.001 && o == 0)
                     {
                        CB2 = true;
                        if(f.onGround)
                        {
                           CBx2 = -this.rp_2.rootX;
                           CBy2 = -this.rp_2.rootY - f.footY * f.r;
                        }
                        else
                        {
                           CBx2 = -this.rp_2.rootX;
                           CBy2 = -this.rp_2.rootY;
                        }
                        CBx2 = (CBx2 * f.r1 + drawX) * wScale;
                        CBy2 = (CBy2 * f.r1 + drawZ + y) * wScale;
                     }
                     else
                     {
                        CB2 = false;
                        matrix_2.identity();
                        if(f.onGround)
                        {
                           matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY - f.footY * f.r);
                        }
                        else
                        {
                           matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                        }
                        if(o != 0)
                        {
                           matrix_2.rotate(o * C.pi_180);
                        }
                        if(facing == 1)
                        {
                           matrix_2.scale(-f.r1,f.r1);
                        }
                        else
                        {
                           matrix_2.scale(f.r1,f.r1);
                        }
                        matrix_2.translate(drawX,drawZ + y);
                        matrix_2.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ref != null)
               {
                  refF = f.ref;
                  refI = refF.index;
                  if(this.rPA[refI] == null || (this.rPA[refI] as RenderedPic).bitmap == null)
                  {
                     this.TryLoadUpperBody(refI);
                     if(this.rPAH[refI] != null && (this.rPAH[refI] as RenderedPic).bitmap != null)
                     {
                        (this.rPAH[refI] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPA[refI] != null && (this.rPA[refI] as RenderedPic).bitmap != null)
                  {
                     this.rp = this.rPA[refI] as RenderedPic;
                     if(f.lp1 != null)
                     {
                        lp = f.lp1;
                     }
                     if(facing == 0 && lp != null && lp.rotation == 0 && lp.xScale == 1 && lp.yScale == 1 && refF.r1 * wScale > 0.999 && refF.r1 * wScale < 1.001 && o == 0)
                     {
                        CB = true;
                        CBx = -this.rp.rootX + lp.dpx * refF.r;
                        CBy = -this.rp.rootY + lp.dpy * refF.r;
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              CBy += -(f.ref_2 as Frame).footY * refF.r;
                           }
                           else if(f.ULseparate)
                           {
                              CBy += -f.footY * refF.r;
                           }
                           else if(!f.ULseparate)
                           {
                              CBy += -refF.footY * refF.r;
                           }
                        }
                        CBx *= refF.r1;
                        CBy *= refF.r1;
                        CBx += drawX;
                        CBy += drawZ + y;
                        CBx *= wScale;
                        CBy *= wScale;
                     }
                     else
                     {
                        CB = false;
                        matrix.identity();
                        matrix.translate(-this.rp.rootX,-this.rp.rootY);
                        if(o != 0)
                        {
                           matrix.rotate(o * C.pi_180);
                        }
                        if(lp != null)
                        {
                           matrix.scale(lp.xScale,lp.yScale);
                           matrix.rotate(lp.rotation * C.pi_180);
                           matrix.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                        }
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              matrix.translate(0,-(f.ref_2 as Frame).footY * refF.r);
                           }
                           else if(f.ULseparate)
                           {
                              matrix.translate(0,-f.footY * refF.r);
                           }
                           else if(!f.ULseparate)
                           {
                              matrix.translate(0,-refF.footY * refF.r);
                           }
                        }
                        if(facing == 1)
                        {
                           matrix.scale(-refF.r1,refF.r1);
                        }
                        else
                        {
                           matrix.scale(refF.r1,refF.r1);
                        }
                        matrix.translate(drawX,drawZ + y);
                        matrix.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ref_2 != null && f.ULseparate && f.ref_2.ULseparate)
               {
                  refF = f.ref_2;
                  refI = refF.index;
                  if(f.upLimbs != null)
                  {
                     _loc2_ = int(f.upLimbs.length - 1);
                     while(_loc2_ >= 0)
                     {
                        if(!Limb.LimbIsUpperBody(f.upLimbs[_loc2_]))
                        {
                           f.upLimbs.splice(_loc2_,1);
                        }
                        _loc2_--;
                     }
                  }
                  if(this.rPA_2[refI] == null || (this.rPA_2[refI] as RenderedPic).bitmap == null)
                  {
                     this.TryLoadLowerBody(refI);
                     if(this.rPA_2H[refI] != null && (this.rPA_2H[refI] as RenderedPic).bitmap != null)
                     {
                        (this.rPA_2H[refI] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPA_2[refI] != null && (this.rPA_2[refI] as RenderedPic).bitmap != null)
                  {
                     this.rp_2 = this.rPA_2[refI] as RenderedPic;
                     if(f.lp3 != null)
                     {
                        lp = f.lp3;
                     }
                     if(facing == 0 && lp != null && lp.rotation == 0 && lp.xScale == 1 && lp.yScale == 1 && refF.r1 * wScale > 0.999 && refF.r1 * wScale < 1.001 && o == 0)
                     {
                        CB2 = true;
                        CBx2 = -this.rp_2.rootX + lp.dpx * refF.r;
                        CBy2 = -this.rp_2.rootY + lp.dpy * refF.r;
                        if(f.onGround)
                        {
                           CBy2 += -refF.footY * refF.r;
                        }
                        CBx2 *= refF.r1;
                        CBy2 *= refF.r1;
                        CBx2 += drawX;
                        CBy2 += drawZ + y;
                        CBx2 *= wScale;
                        CBy2 *= wScale;
                     }
                     else
                     {
                        CB2 = false;
                        matrix_2.identity();
                        matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                        if(o != 0)
                        {
                           matrix_2.rotate(o * C.pi_180);
                        }
                        if(lp != null)
                        {
                           matrix_2.scale(lp.xScale,lp.yScale);
                           matrix_2.rotate(lp.rotation * C.pi_180);
                           matrix_2.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                        }
                        if(f.onGround)
                        {
                           matrix_2.translate(0,-refF.footY * refF.r);
                        }
                        if(facing == 1)
                        {
                           matrix_2.scale(-refF.r1,refF.r1);
                        }
                        else
                        {
                           matrix_2.scale(refF.r1,refF.r1);
                        }
                        matrix_2.translate(drawX,drawZ + y);
                        matrix_2.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ULseparate && f.lowAtBottom)
               {
                  if(this.rp_2 != null)
                  {
                     if(CB2)
                     {
                        param1.copyPixels(this.rp_2.bitmap,new Rectangle(0,0,this.rp_2.bitmap.width,this.rp_2.bitmap.height),new Point(CBx2,CBy2),null,null,true);
                     }
                     else
                     {
                        param1.draw(this.rp_2.bitmap,matrix_2,null,null,null,false);
                     }
                  }
               }
               if(this.rp != null)
               {
                  if(CB)
                  {
                     param1.copyPixels(this.rp.bitmap,new Rectangle(0,0,this.rp.bitmap.width,this.rp.bitmap.height),new Point(CBx,CBy),null,null,true);
                  }
                  else
                  {
                     param1.draw(this.rp.bitmap,matrix,null,null,null,false);
                  }
               }
               if(f.ULseparate && !f.lowAtBottom)
               {
                  if(this.rp_2 != null)
                  {
                     if(CB2)
                     {
                        param1.copyPixels(this.rp_2.bitmap,new Rectangle(0,0,this.rp_2.bitmap.width,this.rp_2.bitmap.height),new Point(CBx2,CBy2),null,null,true);
                     }
                     else
                     {
                        param1.draw(this.rp_2.bitmap,matrix_2,null,null,null,false);
                     }
                  }
               }
            }
         }
         if(world.drch == this)
         {
            this.DrawBoxes(param1);
         }
      }
      
      override public function DrawH(param1:BitmapData) : void
      {
         // method body index: 1421 method index: 1783
         trace("DrawH " + spt.id);
         wScale = world.scale;
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         skipDrawF = false;
         if(dieCounter > 150)
         {
            return;
         }
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || x + f.dbx2 < world.sclX)
            {
               skipDrawF = true;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || x - f.dbx1 < world.sclX)
         {
            skipDrawF = true;
         }
         if(stun > 0)
         {
            drawX += world.stunDx;
         }
         if(con >= 0 || World.skipEff == 0 || World.di % 2 == World.drawdig2 && (!isSoldier || y < landY))
         {
            if(rid == null && standOn == null)
            {
               Global.DrawPictureBm(param1,Global.shadowBmH,(drawX / 2 / shadowR - halfShadowWidth) / 2,(drawZ / 2 - halfShadowHeight + landY / 2) / 2,null,wScale * 2 * shadowR,wScale * 2);
            }
         }
         if(!skipDrawF && (invC >= 0 || World.dig6 < 3 && g0 >= 0))
         {
            if(!(z + y + f.dby1 > world.sclY2 || z + y + f.dby2 < world.sclY))
            {
               this.rp = this.rp_2 = null;
               if(f == null)
               {
                  return;
               }
               if(f.ref == null)
               {
                  if(this.rPAH[fi] == null || (this.rPAH[fi] as RenderedPic).bitmap == null)
                  {
                     if(this.rPA[fi] == null || (this.rPA[fi] as RenderedPic).bitmap == null)
                     {
                        this.TryLoadUpperBody(fi);
                     }
                     if(this.rPA[fi] != null && (this.rPA[fi] as RenderedPic).bitmap != null)
                     {
                        this.rPAH[fi] = new RenderedPic();
                        (this.rPAH[fi] as RenderedPic).rootX = (this.rPA[fi] as RenderedPic).rootX / 2;
                        (this.rPAH[fi] as RenderedPic).rootY = (this.rPA[fi] as RenderedPic).rootY / 2;
                        (this.rPAH[fi] as RenderedPic).bitmap = new BitmapData(Math.ceil((this.rPA[fi] as RenderedPic).bitmap.width / 2),Math.ceil((this.rPA[fi] as RenderedPic).bitmap.height / 2),true,0);
                        matrixH.identity();
                        matrixH.scale(0.5,0.5);
                        (this.rPAH[fi] as RenderedPic).bitmap.draw((this.rPA[fi] as RenderedPic).bitmap,matrixH,null,null,null,true);
                        (this.rPA[fi] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPAH[fi] != null && (this.rPAH[fi] as RenderedPic).bitmap != null)
                  {
                     this.rp = this.rPAH[fi] as RenderedPic;
                     if(facing == 0 && f.r1 * wScale > 0.999 && f.r1 * wScale < 1.001 && o == 0)
                     {
                        CB = true;
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              CBx = -this.rp.rootX;
                              CBy = -this.rp.rootY - (f.ref_2 as Frame).footY * f.r / 2;
                           }
                           else
                           {
                              CBx = -this.rp.rootX;
                              CBy = -this.rp.rootY - f.footY * f.r / 2;
                           }
                        }
                        else
                        {
                           CBx = -this.rp.rootX;
                           CBy = -this.rp.rootY;
                        }
                        CBx = (CBx * f.r1 + drawX / 2) * wScale;
                        CBy = (CBy * f.r1 + (drawZ + y) / 2) * wScale;
                     }
                     else
                     {
                        CB = false;
                        matrix.identity();
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              matrix.translate(-this.rp.rootX,-this.rp.rootY - (f.ref_2 as Frame).footY * f.r / 2);
                           }
                           else
                           {
                              matrix.translate(-this.rp.rootX,-this.rp.rootY - f.footY * f.r / 2);
                           }
                        }
                        else
                        {
                           matrix.translate(-this.rp.rootX,-this.rp.rootY);
                        }
                        if(o != 0)
                        {
                           matrix.rotate(o * C.pi_180);
                        }
                        if(facing == 1)
                        {
                           matrix.scale(-f.r1,f.r1);
                        }
                        else
                        {
                           matrix.scale(f.r1,f.r1);
                        }
                        matrix.translate(drawX / 2,(drawZ + y) / 2);
                        matrix.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ref_2 == null && f.ULseparate)
               {
                  if(this.rPA_2H[fi] == null || (this.rPA_2H[fi] as RenderedPic).bitmap == null)
                  {
                     if(this.rPA_2[fi] == null || (this.rPA_2[fi] as RenderedPic).bitmap == null)
                     {
                        this.TryLoadLowerBody(fi);
                     }
                     if(this.rPA_2[fi] != null && (this.rPA_2[fi] as RenderedPic).bitmap != null)
                     {
                        this.rPA_2H[fi] = new RenderedPic();
                        (this.rPA_2H[fi] as RenderedPic).rootX = (this.rPA_2[fi] as RenderedPic).rootX / 2;
                        (this.rPA_2H[fi] as RenderedPic).rootY = (this.rPA_2[fi] as RenderedPic).rootY / 2;
                        (this.rPA_2H[fi] as RenderedPic).bitmap = new BitmapData(Math.ceil((this.rPA_2[fi] as RenderedPic).bitmap.width / 2),Math.ceil((this.rPA_2[fi] as RenderedPic).bitmap.height / 2),true,0);
                        matrixH.identity();
                        matrixH.scale(0.5,0.5);
                        (this.rPA_2H[fi] as RenderedPic).bitmap.draw((this.rPA_2[fi] as RenderedPic).bitmap,matrixH,null,null,null,true);
                        (this.rPA_2[fi] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPA_2H[fi] != null && (this.rPA_2H[fi] as RenderedPic).bitmap != null)
                  {
                     this.rp_2 = this.rPA_2H[fi] as RenderedPic;
                     if(facing == 0 && f.r1 * wScale > 0.999 && f.r1 * wScale < 1.001 && o == 0)
                     {
                        CB2 = true;
                        if(f.onGround)
                        {
                           CBx2 = -this.rp_2.rootX;
                           CBy2 = -this.rp_2.rootY - f.footY * f.r / 2;
                        }
                        else
                        {
                           CBx2 = -this.rp_2.rootX;
                           CBy2 = -this.rp_2.rootY;
                        }
                        CBx2 = (CBx2 * f.r1 + drawX / 2) * wScale;
                        CBy2 = (CBy2 * f.r1 + (drawZ + y) / 2) * wScale;
                     }
                     else
                     {
                        CB2 = false;
                        matrix_2.identity();
                        if(f.onGround)
                        {
                           matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY - f.footY * f.r / 2);
                        }
                        else
                        {
                           matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                        }
                        if(o != 0)
                        {
                           matrix_2.rotate(o * C.pi_180);
                        }
                        if(facing == 1)
                        {
                           matrix_2.scale(-f.r1,f.r1);
                        }
                        else
                        {
                           matrix_2.scale(f.r1,f.r1);
                        }
                        matrix_2.translate(drawX / 2,(drawZ + y) / 2);
                        matrix_2.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ref != null)
               {
                  refF = f.ref;
                  refI = refF.index;
                  if(this.rPAH[refI] == null || (this.rPAH[refI] as RenderedPic).bitmap == null)
                  {
                     if(this.rPA[refI] == null || (this.rPA[refI] as RenderedPic).bitmap == null)
                     {
                        this.TryLoadUpperBody(refI);
                     }
                     if(this.rPA[refI] != null && (this.rPA[refI] as RenderedPic).bitmap != null)
                     {
                        this.rPAH[refI] = new RenderedPic();
                        (this.rPAH[refI] as RenderedPic).rootX = (this.rPA[refI] as RenderedPic).rootX / 2;
                        (this.rPAH[refI] as RenderedPic).rootY = (this.rPA[refI] as RenderedPic).rootY / 2;
                        (this.rPAH[refI] as RenderedPic).bitmap = new BitmapData(Math.ceil((this.rPA[refI] as RenderedPic).bitmap.width / 2),Math.ceil((this.rPA[refI] as RenderedPic).bitmap.height / 2),true,0);
                        matrixH.identity();
                        matrixH.scale(0.5,0.5);
                        (this.rPAH[refI] as RenderedPic).bitmap.draw((this.rPA[refI] as RenderedPic).bitmap,matrixH,null,null,null,true);
                        (this.rPA[refI] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPAH[refI] != null && (this.rPAH[refI] as RenderedPic).bitmap != null)
                  {
                     this.rp = this.rPAH[refI] as RenderedPic;
                     if(f.lp1 != null)
                     {
                        lp = f.lp1;
                     }
                     if(facing == 0 && lp != null && lp.rotation == 0 && lp.xScale == 1 && lp.yScale == 1 && refF.r1 * wScale > 0.999 && refF.r1 * wScale < 1.001 && o == 0)
                     {
                        CB = true;
                        CBx = -this.rp.rootX + lp.dpx * refF.r / 2;
                        CBy = -this.rp.rootY + lp.dpy * refF.r / 2;
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              CBy += -(f.ref_2 as Frame).footY * refF.r / 2;
                           }
                           else if(f.ULseparate)
                           {
                              CBy += -f.footY * refF.r / 2;
                           }
                           else if(!f.ULseparate)
                           {
                              CBy += -refF.footY * refF.r / 2;
                           }
                        }
                        CBx *= refF.r1;
                        CBy *= refF.r1;
                        CBx += drawX / 2;
                        CBy += (drawZ + y) / 2;
                        CBx *= wScale;
                        CBy *= wScale;
                     }
                     else
                     {
                        CB = false;
                        matrix.identity();
                        matrix.translate(-this.rp.rootX,-this.rp.rootY);
                        if(o != 0)
                        {
                           matrix.rotate(o * C.pi_180);
                        }
                        if(lp != null)
                        {
                           matrix.scale(lp.xScale,lp.yScale);
                           matrix.rotate(lp.rotation * C.pi_180);
                           matrix.translate(lp.dpx * refF.r / 2,lp.dpy * refF.r / 2);
                        }
                        if(f.onGround)
                        {
                           if(f.ref_2 != null && f.ULseparate)
                           {
                              matrix.translate(0,-(f.ref_2 as Frame).footY * refF.r / 2);
                           }
                           else if(f.ULseparate)
                           {
                              matrix.translate(0,-f.footY * refF.r / 2);
                           }
                           else if(!f.ULseparate)
                           {
                              matrix.translate(0,-refF.footY * refF.r / 2);
                           }
                        }
                        if(facing == 1)
                        {
                           matrix.scale(-refF.r1,refF.r1);
                        }
                        else
                        {
                           matrix.scale(refF.r1,refF.r1);
                        }
                        matrix.translate(drawX / 2,(drawZ + y) / 2);
                        matrix.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ref_2 != null && f.ULseparate && f.ref_2.ULseparate)
               {
                  refF = f.ref_2;
                  refI = refF.index;
                  if(this.rPA_2H[refI] == null || (this.rPA_2H[refI] as RenderedPic).bitmap == null)
                  {
                     if(this.rPA_2[refI] == null || (this.rPA_2[refI] as RenderedPic).bitmap == null)
                     {
                        this.TryLoadLowerBody(refI);
                     }
                     if(this.rPA_2[refI] != null && (this.rPA_2[refI] as RenderedPic).bitmap != null)
                     {
                        this.rPA_2H[refI] = new RenderedPic();
                        (this.rPA_2H[refI] as RenderedPic).rootX = (this.rPA_2[refI] as RenderedPic).rootX / 2;
                        (this.rPA_2H[refI] as RenderedPic).rootY = (this.rPA_2[refI] as RenderedPic).rootY / 2;
                        (this.rPA_2H[refI] as RenderedPic).bitmap = new BitmapData(Math.ceil((this.rPA_2[refI] as RenderedPic).bitmap.width / 2),Math.ceil((this.rPA_2[refI] as RenderedPic).bitmap.height / 2),true,0);
                        matrixH.identity();
                        matrixH.scale(0.5,0.5);
                        (this.rPA_2H[refI] as RenderedPic).bitmap.draw((this.rPA_2[refI] as RenderedPic).bitmap,matrixH,null,null,null,true);
                        (this.rPA_2[refI] as RenderedPic).bitmap = null;
                     }
                  }
                  if(this.rPA_2H[refI] != null && (this.rPA_2H[refI] as RenderedPic).bitmap != null)
                  {
                     this.rp_2 = this.rPA_2H[refI] as RenderedPic;
                     if(f.lp3 != null)
                     {
                        lp = f.lp3;
                     }
                     if(facing == 0 && lp != null && lp.rotation == 0 && lp.xScale == 1 && lp.yScale == 1 && refF.r1 * wScale > 0.999 && refF.r1 * wScale < 1.001 && o == 0)
                     {
                        CB2 = true;
                        CBx2 = -this.rp_2.rootX + lp.dpx * refF.r / 2;
                        CBy2 = -this.rp_2.rootY + lp.dpy * refF.r / 2;
                        if(f.onGround)
                        {
                           CBy2 += -refF.footY * refF.r / 2;
                        }
                        CBx2 *= refF.r1;
                        CBy2 *= refF.r1;
                        CBx2 += drawX / 2;
                        CBy2 += (drawZ + y) / 2;
                        CBx2 *= wScale;
                        CBy2 *= wScale;
                     }
                     else
                     {
                        CB2 = false;
                        matrix_2.identity();
                        matrix_2.translate(-this.rp_2.rootX,-this.rp_2.rootY);
                        if(o != 0)
                        {
                           matrix_2.rotate(o * C.pi_180);
                        }
                        if(lp != null)
                        {
                           matrix_2.scale(lp.xScale,lp.yScale);
                           matrix_2.rotate(lp.rotation * C.pi_180);
                           matrix_2.translate(lp.dpx * refF.r / 2,lp.dpy * refF.r / 2);
                        }
                        if(f.onGround)
                        {
                           matrix_2.translate(0,-refF.footY * refF.r / 2);
                        }
                        if(facing == 1)
                        {
                           matrix_2.scale(-refF.r1,refF.r1);
                        }
                        else
                        {
                           matrix_2.scale(refF.r1,refF.r1);
                        }
                        matrix_2.translate(drawX / 2,(drawZ + y) / 2);
                        matrix_2.scale(wScale,wScale);
                     }
                  }
               }
               if(f.ULseparate && f.lowAtBottom)
               {
                  if(this.rp_2 != null)
                  {
                     if(CB2)
                     {
                        param1.copyPixels(this.rp_2.bitmap,new Rectangle(0,0,this.rp_2.bitmap.width,this.rp_2.bitmap.height),new Point(CBx2,CBy2),null,null,true);
                     }
                     else
                     {
                        param1.draw(this.rp_2.bitmap,matrix_2,null,null,null,false);
                     }
                  }
               }
               if(this.rp != null)
               {
                  if(CB)
                  {
                     param1.copyPixels(this.rp.bitmap,new Rectangle(0,0,this.rp.bitmap.width,this.rp.bitmap.height),new Point(CBx,CBy),null,null,true);
                  }
                  else if(f.ref == null && f.r1 == 1 || f.ref != null && f.ref.r1 == 1)
                  {
                     param1.draw(this.rp.bitmap,matrix,null,null,null,true);
                  }
                  else
                  {
                     param1.draw(this.rp.bitmap,matrix,null,null,null,false);
                  }
               }
               if(f.ULseparate && !f.lowAtBottom)
               {
                  if(this.rp_2 != null)
                  {
                     if(CB2)
                     {
                        param1.copyPixels(this.rp_2.bitmap,new Rectangle(0,0,this.rp_2.bitmap.width,this.rp_2.bitmap.height),new Point(CBx2,CBy2),null,null,true);
                     }
                     else
                     {
                        param1.draw(this.rp_2.bitmap,matrix_2,null,null,null,false);
                     }
                  }
               }
            }
         }
         if(!skipDrawF || World.skipEff == 0 || World.di % 2 == World.drawdig2)
         {
            if(this.nameBm != null && !die)
            {
               skipDrawBar = false;
               bmX = (x - world.sclX) * wScale;
               bmY = (drawZ + 19 + landY) * wScale;
               if(bmX < 35)
               {
                  if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                  {
                     bmX = 35;
                  }
                  else if(bmX < -535)
                  {
                     skipDrawBar = true;
                  }
                  else
                  {
                     bmX = 35;
                  }
               }
               else if(bmX > 925)
               {
                  if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                  {
                     bmX = 925;
                  }
                  else if(bmX > 1495)
                  {
                     skipDrawBar = true;
                  }
                  else
                  {
                     bmX = 925;
                  }
               }
               if(bmY < 15)
               {
                  if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                  {
                     bmY = 15;
                  }
                  else if(bmY < -300)
                  {
                     skipDrawBar = true;
                  }
                  else
                  {
                     bmY = 15;
                  }
               }
               else if(bmY > 495)
               {
                  if(con >= 0 || Global.storyMode && team == 0 && !isSoldier)
                  {
                     bmY = 495;
                  }
                  else if(bmY > 810)
                  {
                     skipDrawBar = true;
                  }
                  else
                  {
                     bmY = 495;
                  }
               }
               bmX /= 2;
               bmY /= 2;
               if(!skipDrawBar)
               {
                  Global.DrawPictureBm(param1,this.nameBm_H,bmX - this.nameBmW2_H,bmY);
                  if(!isSoldier || con >= 0)
                  {
                     if(mpu > 0 || mp_add > 0)
                     {
                        if(World.drawdig4 < 3)
                        {
                           tempRect.x = bmX + 19 - 38;
                           tempRect.y = bmY + 3;
                           tempRect.width = 38;
                           tempRect.height = 2;
                           if(World.drawdig4 == 1)
                           {
                              param1.fillRect(tempRect,16777215);
                           }
                           else
                           {
                              param1.fillRect(tempRect,9613567);
                           }
                        }
                     }
                     if(mp < mMp)
                     {
                        tempW = 38 - 38 * mp / mMp;
                        tempRect.x = bmX + 19 - tempW;
                        tempRect.y = bmY + 3;
                        tempRect.width = tempW;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,67);
                     }
                     if(hp_add > 0)
                     {
                        if(World.drawdig4 < 3)
                        {
                           tempRect.x = bmX + 19 - 38;
                           tempRect.y = bmY + 0;
                           tempRect.width = 38;
                           tempRect.height = 2;
                           if(World.drawdig4 == 1)
                           {
                              param1.fillRect(tempRect,16777215);
                           }
                           else
                           {
                              param1.fillRect(tempRect,16742263);
                           }
                        }
                     }
                     if(hp < mHp)
                     {
                        tempW = 38 - 38 * hp / mHp;
                        tempRect.x = bmX + 19 - tempW;
                        tempRect.y = bmY + 0;
                        tempRect.width = tempW;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,3866624);
                     }
                     if(st < mSt)
                     {
                        tempW = 38 - 38 * (st - 50) / (mSt - 50);
                        if(tempW > 38)
                        {
                           tempW = 38;
                        }
                        tempRect.x = bmX + 19 - tempW;
                        tempRect.y = bmY + 6;
                        tempRect.width = tempW;
                        tempRect.height = 1;
                        param1.fillRect(tempRect,4605474);
                     }
                  }
               }
            }
         }
      }
      
      private function DrawBoxes(param1:BitmapData) : void
      {
         // method body index: 1422 method index: 1784
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Body = null;
         var _loc10_:Box = null;
         _loc2_ = 0;
         while(_loc2_ < f.body.length)
         {
            _loc9_ = f.body[_loc2_] as Body;
            if(facing == 0)
            {
               _loc3_ = ix + _loc9_.x1;
               _loc4_ = ix + _loc9_.x2;
            }
            else
            {
               _loc3_ = ix - _loc9_.x2;
               _loc4_ = ix - _loc9_.x1;
            }
            _loc5_ = iy + _loc9_.y1;
            _loc6_ = iy + _loc9_.y2;
            _loc7_ = iz + _loc9_.z1;
            _loc8_ = iz + _loc9_.z2;
            Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc5_ - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc6_ - _loc5_) * wScale,0,3,153,0.5,[255],[0.3]);
            Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc9_.z1 - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc9_.z2 - _loc9_.z1) * wScale,0,0,153,0.5,[255],[0.2]);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < f.attack.length)
         {
            _loc10_ = f.attack[_loc2_] as Box;
            if(facing == 0)
            {
               _loc3_ = ix + _loc10_.x1;
               _loc4_ = ix + _loc10_.x2;
            }
            else
            {
               _loc3_ = ix - _loc10_.x2;
               _loc4_ = ix - _loc10_.x1;
            }
            _loc5_ = iy + _loc10_.y1;
            _loc6_ = iy + _loc10_.y2;
            _loc7_ = iz + _loc10_.z1;
            _loc8_ = iz + _loc10_.z2;
            Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc5_ - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc6_ - _loc5_) * wScale,0,3,10027008,0.5,[16711680],[0.3]);
            if(_loc9_ != null)
            {
               Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc9_.z1 - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc9_.z2 - _loc9_.z1) * wScale,0,0,10027008,0.5,[16711680],[0.2]);
            }
            _loc2_++;
         }
         if(facing == 0)
         {
            _loc3_ = ix + f.bx1;
            _loc4_ = ix + f.bx2;
         }
         else
         {
            _loc3_ = ix - f.bx2;
            _loc4_ = ix - f.bx1;
         }
         _loc5_ = iy + f.by1;
         _loc6_ = iy + f.by2;
         _loc7_ = iz + f.bz1;
         _loc8_ = iz + f.bz2;
         Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc5_ - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc6_ - _loc5_) * wScale,0,1,16777215,0.5,[0],[0]);
         Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + f.bz1 - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(f.bz2 - f.bz1) * wScale,0,1,16777215,0.5,[0],[0]);
         Global.DrawRoundedRectangle(param1,(this.b - world.sclX) * wScale,(iz + by1 - world.sclY) * wScale,(bx2 - this.b) * wScale,(by2 - by1) * wScale,0,1,65280,0.5,[0],[0]);
         Global.DrawRoundedRectangle(param1,(this.b - world.sclX) * wScale,(bz1 - world.sclY) * wScale,(bx2 - this.b) * wScale,(bz2 - bz1) * wScale,0,1,65280,0.5,[0],[0]);
      }
      
      public function GenNameBitmap() : void
      {
         // method body index: 1423 method index: 1785
      }
      
      public function StoryObjReborn(param1:Boolean) : void
      {
         // method body index: 1424 method index: 1786
         this.Reset();
         recy = false;
         deleted = false;
         if(storyO.toHire)
         {
            team = 0;
            aTeam = 1;
            outerBound = false;
         }
         else
         {
            team = 1;
            aTeam = team;
            outerBound = true;
            if(spt.isSoldier)
            {
               if(diff == 3)
               {
                  classlevel = -1000;
               }
               else if(diff == 2)
               {
                  classlevel = -40;
               }
               else
               {
                  classlevel = -5;
               }
            }
            else
            {
               classlevel = 0;
            }
         }
         con = -1;
         cid = -1;
         if(storyO.toHire)
         {
            facing = storyO.facing;
            ix = x = storyO.x > 0 ? world.left + storyO.x : world.right + storyO.x;
            if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
            {
               ix = x = world.sclX + storyO.x;
            }
         }
         else if(storyO.facing == -99)
         {
            if(Global.r[Global.rp++ % 5000] as Number < 0.5)
            {
               facing = 0;
               ix = x = world.left - 350;
            }
            else
            {
               facing = 1;
               ix = x = world.right + 350;
            }
         }
         else
         {
            facing = storyO.facing;
            if(param1 && storyO.x1 != 0)
            {
               ix = x = storyO.x1 > 0 ? world.left + storyO.x1 - 350 : world.right + storyO.x1 + 350;
            }
            else
            {
               ix = x = storyO.x > 0 ? world.left + storyO.x - 350 : world.right + storyO.x + 350;
            }
         }
         if(storyO.zr == 0 && storyO.z == 0)
         {
            iz = z = storyO.z == 0 ? (Global.r[Global.rp++ % 5000] as Number) * (world.bg.botY2 - world.bg.topY2 - 400) + world.bg.topY2 + 200 : storyO.z;
         }
         else
         {
            iz = z = storyO.z + (Global.r[Global.rp++ % 5000] as Number) * storyO.zr;
            if(z < world.bg.topY2)
            {
               iz = z = world.bg.topY2;
            }
            if(z > world.bg.botY2)
            {
               iz = z = world.bg.botY2;
            }
         }
         if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
         {
            if(x > world.sclX2 + 4000 && !param1)
            {
               x = ix = world.sclX2 + 4000;
            }
            else if(x > world.sclX2 + 10000)
            {
               x = ix = world.sclX2 + 10000;
            }
         }
         iy = y = storyO.y;
         vx = vy = vz = 0;
         displayName = "";
         world.objHash[id] = this;
         this.mHpRed = this.mHp = spt.mHp;
         if(world.grpForBoss[storyO.grp])
         {
            if(diff <= 1)
            {
               this.mHpRed = this.mHp = this.mHp * 1.33;
            }
         }
         hp = this.mHp;
         mp = this.mMp;
         st = this.mSt;
         ml = null;
         o = 0;
         this.LabelBig = 100;
         if(storyO.toHire)
         {
            invC = -120;
            SetA(C._nor,C._basic,C._kneel);
            this.LabelBig = 52800;
            this.horseLife = storyO.times;
            if(Global.diff == 0)
            {
            }
            if(!spt.isSoldier)
            {
               if(this.horseLife > 2)
               {
                  displayName = (storyO.n == null ? spt.name : storyO.n) + " x " + this.horseLife;
               }
               else
               {
                  displayName = storyO.n == null ? spt.name : storyO.n;
               }
            }
            else if(this.horseLife > 1)
            {
               displayName = "x " + this.horseLife;
            }
            else
            {
               displayName = "";
            }
            this.GenNameBitmap();
         }
         else
         {
            invC = 0;
            SetA(C._nor,C._basic,C._stand);
            if(storyO.n != null)
            {
               displayName = storyO.n;
            }
            else
            {
               displayName = world.grpForBoss[storyO.grp] ? "BOSS" : (spt.isSoldier ? "" : spt.name);
            }
            this.GenNameBitmap();
            this.horseLife = 0;
         }
         dieCounter = 0;
         die = false;
         if(storyO.a == null)
         {
            if(spt.isSoldier)
            {
               if(storyO.toHire)
               {
                  this.SetApp("a");
               }
               else
               {
                  this.SetApp("b");
               }
            }
            else
            {
               this.SetApp("0");
            }
         }
         else
         {
            this.SetApp(storyO.a);
         }
         if((storyO.a == null || spt.id == "livermore" && storyO.a == "a") && Global.pow[spt.id] != null)
         {
            sori = 0;
            while(sori < Global.manlist.length)
            {
               Global.tempManList = Global.manlist[sori] as ManList;
               if(Global.tempManList.exist && Global.tempManList.team == 0 && Global.tempManList.mlo != null && Global.tempManList.mlo.dieCounter == 0 && Global.tempManList.mlo.spt != null)
               {
                  if(Global.tempManList.mlo.spt.id == "livermore" && this.spt.id == "livermore" && this.app == "a")
                  {
                     this.SetApp("e");
                     break;
                  }
                  if(Global.tempManList.mlo.spt.id == this.spt.id || Global.tempManList.mlo.spt.id == "eason0" && this.spt.id == "eason" || Global.tempManList.mlo.spt.id == "eason" && this.spt.id == "eason0")
                  {
                     this.SetApp("d");
                     break;
                  }
               }
               ++sori;
            }
            if(this.app != "d" && this.app != "e")
            {
               sori = world.objZ.length - 1;
               while(sori >= 0)
               {
                  oo = world.objZ[sori] as Obj;
                  if(oo.team == 0 && oo is ObjH && oo.type == Spt.HUMAN && oo != this)
                  {
                     if(oo.spt.id == "livermore" && this.spt.id == "livermore" && this.app == "a")
                     {
                        this.SetApp("e");
                        break;
                     }
                     if(oo.spt.id == this.spt.id || oo.spt.id == "eason0" && this.spt.id == "eason" || oo.spt.id == "eason" && this.spt.id == "eason0")
                     {
                        this.SetApp("d");
                        break;
                     }
                  }
                  --sori;
               }
            }
            oo = null;
         }
         if(Boolean(world.grpForBoss[storyO.grp]) && (Global.playing_mode == C.mode_training || Global.playing_mode == C.mode_mission))
         {
            if(Global.act_reached <= 3)
            {
               this.SetLevel(Global.storyLevel + 0.5 + Global.lv_adjust,storyO.hp);
            }
            else if(Global.act_reached == 4)
            {
               this.SetLevel(Global.storyLevel + 0.75 + Global.lv_adjust,storyO.hp);
            }
            else if(Global.act_reached == 5)
            {
               this.SetLevel(Global.storyLevel + 1 + Global.lv_adjust,storyO.hp);
            }
            else if(Global.act_reached >= 6)
            {
               this.SetLevel(Global.storyLevel + 1.5 + Global.lv_adjust,storyO.hp);
            }
            if(spt.mHp < 400)
            {
               this.hp *= Math.ceil(400 / spt.mHp);
               this.mHpRed = this.hp;
               this.mHp = this.hp;
            }
            if(spt.isSoldier || spt.teamApp)
            {
               this.SetApp("b");
            }
         }
         else if(Boolean(world.grpForBoss[storyO.grp]) && Global.playing_mode == C.mode_story)
         {
            if(Global.act_reached <= 3)
            {
               this.SetLevel(Global.storyLevel + 1 + Global.lv_adjust,storyO.hp);
            }
            else if(Global.act_reached == 4)
            {
               this.SetLevel(Global.storyLevel + 1.3 + Global.lv_adjust,storyO.hp);
            }
            else if(Global.act_reached == 5)
            {
               this.SetLevel(Global.storyLevel + 1.6 + Global.lv_adjust,storyO.hp);
            }
            else if(Global.act_reached >= 6)
            {
               this.SetLevel(Global.storyLevel + 2 + Global.lv_adjust,storyO.hp);
            }
            if(spt.mHp < 400)
            {
               this.hp *= Math.ceil(400 / spt.mHp);
               this.mHpRed = this.hp;
               this.mHp = this.hp;
            }
         }
         else
         {
            this.SetLevel(Global.storyLevel + Global.lv_adjust,storyO.hp);
         }
         if(this.mMp < 500)
         {
            this.mp = this.mMp = 500;
         }
         if(storyO.mmp > 0)
         {
            this.mp = this.mMp = storyO.mmp;
            if(storyO.mmp == 3000)
            {
               this.mp_add = 99999999;
            }
         }
         if(storyO.mp > 0)
         {
            this.mMp2 = storyO.mp;
         }
         this.allowsom = storyO.allowsom;
         if((spt.hasHorse || storyO.h != null) && !storyO.toHire)
         {
            if(world.objRecy.length > 0)
            {
               this.newHorse = world.objRecy[0] as ObjH;
               this.newHorse.Reset();
               if(!param1 && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training) && (storyO.h == "ot" || storyO.h == "pt" || (storyO.h == "om" || storyO.h == "pm")) && world.clock - world.last_dragon_time < 660 / world.total_dragon || (storyO.h == "o" || storyO.h == "p"))
               {
                  this.newHorse.SetSpt(Global.sptHash["horse"]);
               }
               else if(storyO.h == "ot" || storyO.h == "pt")
               {
                  this.newHorse.SetSpt(Global.sptHash["horse_triceratops"]);
                  if(param1 && (storyO.hp < 110 || storyO.h == "om" || storyO.h == "ot"))
                  {
                     ++world.total_dragon;
                  }
                  world.last_dragon_time = world.clock;
               }
               else
               {
                  this.newHorse.SetSpt(Global.sptHash["horse_monster"]);
                  if(param1 && (storyO.hp < 110 || storyO.h == "om" || storyO.h == "ot"))
                  {
                     ++world.total_dragon;
                  }
                  world.last_dragon_time = world.clock;
               }
               this.newHorse.recy = false;
               this.newHorse.deleted = false;
               this.newHorse.displayName = "";
               this.newHorse.GenNameBitmap();
               world.objRecy.splice(0,1);
               world.obj.push(this.newHorse);
               this.newHorse.inObj = true;
               world.objZ.push(this.newHorse);
               this.newHorse.inObjZ = true;
               world.objHash[this.newHorse.id] = this.newHorse;
            }
            else if(!param1 && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training) && (storyO.h == "ot" || storyO.h == "pt" || (storyO.h == "om" || storyO.h == "pm")) && world.clock - world.last_dragon_time < 660 / world.total_dragon || (storyO.h == "o" || storyO.h == "p"))
            {
               this.newHorse = world.CreateObjH("horse",-1,-1,-1,x,z,facing,"");
            }
            else if(storyO.h == "ot" || storyO.h == "pt")
            {
               if(param1 && (storyO.hp < 110 || storyO.h == "om" || storyO.h == "ot"))
               {
                  ++world.total_dragon;
               }
               world.last_dragon_time = world.clock;
               this.newHorse = world.CreateObjH("horse_triceratops",-1,-1,-1,x,z,facing,"");
            }
            else
            {
               if(param1 && (storyO.hp < 110 || storyO.h == "om" || storyO.h == "ot"))
               {
                  ++world.total_dragon;
               }
               world.last_dragon_time = world.clock;
               this.newHorse = world.CreateObjH("horse_monster",-1,-1,-1,x,z,facing,"");
            }
            if(!param1 && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training) || (storyO.h == "o" || storyO.h == "om" || storyO.h == "ot"))
            {
               this.newHorse.SetApp("a");
               this.ownHorse = this.newHorse;
               this.newHorse.horseOwner = this;
               this.newHorse.outerBound = true;
            }
            else
            {
               ++this.newHorse.horseLife;
               this.newHorse.outerBound = false;
            }
            rid = this.newHorse;
            this.newHorse.ix = this.newHorse.x = x;
            this.newHorse.iz = this.newHorse.z = z;
            this.newHorse.iy = this.newHorse.y = 0;
            this.newHorse.facing = facing;
            this.newHorse.rod = this;
            this.newHorse.str = this.str;
            this.newHorse.team = team;
            this.newHorse.aTeam = team;
            this.newHorse.invC = 0;
            this.newHorse.SetA(C._nor,C._basic,C._stand);
            SetA(C._rid,C._basic,C._stand);
            this.newHorse.SetLevel(Global.storyLevel + Global.lv_adjust);
         }
      }
      
      public function CheckHP0() : void
      {
         // method body index: 1425 method index: 1787
         if(hp <= 0)
         {
            hp = 0;
            if(type == Spt.HUMAN)
            {
               this.nextAgi = C._nor;
               this.nextAti = C._hurt;
               if(this.have_fall_action)
               {
                  this.nextAi = C._fall1;
               }
               else
               {
                  this.nextAi = C._lie;
               }
            }
            else if(type == Spt.HORSE)
            {
               if(!die)
               {
                  this.nextAti = C._basic;
                  this.nextAi = C._roll;
                  vx = 0;
                  vz = 0;
                  vy = 0;
                  rod = null;
                  this.pU = false;
                  this.pD = false;
                  this.pL = false;
                  this.pR = false;
                  this.keyS = null;
                  this.keyS1 = null;
                  this.keyS2 = null;
                  this.keyS3 = null;
                  this.keyS4 = null;
                  if(Global.storyMode && this.horseOwner != null && (spt.id == "horse_monster" || spt.id == "horse_triceratops"))
                  {
                     this.type = Spt.HUMAN;
                     this.hp = this.mHp;
                     this.horseLife = 0;
                     this.LabelBig = 0;
                     displayName = spt.name;
                     this.GenNameBitmap();
                  }
                  else
                  {
                     die = true;
                     world.RemoveObjFromObj(this);
                  }
               }
               else
               {
                  this.nextAti = C._basic;
                  this.nextAi = C._run;
                  invC = -50;
                  rod = null;
               }
            }
            return;
         }
      }
      
      public function A_stand() : void
      {
         // method body index: 1426 method index: 1788
         if(type == Spt.HORSE)
         {
            if(rod == null)
            {
               if(this.horseOwner != null)
               {
                  hp = 0;
               }
               if(rod == null)
               {
                  this.nextAti = C._basic;
                  this.nextAi = C._kneel;
               }
            }
         }
         this.CheckHP0();
         if(!this.CheckRun())
         {
            if(!this.CheckJump())
            {
               if(!this.CheckAttack())
               {
                  if(!this.CheckReleaseGuard() && !this.CheckGuard())
                  {
                     if(!this.CheckRotate())
                     {
                        if(agi != C._gua || world.clock > lastGuard + 5)
                        {
                           if(this.nextAi == -1)
                           {
                              if(this.pR)
                              {
                                 if((ag.action[C._basic] as Array)[C._walk] != null)
                                 {
                                    this.nextAi = C._walk;
                                 }
                              }
                              else if(this.pL)
                              {
                                 if((ag.action[C._basic] as Array)[C._walk] != null)
                                 {
                                    this.nextAi = C._walk;
                                 }
                              }
                              if(this.pU)
                              {
                                 if((ag.action[C._basic] as Array)[C._walk] != null)
                                 {
                                    this.nextAi = C._walk;
                                 }
                              }
                              else if(this.pD)
                              {
                                 if((ag.action[C._basic] as Array)[C._walk] != null)
                                 {
                                    this.nextAi = C._walk;
                                 }
                              }
                           }
                        }
                        if(facing == 0 && vx < -7 || facing == 1 && vx > 7)
                        {
                           this.MakeDust();
                        }
                     }
                  }
               }
            }
         }
      }
      
      public function A_walk() : void
      {
         // method body index: 1427 method index: 1789
         if(!this.CheckRun())
         {
            if(!this.CheckJump())
            {
               if(!this.CheckAttack())
               {
                  if(!this.CheckReleaseGuard() && !this.CheckGuard())
                  {
                     if(!this.CheckRotate())
                     {
                        if(!this.pU && !this.pD && !this.pL && !this.pR)
                        {
                           this.nextAi = C._stand;
                        }
                        else
                        {
                           this.xx = this.zz = 0;
                           if(this.pR)
                           {
                              this.xx = spt.walkSpeedX * ag.speedXRate;
                           }
                           else if(this.pL)
                           {
                              this.xx = -spt.walkSpeedX * ag.speedXRate;
                           }
                           if(this.pU)
                           {
                              this.zz = -spt.walkSpeedX * ag.speedXRate * this.zDiv;
                           }
                           else if(this.pD)
                           {
                              this.zz = spt.walkSpeedX * ag.speedXRate * this.zDiv;
                           }
                           if(this.xx != 0 && this.zz != 0)
                           {
                              this.xx *= this.diaDiv;
                              this.zz *= this.diaDiv;
                           }
                           if(this.wasHorse)
                           {
                              if(facing == 0 && this.pL || facing == 1 && this.pR)
                              {
                                 this.xx /= 3;
                                 this.zz /= 3;
                                 if(this.ridTurnC > this.ridTurnL || rod == null)
                                 {
                                    this.nextAi = C._rotate_end;
                                 }
                              }
                           }
                           ax += this.xx;
                           az += this.zz;
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function CheckAttack() : Boolean
      {
         // method body index: 1428 method index: 1790
         if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
         {
            if(rid != null && (rid.ati == C._basic && (rid.ai == C._run || rid.ai == C._jump_forward_start || rid.ai == C._jump_forward) || rid.ati == C._attack && rid.ai == C._run_attack))
            {
               if(this.keyS3 == "dua")
               {
                  return false;
               }
               this.InsertDummyKeyS();
               this.nextAti = C._attack;
               this.nextAi = C._attack1;
               if(this.keyS2 == "ga")
               {
                  this.nextAi = C._down_attack;
               }
               else if(this.pL && facing == 1 || this.pR && facing == 0)
               {
                  this.nextAi = C._rid_run_forward_attack;
               }
               else
               {
                  this.nextAi = C._rid_run_attack;
               }
               return true;
            }
            if(type == Spt.HORSE)
            {
               if(this.keyS3 == "dua" && (ag.action[C._attack] as Array)[C._up_attack] != null && (rod == null || rod.cat == null))
               {
                  this.nextAti = C._attack;
                  this.nextAi = C._up_attack;
                  this.InsertDummyKeyS();
                  return true;
               }
               if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
               {
                  if((ag.action[C._attack] as Array)[C._attack1] != null && (ati == C._nor && (ai == C._stand || ai == C._walk)))
                  {
                     this.nextAti = C._attack;
                     this.nextAi = C._attack1;
                     this.InsertDummyKeyS();
                     return true;
                  }
               }
               return false;
            }
            if(rid != null && this.keyS3 == "dua")
            {
               return false;
            }
            if(ite_t != null && ite_t != standOn && rid == null && cat == null && ite == null && (this.heavyAg != null || ite_t.ite_type == C._itemType_potion))
            {
               world.PlaySfx(G.sfxRun_stop,ix,iy,iz,!quiet);
               this.nextAi = C._pick_item;
               this.InsertDummyKeyS();
               return true;
            }
            if(ite != null && ite.ite_type == C._itemType_heavy)
            {
               this.nextAti = C._attack;
               this.nextAi = C._forward_attack;
               this.InsertDummyKeyS();
               return true;
            }
            if(rid != null)
            {
               if(this.keyS2 == "ga")
               {
                  this.nextAi = C._down_attack;
               }
               else if(facing == 1 && this.pR || facing == 0 && this.pL)
               {
                  this.nextAi = C._back_attack;
               }
               else
               {
                  if(this.keyS3 == "dua")
                  {
                     return false;
                  }
                  this.nextAi = C._attack1;
               }
            }
            else if(facing == 0 && this.pR || facing == 1 && this.pL)
            {
               this.nextAi = C._forward_attack;
            }
            else if(this.pD)
            {
               this.nextAi = C._down_attack;
            }
            else if(this.pU)
            {
               this.nextAi = C._up_attack;
            }
            else
            {
               if(!this.wasHorse)
               {
                  if(this.pL)
                  {
                     facing = 1;
                  }
                  else if(this.pR)
                  {
                     facing = 0;
                  }
               }
               this.nextAi = C._attack1;
            }
            this.nextAti = C._attack;
            if((ag.action[this.nextAti] as Array)[this.nextAi] == null)
            {
               if(agi == C._gua)
               {
                  this.nextAgi = C._nor;
               }
               else
               {
                  this.nextAi = -1;
               }
            }
            if(this.nextAi != -1)
            {
               if((ag.action[this.nextAti] as Array)[this.nextAi] == (ag.action[this.nextAti] as Array)[C._attack1] && (rid == null || this.nextAi != C._down_attack))
               {
                  if(!this.wasHorse)
                  {
                     if(this.pL)
                     {
                        facing = 1;
                     }
                     else if(this.pR)
                     {
                        facing = 0;
                     }
                  }
                  this.nextAi = C._attack1;
               }
               this.InsertDummyKeyS();
               return true;
            }
            return false;
         }
         return false;
      }
      
      private function CheckJumpAttack() : Boolean
      {
         // method body index: 1429 method index: 1791
         if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
         {
            if((ag.action[C._attack] as Array)[C._jump_attack] == null)
            {
               if((this.normalAg.action[C._attack] as Array)[C._jump_attack] == null)
               {
                  return false;
               }
               this.nextAgi = C._nor;
            }
            this.nextAti = C._attack;
            this.nextAi = C._jump_attack;
            if(!this.wasHorse)
            {
               if(this.pL)
               {
                  facing = 1;
               }
               else if(this.pR)
               {
                  facing = 0;
               }
            }
            if(facing == 0 && this.pR || facing == 1 && this.pL)
            {
               this.nextAi = C._jump_forward_attack;
            }
            else if(this.pD)
            {
               this.nextAi = C._jump_down_attack;
            }
            else if(this.pU)
            {
               this.nextAi = C._jump_up_attack;
            }
            if((ag.action[this.nextAti] as Array)[this.nextAi] == (ag.action[this.nextAti] as Array)[C._jump_attack])
            {
               this.nextAi = C._jump_attack;
            }
            this.InsertDummyKeyS();
            return true;
         }
         return false;
      }
      
      private function CheckDashAttack() : Boolean
      {
         // method body index: 1430 method index: 1792
         if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
         {
            if((ag.action[C._attack] as Array)[C._dash_attack] == null)
            {
               if((this.normalAg.action[C._attack] as Array)[C._dash_attack] == null)
               {
                  return false;
               }
               this.nextAgi = C._nor;
            }
            this.nextAti = C._attack;
            this.nextAi = C._dash_attack;
            if(vx > 5 && this.pR || vx < -5 && this.pL)
            {
               if(this.pL)
               {
                  facing = 1;
               }
               else if(this.pR)
               {
                  facing = 0;
               }
               this.nextAi = C._dash_forward_attack;
            }
            else if(vx < -5 && this.pR || vx > 5 && this.pL)
            {
               if(this.pL)
               {
                  facing = 1;
               }
               else if(this.pR)
               {
                  facing = 0;
               }
               this.nextAi = C._dash_back_attack;
            }
            else if(this.pD)
            {
               this.nextAi = C._dash_down_attack;
            }
            else if(this.pU)
            {
               this.nextAi = C._dash_up_attack;
            }
            if((ag.action[this.nextAti] as Array)[this.nextAi] == (ag.action[this.nextAti] as Array)[C._dash_attack])
            {
               this.nextAi = C._dash_attack;
            }
            if((ag.action[this.nextAti] as Array)[this.nextAi] == (ag.action[this.nextAti] as Array)[C._jump_attack])
            {
               this.nextAi = C._jump_attack;
            }
            this.InsertDummyKeyS();
            return true;
         }
         return false;
      }
      
      private function CheckDashBackAttack() : Boolean
      {
         // method body index: 1431 method index: 1793
         if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
         {
            this.nextAti = C._attack;
            this.nextAi = C._dash_back_attack;
            if(vx > 5 && this.pR || vx < -5 && this.pL)
            {
               if(this.pL)
               {
                  facing = 1;
               }
               else if(this.pR)
               {
                  facing = 0;
               }
               this.nextAi = C._dash_forward_attack;
            }
            else if(vx < -5 && this.pR || vx > 5 && this.pL)
            {
               if(this.pL)
               {
                  facing = 1;
               }
               else if(this.pR)
               {
                  facing = 0;
               }
               this.nextAi = C._dash_back_attack;
            }
            if((ag.action[this.nextAti] as Array)[this.nextAi] == (ag.action[this.nextAti] as Array)[C._dash_attack])
            {
               this.nextAi = C._dash_attack;
            }
            if((ag.action[this.nextAti] as Array)[this.nextAi] == (ag.action[this.nextAti] as Array)[C._jump_attack])
            {
               this.nextAi = C._jump_attack;
            }
            if((ag.action[C._attack] as Array)[this.nextAi] == null)
            {
               if((this.normalAg.action[C._attack] as Array)[this.nextAi] == null)
               {
                  return false;
               }
               this.nextAgi = C._nor;
            }
            this.InsertDummyKeyS();
            return true;
         }
         return false;
      }
      
      private function CheckReleaseGuard() : Boolean
      {
         // method body index: 1432 method index: 1794
         if(agi != C._gua || (this.keyP & C._kG) == C._kG || world.clock < lastGuard + 45 && (this.pU || this.pD || this.pL || this.pR) || world.clock < lastGuard + 15)
         {
            return false;
         }
         this.nextAgi = C._nor;
         if(this.nextAi == -1)
         {
            this.nextAi = ai;
         }
         return true;
      }
      
      private function CheckRotate() : Boolean
      {
         // method body index: 1433 method index: 1795
         if(this.nextAi != -1 || agi == C._nor || agi == C._gua || agi == C._rid || (ag.action[C._attack] as Array)[C._rotate] == null)
         {
            return false;
         }
         if(ati == C._basic && ai == C._rotate_end)
         {
            return false;
         }
         if(this.keyS2 == "gg" && mp > 20)
         {
            mp -= 20;
            this.rotateC = this.rotateC0;
            this.InsertDummyKeyS();
            this.nextAti = C._attack;
            this.nextAi = C._rotate;
            return true;
         }
         return false;
      }
      
      private function CheckGuard() : Boolean
      {
         // method body index: 1434 method index: 1796
         if((this.keyP & C._kG) == C._kG)
         {
            if(agi != C._nor || spt.actionGroup[C._gua] == null)
            {
               if((ag.action[C._basic] as Array)[C._basic_guard] != null)
               {
                  this.nextAti = C._basic;
                  this.nextAi = C._basic_guard;
                  lastGuard = world.clock;
                  return true;
               }
               return false;
            }
            if((this.guardAg.action[ati] as Array)[ai] == null)
            {
               return false;
            }
            this.nextAgi = C._gua;
            this.nextAi = ai;
            lastGuard = world.clock;
            return true;
         }
         return false;
      }
      
      private function CheckRun() : Boolean
      {
         // method body index: 1435 method index: 1797
         if((ag.action[C._basic] as Array)[C._run] == null || st < 50 && type == Spt.HUMAN)
         {
            return false;
         }
         if(this.keyS2 == "rr" || (this.con >= 0 && this.keyL[7] > world.clock - 15 || rod != null && rod.con >= 0 && rod.keyL[7] > world.clock - 15) && (this.keyS3 == "rur" || this.keyS3 == "rdr"))
         {
            this.InsertDummyKeyS();
            this.nextAi = C._run;
            if(this.keyS3 == "grr" || this.keyS4 == "grur" || this.keyS4 == "grdr" && agi == C._nor && (ag.action[C._basic] as Array)[C._basic_guard] != null && (this.guardAg.action[ati] as Array)[this.nextAi] != null)
            {
               this.nextAgi = C._gua;
            }
            return true;
         }
         if(this.keyS2 == "ll" || (this.con >= 0 && this.keyL[7] > world.clock - 15 || rod != null && rod.con >= 0 && rod.keyL[7] > world.clock - 15) && (this.keyS3 == "lul" || this.keyS3 == "ldl"))
         {
            if(this.wasHorse)
            {
               if(rod == null || rod.ati == C._basic && (rod.ai <= C._walk || rod.ai == C._basic_guard || rod.ai == C._basic_catch))
               {
                  this.InsertDummyKeyS();
                  this.nextAi = C._rotate_end;
                  return true;
               }
               return false;
            }
            this.InsertDummyKeyS();
            facing = 1 - facing;
            this.nextAi = C._run;
            return true;
         }
         return false;
      }
      
      private function CheckJump() : Boolean
      {
         // method body index: 1436 method index: 1798
         if(type == Spt.HORSE)
         {
            return false;
         }
         if((ag.action[C._basic] as Array)[C._jump_start] == null)
         {
            return false;
         }
         if(this.keyS3 == "rjr" || this.keyS3 == "rrj" && this.keyL[7] > world.clock - 10)
         {
            if(st < stJumpDeducted * spt.st_rate || (ag.action[C._basic] as Array)[C._dash_start] == null)
            {
               if((ag.action[C._basic] as Array)[C._jump_forward_start] == null)
               {
                  return false;
               }
               this.nextAi = C._jump_forward_start;
            }
            else
            {
               this.nextAi = C._dash_start;
            }
            this.InsertDummyKeyS();
            vx /= 3;
            vz /= 3;
            st -= stDashDeducted * spt.st_rate;
            this.st_s = 0;
            if(st < 0)
            {
               st = 0;
            }
            return true;
         }
         if((this.keyS1 == "j" || this.keyS2 == "ja" || this.keyS2 == "aj" || this.keyS2 == "ju" || this.keyS2 == "jr" || this.keyS2 == "jd" || this.keyS2 == "jl") && uks[this.keyS3] == null && uks[this.keyS4] == null)
         {
            st -= stJumpDeducted * spt.st_rate;
            this.st_s = 0;
            if(st < 0)
            {
               st = 0;
            }
            if(this.keyS2 == "ja" || this.keyS2 == "aj")
            {
               this.InsertDummyKeyA();
            }
            else
            {
               this.InsertDummyKeyS();
            }
            this.nextAi = C._jump_start;
            if(this.pR)
            {
               facing = 0;
               this.nextAi = C._jump_forward_start;
            }
            else if(this.pL)
            {
               facing = 1;
               this.nextAi = C._jump_forward_start;
            }
            vx /= 3;
            vz /= 3;
            return true;
         }
         return false;
      }
      
      private function CheckDash() : Boolean
      {
         // method body index: 1437 method index: 1799
         if((this.keyS1 == "j" || this.keyS2 == "ja" || this.keyS2 == "aj" || this.keyS2 == "jl" || this.keyS2 == "lj") && uks[this.keyS3] == null && uks[this.keyS4] == null && (rod == null || rod.uks[this.keyS3] == null && rod.uks[this.keyS4] == null))
         {
            if(type != Spt.HORSE)
            {
               if(st < stJumpDeducted * spt.st_rate || (ag.action[C._basic] as Array)[C._dash_start] == null)
               {
                  if((ag.action[C._basic] as Array)[C._jump_forward_start] == null)
                  {
                     return false;
                  }
                  this.nextAi = C._jump_forward_start;
               }
               else
               {
                  this.nextAi = C._dash_start;
               }
               if(this.keyS2 == "ja" || this.keyS2 == "aj")
               {
                  this.InsertDummyKeyA();
               }
               else
               {
                  this.InsertDummyKeyS();
               }
               vx /= 3;
               vz /= 3;
               st -= stDashDeducted * spt.st_rate;
               this.st_s = 0;
               if(st < 0)
               {
                  st = 0;
               }
               return true;
            }
            if(st >= mSt && (ag.action[C._basic] as Array)[C._jump_forward_start] != null && uks[this.keyS3] == null && uks[this.keyS4] == null)
            {
               this.nextAi = C._jump_forward_start;
               this.InsertDummyKeyS();
               vx /= 3;
               vz /= 3;
               st = 0;
               return true;
            }
         }
         return false;
      }
      
      private function CheckDashAir() : Boolean
      {
         // method body index: 1438 method index: 1800
         return false;
      }
      
      public function MakeBurnSmoke() : void
      {
         // method body index: 1439 method index: 1801
         if(isSoldier)
         {
            return;
         }
         ++this.dust;
         if(world.clock == this.lastSmokeTime)
         {
            return;
         }
         if(this.dust > smokeLimit)
         {
            this.lastSmokeTime = world.clock;
            this.dust = 0;
            world.AddObjT(World.burnSmokeF,ix + 35 + ((Global.r[Global.rp++ % 5000] as Number) * 120 - 60) + vx,iz + 2 + vz,iy + ((Global.r[Global.rp++ % 5000] as Number) * 100 - 50) + vy,0,1,World.dustBlend,World.dustZ);
         }
      }
      
      public function MakeBurnSmoke3Land() : void
      {
         // method body index: 1440 method index: 1802
         this.dust = 0;
         if(!isSoldier)
         {
            world.AddObjT(World.burnSmokeF,ix + 60 + ((Global.r[Global.rp++ % 5000] as Number) * 60 - 30) + vx * 2,iz + 2 + vz,landY - 75,0,1,World.dustBlend,World.dustZ);
            world.AddObjT(World.burnSmokeF,ix - 60 + ((Global.r[Global.rp++ % 5000] as Number) * 60 - 30) + vx * 2,iz + 2 + vz,landY - 75,0,1,World.dustBlend,World.dustZ);
         }
         world.AddObjT(World.burnSmokeF,ix + ((Global.r[Global.rp++ % 5000] as Number) * 60 - 30) + vx * 2,iz + 2 + vz,landY - 100,0,1,World.dustBlend,World.dustZ);
         world.AddObjT(World.burnSmokeF,ix + (facing == 0 ? -120 : 120) + ((Global.r[Global.rp++ % 5000] as Number) * 60 - 30) + vx * 2,iz + 2 + vz,landY - 100,0,1,World.dustBlend,World.dustZ);
      }
      
      public function MakeBurnSmoke3() : void
      {
         // method body index: 1441 method index: 1803
         if(isSoldier)
         {
            return;
         }
         this.dust = 0;
         world.AddObjT(World.burnSmokeF,ix + 60 + ((Global.r[Global.rp++ % 5000] as Number) * 60 - 30) + vx,iz + 2 + vz,iy - 75,0,1,World.dustBlend,World.dustZ);
         world.AddObjT(World.burnSmokeF,ix + ((Global.r[Global.rp++ % 5000] as Number) * 60 - 30) + vx,iz + 2 + vz,iy - 150,0,1,World.dustBlend,World.dustZ);
         world.AddObjT(World.burnSmokeF,ix - 60 + ((Global.r[Global.rp++ % 5000] as Number) * 60 - 30) + vx,iz + 2 + vz,iy - 75,0,1,World.dustBlend,World.dustZ);
      }
      
      public function MakeDust() : void
      {
         // method body index: 1442 method index: 1804
         if(disableDust)
         {
            return;
         }
         ++this.dust;
         if(world.clock == this.lastDustTime)
         {
            return;
         }
         if(this.dust > dustLimit)
         {
            this.lastDustTime = world.clock;
            this.dust = 0;
            world.AddObjT(World.dustF,ix,iz + 2,landY,0,1,World.dustBlend,World.dustZ);
         }
      }
      
      public function MakeDustNow() : void
      {
         // method body index: 1443 method index: 1805
         if(world.clock == this.lastDustTime)
         {
            return;
         }
         this.lastDustTime = world.clock;
         this.dust = 0;
         world.AddObjT(World.dustF,ix,iz + 2,landY,0,1,World.dustBlend,World.dustZ);
      }
      
      public function MakeDinoDust() : void
      {
         // method body index: 1444 method index: 1806
         if(world.clock == this.lastDustTime)
         {
            return;
         }
         this.lastDustTime = world.clock;
         this.dust = 0;
         world.AddObjT(World.dustF,ix,iz + 2,landY,0,1,World.dustBlend,World.dustZ);
         world.AddObjT(World.dustF,ix - 80,iz + 2,landY,0,1,World.dustBlend,World.dustZ);
         world.AddObjT(World.dustF,ix + 80,iz + 2,landY,0,1,World.dustBlend,World.dustZ);
      }
      
      private function Run_Displace() : void
      {
         // method body index: 1445 method index: 1807
         this.xx = this.zz = 0;
         if(facing == 0)
         {
            this.xx = spt.runSpeedX * ag.speedXRate;
         }
         else
         {
            this.xx = -spt.runSpeedX * ag.speedXRate;
         }
         if(this.pU)
         {
            this.zz = -spt.runSpeedX * ag.speedXRate * this.zDiv;
         }
         else if(this.pD)
         {
            this.zz = spt.runSpeedX * ag.speedXRate * this.zDiv;
         }
         if(this.xx != 0 && this.zz != 0)
         {
            this.xx *= this.diaDiv;
            this.zz *= this.diaDiv;
         }
         vx = this.xx;
         vz = this.zz;
      }
      
      public function A_run() : void
      {
         // method body index: 1446 method index: 1808
         if(type != Spt.HORSE)
         {
            if(ite != null)
            {
               st -= (2.5 * spt.st_rate + 2.5) / STQ;
            }
            else
            {
               st -= 2.5 * spt.st_rate + 2.5;
            }
            this.st_s = 0;
            if(st < 0)
            {
               st = 0;
            }
         }
         else if(die && invC > -1)
         {
            dieCounter = 151;
            return;
         }
         this.MakeDust();
         this.Run_Displace();
         if(st == 0 || this.keyS2 != "lj" && this.keyS2 != "jl" && this.keyS2 != "gl" && this.keyS3 != "gla" && this.keyS4 != "gla-" && this.keyS3 != "glj" && this.keyS4 != "glj-" && (facing == 0 && this.pL || facing == 1 && this.pR || type == Spt.HORSE && rod == null && !die))
         {
            if((ag.action[ati] as Array)[C._run_stop] == null)
            {
               this.nextAgi = C._nor;
            }
            this.nextAi = C._run_stop;
            if(type == Spt.HORSE && HQ > 0)
            {
               if(rod != null)
               {
                  this.nextAti = C._attack;
                  this.nextAi = C._up_attack;
               }
               else if(Math.random() < 0.5)
               {
                  this.nextAti = C._hurt;
                  this.nextAi = C._getup;
               }
            }
            this.runstopTime = world.clock;
            world.PlaySfx(G.sfxRun_stop,ix,iy,iz,!quiet);
            this.MakeDustNow();
         }
         else if(!this.CheckDash())
         {
            if(!this.CheckRunAttack())
            {
               if((agi == C._gua || con >= 0) && !this.CheckRoll() || agi != C._gua && con < 0 && !this.CheckGuard())
               {
                  if(this.CheckRotate())
                  {
                  }
               }
            }
         }
      }
      
      public function A_run_drama_loop() : void
      {
         // method body index: 1447 method index: 1809
         this.MakeDust();
         this.xx = this.zz = 0;
         if(facing == 0)
         {
            this.xx = 24;
         }
         else
         {
            this.xx = -24;
         }
         if(this.pU)
         {
            this.zz = -24 * this.zDiv;
         }
         else if(this.pD)
         {
            this.zz = 24 * this.zDiv;
         }
         if(this.xx != 0 && this.zz != 0)
         {
            this.xx *= this.diaDiv;
            this.zz *= this.diaDiv;
         }
         vx = this.xx;
         vz = this.zz;
         if(facing == 0 && this.pL || facing == 1 && this.pR)
         {
            if((ag.action[ati] as Array)[C._run_stop] == null)
            {
               this.nextAgi = C._nor;
            }
            this.nextAi = C._run_stop;
            this.runstopTime = world.clock;
            world.PlaySfx(G.sfxRun_stop,ix,iy,iz,!quiet);
            this.MakeDustNow();
         }
      }
      
      public function A_run_stop() : void
      {
         // method body index: 1448 method index: 1810
         this.MakeDust();
         if(world.clock < this.runstopTime + 3)
         {
            if(!this.CheckDash())
            {
               if(this.CheckAttack())
               {
               }
            }
         }
         else if(!this.CheckJump())
         {
            if(this.CheckAttack())
            {
            }
         }
      }
      
      public function A_jump_start() : void
      {
         // method body index: 1449 method index: 1811
         if(type == Spt.HORSE)
         {
            this.Run_Displace();
         }
         this.xx = this.zz = 0;
         if(dur == f.duration && f.last && y >= landY)
         {
            this.nextAi = C._jump;
            if(ai == C._jump_forward_start && facing == 0 || ai != C._jump_forward_start && this.pR)
            {
               facing = 0;
               this.nextAi = C._jump_forward;
               this.xx = spt.jumpSpeedX * ag.speedXRate;
            }
            else if(ai == C._jump_forward_start && facing == 1 || ai != C._jump_forward_start && this.pL)
            {
               facing = 1;
               this.nextAi = C._jump_forward;
               this.xx = -spt.jumpSpeedX * ag.speedXRate;
            }
            if(this.pU || this.keyS1 == "u")
            {
               this.nextAi = C._jump_forward;
               this.zz = -spt.jumpSpeedX * ag.speedXRate * this.zDiv;
            }
            else if(this.pD || this.keyS1 == "d")
            {
               this.nextAi = C._jump_forward;
               this.zz = spt.jumpSpeedX * ag.speedXRate * this.zDiv;
            }
            if(this.xx != 0 && this.zz != 0)
            {
               this.xx *= this.diaDiv;
               this.zz *= this.diaDiv;
            }
            vx = this.xx;
            vz = this.zz;
            vy = spt.jumpSpeedY * ag.speedYRate;
            x += vx;
            z += vz;
            y += vy;
            this.MakeDustNow();
            world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
         }
      }
      
      public function A_jump_forward_start() : void
      {
         // method body index: 1450 method index: 1812
         this.A_jump_start();
      }
      
      public function IfLandSetATo(param1:int, param2:int) : Boolean
      {
         // method body index: 1451 method index: 1813
         if(f.onGround)
         {
            this.lfooty = 0;
         }
         else
         {
            this.lfooty = f.footY;
         }
         if(vy >= 0 && y + this.lfooty >= landY)
         {
            y = landY - this.lfooty;
            if((ag.action[param1] as Array)[param2] == null || agi == C._cat && cat == null || agi == C._hea && ite == null)
            {
               this.nextAgi = C._nor;
            }
            this.nextAti = param1;
            this.nextAi = param2;
            this.MakeDustNow();
            return true;
         }
         return false;
      }
      
      public function A_jump() : void
      {
         // method body index: 1452 method index: 1814
         if(hp <= 0 && type == Spt.HUMAN)
         {
            hp = 0;
            this.nextAgi = C._nor;
            this.nextAti = C._hurt;
            if(this.have_fall_action)
            {
               this.nextAi = C._fall1;
            }
            else
            {
               this.nextAi = C._lie;
            }
            return;
         }
         if(dur == f.duration && f.last)
         {
            --dur;
         }
         if(this.IfLandSetATo(C._basic,C._jump_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
         else if(type != Spt.HORSE)
         {
            if(y < -100)
            {
               if(!this.CheckDashAir())
               {
                  if(!this.CheckJumpAttack())
                  {
                     if(this.CheckGuard())
                     {
                     }
                  }
                  if(vy > 0)
                  {
                     if(this.pR && vx < spt.jumpSpeedX * ag.speedXRate / 2)
                     {
                        vx += spt.jumpSpeedX * ag.speedXRate / 10;
                     }
                     else if(this.pL && vx > -spt.jumpSpeedX * ag.speedXRate / 2)
                     {
                        vx -= spt.jumpSpeedX * ag.speedXRate / 10;
                     }
                     if(this.pD && vz < spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 2)
                     {
                        vz += spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 10;
                     }
                     else if(this.pU && vz > -spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 2)
                     {
                        vz -= spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 10;
                     }
                  }
               }
            }
         }
      }
      
      public function A_jump_forward() : void
      {
         // method body index: 1453 method index: 1815
         this.A_jump();
      }
      
      public function A_jump_land() : void
      {
         // method body index: 1454 method index: 1816
         if(type == Spt.HORSE)
         {
            if(facing == 0 && this.pR || facing == 1 && this.pL || rod != null && rod.ati == C._hurt)
            {
               this.Run_Displace();
               if(dur == f.duration && f.last)
               {
                  this.nextAi = C._run;
               }
            }
            return;
         }
         if(dur == f.duration && y >= landY)
         {
            if(!this.CheckDashAfterLand())
            {
               if(this.CheckRollAfterLand())
               {
               }
            }
         }
      }
      
      private function CheckRoll() : Boolean
      {
         // method body index: 1455 method index: 1817
         if((this.normalAg.action[C._basic] as Array)[C._roll] == null)
         {
            return false;
         }
         if(dizzy < 0)
         {
            return false;
         }
         if(this.keyS1 == "g" && this.keyL[9] > lastGuard && cat == null && ite == null)
         {
            this.nextAgi = C._nor;
            this.nextAti = C._basic;
            this.nextAi = C._roll;
            st -= stRollDeducted * spt.st_rate;
            this.st_s = 0;
            if(st < 0)
            {
               st = 0;
            }
            return true;
         }
         return false;
      }
      
      private function CheckRollAfterLand() : Boolean
      {
         // method body index: 1456 method index: 1818
         if((ag.action[C._basic] as Array)[C._roll] == null)
         {
            return false;
         }
         if(this.keyS1 == "g" && this.keyL[9] > lastGuard || (this.keyS2 == "gu" || this.keyS2 == "gd" || this.keyS2 == "gl" || this.keyS2 == "gr") && this.keyL[8] > lastGuard)
         {
            this.nextAi = C._roll;
            st -= stRollDeducted * spt.st_rate;
            this.st_s = 0;
            if(st < 0)
            {
               st = 0;
            }
            if(this.pR)
            {
               facing = 0;
            }
            else if(this.pL)
            {
               facing = 1;
            }
            return true;
         }
         return false;
      }
      
      private function CheckDashAfterLand() : Boolean
      {
         // method body index: 1457 method index: 1819
         if(st < stDashDeducted * spt.st_rate)
         {
            return false;
         }
         if((ag.action[C._basic] as Array)[C._dash] == null)
         {
            return false;
         }
         if(this.keyS1 == "j" && uks[this.keyS3] == null && uks[this.keyS4] == null || (this.keyS2 == "uu" || this.keyS2 == "dd" || (this.keyS2 == "rr" || this.keyS2 == "ll" || this.con >= 0 && this.keyL[7] > world.clock - 15 && (this.keyS3 == "rur" || this.keyS3 == "rdr" || this.keyS3 == "lul" || this.keyS3 == "ldl")) || (this.keyS3 == "rru" || this.keyS3 == "rrd") || (this.keyS3 == "llu" || this.keyS3 == "lld")))
         {
            st -= stDashDeducted * spt.st_rate;
            this.st_s = 0;
            if(st < 0)
            {
               st = 0;
            }
            if(this.keyS1 == "r" || this.keyS2 == "ru" || this.keyS2 == "rd")
            {
               this.DashStarted();
               return true;
            }
            if(this.keyS1 == "l" || this.keyS2 == "lu" || this.keyS2 == "ld")
            {
               this.DashBackStarted();
               return true;
            }
            if(this.pR)
            {
               facing = 0;
               this.DashStarted();
               return true;
            }
            if(this.pL)
            {
               facing = 1;
               this.DashStarted();
               return true;
            }
            if(facing == 0 && landVx > -3 || facing == 1 && landVx < 3)
            {
               this.DashStarted();
               return true;
            }
            this.DashBackStarted();
            return true;
         }
         return false;
      }
      
      public function A_dash_start() : void
      {
         // method body index: 1458 method index: 1820
         if(dur == f.duration && f.last && y >= landY)
         {
            if(this.keyS1 == "j" && uks[this.keyS3] == null && uks[this.keyS4] == null && (ag.action[C._basic] as Array)[C._sky_roll] != null)
            {
               this.nextAi = C._sky_roll;
               vx = facing == 0 ? spt.dashSpeedX * ag.speedXRate : -spt.dashSpeedX * ag.speedXRate;
               vy = spt.dashSpeedY * ag.speedYRate;
               this.MakeDustNow();
               world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
               if(this.pU || this.keyS1 == "u")
               {
                  vx *= this.diaDivDash;
                  vz = -Math.abs(vx) * this.zDivDash;
               }
               else if(this.pD || this.keyS1 == "d")
               {
                  vx *= this.diaDivDash;
                  vz = Math.abs(vx) * this.zDivDash;
               }
               x += vx;
               z += vz;
               y += vy;
               this.InsertDummyKeyS();
               return;
            }
            this.DashStarted();
         }
      }
      
      private function DashStarted() : void
      {
         // method body index: 1459 method index: 1821
         this.nextAi = C._dash;
         this.xx = this.zz = 0;
         if(facing == 0)
         {
            this.xx = spt.dashSpeedX * ag.speedXRate;
         }
         else
         {
            this.xx = -spt.dashSpeedX * ag.speedXRate;
         }
         if(this.pU || this.keyS1 == "u")
         {
            this.zz = -spt.dashSpeedX * ag.speedXRate * this.zDivDash;
         }
         else if(this.pD || this.keyS1 == "d")
         {
            this.zz = spt.dashSpeedX * ag.speedXRate * this.zDivDash;
         }
         if(this.xx != 0 && this.zz != 0)
         {
            this.xx *= this.diaDivDash;
            this.zz *= this.diaDivDash;
         }
         vx = this.xx;
         vz = this.zz;
         vy = spt.dashSpeedY * ag.speedYRate;
         x += vx;
         z += vz;
         y += vy;
         this.MakeDustNow();
         world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
      }
      
      private function DashBackStarted() : void
      {
         // method body index: 1460 method index: 1822
         this.nextAi = C._dash_back;
         this.xx = this.zz = 0;
         if(facing == 0)
         {
            this.xx = -spt.dashSpeedX * ag.speedXRate;
         }
         else
         {
            this.xx = spt.dashSpeedX * ag.speedXRate;
         }
         if(this.pU || this.keyS1 == "u")
         {
            this.zz = -spt.dashSpeedX * ag.speedXRate * this.zDivDash;
         }
         else if(this.pD || this.keyS1 == "d")
         {
            this.zz = spt.dashSpeedX * ag.speedXRate * this.zDivDash;
         }
         if(this.xx != 0 && this.zz != 0)
         {
            this.xx *= this.diaDivDash;
            this.zz *= this.diaDivDash;
         }
         vx = this.xx;
         vz = this.zz;
         vy = spt.dashSpeedY * ag.speedYRate;
         x += vx;
         z += vz;
         y += vy;
         this.MakeDustNow();
         world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
      }
      
      public function A_dash_back_start() : void
      {
         // method body index: 1461 method index: 1823
      }
      
      public function A_dash() : void
      {
         // method body index: 1462 method index: 1824
         if(dur == f.duration && f.last)
         {
            --dur;
         }
         if(this.IfLandSetATo(C._basic,C._dash_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
         else if(!this.CheckDashAttack())
         {
            if(!this.CheckGuard())
            {
               if(this.pL && facing == 0 || this.pR && facing == 1)
               {
                  if((ag.action[ati] as Array)[C._dash_back] != null)
                  {
                     facing = 1 - facing;
                     this.nextAi = C._dash_back;
                  }
               }
            }
         }
         else if(vy > this.defDashAttackVy)
         {
            vy = this.defDashAttackVy;
         }
      }
      
      public function A_dash_back() : void
      {
         // method body index: 1463 method index: 1825
         if(dur == f.duration && f.last)
         {
            --dur;
         }
         if(this.IfLandSetATo(C._basic,C._dash_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
         else if(!this.CheckDashBackAttack())
         {
            if(!this.CheckGuard())
            {
               if(this.pL && facing == 0 || this.pR && facing == 1)
               {
                  if((ag.action[ati] as Array)[C._dash] != null)
                  {
                     facing = 1 - facing;
                     this.nextAi = C._dash;
                  }
               }
            }
         }
      }
      
      public function A_dash_air() : void
      {
         // method body index: 1464 method index: 1826
         if(this.IfLandSetATo(C._basic,C._dash_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
         else if(!this.CheckDashAttack())
         {
            if(this.CheckGuard())
            {
            }
         }
         else if(vy > this.defDashAttackVy)
         {
            vy = this.defDashAttackVy;
         }
      }
      
      public function A_dash_air_back() : void
      {
         // method body index: 1465 method index: 1827
         if(this.IfLandSetATo(C._basic,C._dash_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
         else if(!this.CheckDashBackAttack())
         {
            if(this.CheckGuard())
            {
            }
         }
      }
      
      public function A_dash_land() : void
      {
         // method body index: 1466 method index: 1828
         if(dur == f.duration && y >= landY)
         {
            if(!this.CheckSomerSault())
            {
               if(this.CheckRollAfterLand())
               {
               }
            }
         }
      }
      
      public function CheckSomerSault() : Boolean
      {
         // method body index: 1467 method index: 1829
         if(st < stJumpDeducted * spt.st_rate)
         {
            return false;
         }
         if(facing == 0 && (landVx >= -3 || this.pR) || facing == 1 && (landVx <= 3 || this.pL))
         {
            this.faceFwdVx = true;
         }
         else
         {
            this.faceFwdVx = false;
         }
         if((ag.action[C._basic] as Array)[C._sky_roll] != null)
         {
            if(this.faceFwdVx && (this.keyS2 == "uu" || this.keyS2 == "dd" || this.keyS1 == "j" || this.keyS2 == "ju" || this.keyS2 == "jd") || (this.keyS2 == "rr" || this.con >= 0 && this.keyL[7] > world.clock - 15 && (this.keyS3 == "rur" || this.keyS3 == "rdr")) || (this.keyS3 == "rru" || this.keyS3 == "rrd"))
            {
               st -= stJumpDeducted * spt.st_rate;
               st -= stJumpDeducted * spt.st_rate;
               this.st_s = 0;
               if(st < 0)
               {
                  st = 0;
               }
               this.nextAi = C._sky_roll;
               vx = facing == 0 ? spt.dashSpeedX * ag.speedXRate : -spt.dashSpeedX * ag.speedXRate;
               vy = spt.dashSpeedY * ag.speedYRate;
               this.MakeDustNow();
               world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
               if(this.pU || this.keyS1 == "u")
               {
                  vx *= this.diaDivDash;
                  vz = -Math.abs(vx) * this.zDivDash;
               }
               else if(this.pD || this.keyS1 == "d")
               {
                  vx *= this.diaDivDash;
                  vz = Math.abs(vx) * this.zDivDash;
               }
               x += vx;
               z += vz;
               y += vy;
               this.InsertDummyKeyS();
               return true;
            }
         }
         if((ag.action[C._basic] as Array)[C._somersault] != null)
         {
            if(!this.faceFwdVx && (this.keyS2 == "uu" || this.keyS2 == "dd" || this.keyS1 == "j" || this.keyS2 == "ju" || this.keyS2 == "jd") || (this.keyS2 == "ll" || this.con >= 0 && this.keyL[7] > world.clock - 15 && (this.keyS3 == "lul" || this.keyS3 == "ldl")) || (this.keyS3 == "llu" || this.keyS3 == "lld"))
            {
               st -= stJumpDeducted * spt.st_rate;
               this.st_s = 0;
               if(st < 0)
               {
                  st = 0;
               }
               this.nextAi = C._somersault;
               vx = facing == 0 ? -spt.jumpSpeedX * ag.speedXRate * 1.3 : spt.jumpSpeedX * ag.speedXRate * 1.3;
               vy = -27;
               this.MakeDustNow();
               world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
               if(this.pU || this.keyS1 == "u")
               {
                  vx *= this.diaDiv;
                  vz = -Math.abs(vx) * this.zDiv;
               }
               else if(this.pD || this.keyS1 == "d")
               {
                  vx *= this.diaDiv;
                  vz = Math.abs(vx) * this.zDiv;
               }
               x += vx;
               z += vz;
               y += vy;
               this.InsertDummyKeyS();
               return true;
            }
         }
         return false;
      }
      
      public function A_roll() : void
      {
         // method body index: 1468 method index: 1830
         this.MakeDust();
         this.xx = this.zz = 0;
         if(f.allowKeyTrigger)
         {
            if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
            {
               if(ite_t != null && !ite_t.deleted && ite_t.ite_type == C._itemType_potion)
               {
                  aList.push(new AttackingInfo(Global.atk_pick,ite_t,ix,ix,ix,iz,iy));
                  this.InsertDummyKeyS();
               }
            }
            if(facing == 0)
            {
               this.xx = spt.runSpeedX * ag.speedXRate;
            }
            else
            {
               this.xx = -spt.runSpeedX * ag.speedXRate;
            }
            if(this.pU)
            {
               this.zz = -spt.walkSpeedX * ag.speedXRate * this.zDiv;
            }
            else if(this.pD)
            {
               this.zz = spt.walkSpeedX * ag.speedXRate * this.zDiv;
            }
            if(this.xx != 0 && this.zz != 0)
            {
               this.xx *= this.diaDiv;
               this.zz *= this.diaDiv;
            }
            x += this.xx;
            z += this.zz;
         }
         else
         {
            if(invC > 0)
            {
               invC = 0;
            }
            useAb = false;
            if(this.invCwhenDoneRoll < 0)
            {
               if(invC > this.invCwhenDoneRoll && hp > 1.5)
               {
                  invC = this.invCwhenDoneRoll;
               }
               this.invCwhenDoneRoll = 0;
               hsd = 0;
            }
            else if(this.invCwhenDoneRoll > 0)
            {
               if(invC < this.invCwhenDoneRoll && hp > 1.5)
               {
                  invC = this.invCwhenDoneRoll;
               }
               this.invCwhenDoneRoll = 0;
               hsd = 0;
            }
            if(this.invC2whenDoneRoll > 0)
            {
               if(hp > 1.5)
               {
                  invC2 = this.invC2whenDoneRoll;
               }
               this.invC2whenDoneRoll = 0;
               hsd = 0;
            }
         }
      }
      
      public function A_sky_roll() : void
      {
         // method body index: 1469 method index: 1831
         if(this.IfLandSetATo(C._basic,C._final_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
         else if(this.CheckDashAttack())
         {
            if(vy > this.defDashAttackVy)
            {
               vy = this.defDashAttackVy;
            }
         }
      }
      
      public function A_somersault() : void
      {
         // method body index: 1470 method index: 1832
         if(dur == f.duration && f.last)
         {
            --dur;
         }
         if(y + f.footY >= landY && vy >= 0)
         {
            useAb = false;
            this.MakeDustNow();
            world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
            y = landY - f.footY;
            if(facing == 1)
            {
               vx = spt.jumpSpeedX * ag.speedXRate * 1.3;
            }
            else
            {
               vx = -spt.jumpSpeedX * ag.speedXRate * 1.3;
            }
            vy = -27;
            if(this.pU || this.keyS1 == "u")
            {
               vx *= this.diaDiv;
               vz = -spt.jumpSpeedX * ag.speedXRate * this.zDiv;
            }
            else if(this.pD || this.keyS1 == "d")
            {
               vx *= this.diaDiv;
               vz = spt.jumpSpeedX * ag.speedXRate * this.zDiv;
            }
            st -= stJumpDeducted * spt.st_rate;
            this.st_s = 0;
            if(st < 0)
            {
               st = 0;
            }
            this.nextAi = C._somersault2;
            x += vx;
            z += vz;
            y += vy;
         }
      }
      
      public function A_somersault2() : void
      {
         // method body index: 1471 method index: 1833
         if(dur == f.duration && f.last)
         {
            --dur;
         }
         if(this.IfLandSetATo(C._basic,C._final_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
      }
      
      public function A_rotate_end() : void
      {
         // method body index: 1472 method index: 1834
         this.rotateC = this.rotateC0;
         if(this.wasHorse)
         {
            this.xx = this.zz = 0;
            if(this.pR)
            {
               this.xx = spt.walkSpeedX * ag.speedXRate / 3;
            }
            else if(this.pL)
            {
               this.xx = -spt.walkSpeedX * ag.speedXRate / 3;
            }
            ax += this.xx;
            if(f.allowKeyTrigger && dur == f.duration)
            {
               if(rod == null || rod.ati == C._basic)
               {
                  facing = 1 - facing;
               }
            }
         }
      }
      
      public function A_final_land() : void
      {
         // method body index: 1473 method index: 1835
         if(!this.CheckAttack())
         {
            if(dur == f.duration && y >= landY)
            {
               if(!this.CheckDashAfterLand())
               {
                  if(this.CheckRollAfterLand())
                  {
                  }
               }
            }
         }
      }
      
      public function A_basic_guard() : void
      {
         // method body index: 1474 method index: 1836
         if(dur == f.duration && f.last)
         {
            --dur;
         }
         if(!this.CheckAttack())
         {
            if((this.keyP & C._kG) == C._kG || world.clock < lastGuard + 15)
            {
               return;
            }
            this.nextAi = C._stand;
         }
      }
      
      public function A_basic_catch() : void
      {
         // method body index: 1475 method index: 1837
         if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
         {
            if((ag.action[C._attack] as Array)[C._rid_catch_attack] == null)
            {
               return;
            }
            this.nextAi = C._rid_catch_attack;
            this.nextAti = C._attack;
            this.InsertDummyKeyS();
            if(facing == 0 && this.pR || facing == 1 && this.pL)
            {
               this.nextAi = C._rid_catch_forward_attack;
            }
            else if(this.pD)
            {
               this.nextAi = C._rid_catch_down_attack;
            }
            else if(this.pU)
            {
               this.nextAi = C._rid_catch_up_attack;
            }
         }
      }
      
      public function A_pick_item() : void
      {
         // method body index: 1476 method index: 1838
         if(dur == f.duration && f.last && y >= landY && (this.heavyAg != null || ite_t.ite_type == C._itemType_potion))
         {
            if((ag.action[C._basic] as Array)[C._picked_item] == null)
            {
               this.nextAgi = C._nor;
            }
            this.nextAi = C._picked_item;
            if(ite_t != null && !ite_t.deleted)
            {
               aList.push(new AttackingInfo(Global.atk_pick,ite_t,ix,ix,ix,iz,iy));
            }
         }
      }
      
      public function A_picked_item() : void
      {
         // method body index: 1477 method index: 1839
      }
      
      public function A_kneel() : void
      {
         // method body index: 1478 method index: 1840
         if(dur == f.duration && f.last)
         {
            if(!this.wasHorse)
            {
               dur = 0;
            }
         }
         this.CheckHP0();
      }
      
      public function A_attack1() : void
      {
         // method body index: 1479 method index: 1841
         if(f.allowKeyTrigger && (this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar"))
         {
            if(rid != null && this.keyS2 == "ga")
            {
               this.nextAti = C._attack;
               this.nextAi = C._down_attack;
            }
            else
            {
               if(!this.wasHorse)
               {
                  if(this.pL)
                  {
                     facing = 1;
                  }
                  else if(this.pR)
                  {
                     facing = 0;
                  }
               }
               if(cat != null && agi != C._cat && this.catchAg != null && rid == null)
               {
                  this.nextAgi = C._cat;
                  this.nextAti = C._attack;
                  this.nextAi = C._attack1;
               }
               else
               {
                  this.nextAti = C._attack;
                  this.nextAi = C._attack2;
               }
            }
            this.InsertDummyKeyS();
         }
      }
      
      public function A_attack2() : void
      {
         // method body index: 1480 method index: 1842
         if(f.allowKeyTrigger && (this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar"))
         {
            if(rid != null && this.keyS2 == "ga")
            {
               this.nextAti = C._attack;
               this.nextAi = C._down_attack;
            }
            else
            {
               if(!this.wasHorse)
               {
                  if(this.pL)
                  {
                     facing = 1;
                  }
                  else if(this.pR)
                  {
                     facing = 0;
                  }
               }
               if(cat != null && agi != C._cat && this.catchAg != null && rid == null)
               {
                  this.nextAgi = C._cat;
                  this.nextAti = C._attack;
                  this.nextAi = C._attack1;
               }
               else
               {
                  this.nextAti = C._attack;
                  this.nextAi = C._attack3;
               }
            }
            this.InsertDummyKeyS();
         }
      }
      
      public function A_attack3() : void
      {
         // method body index: 1481 method index: 1843
         if(f.allowKeyTrigger && (this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar"))
         {
            if(rid != null && this.keyS2 == "ga")
            {
               this.nextAti = C._attack;
               this.nextAi = C._down_attack;
            }
            else
            {
               if(!this.wasHorse)
               {
                  if(this.pL)
                  {
                     facing = 1;
                  }
                  else if(this.pR)
                  {
                     facing = 0;
                  }
               }
               if(cat != null && agi != C._cat && this.catchAg != null && rid == null)
               {
                  this.nextAgi = C._cat;
                  this.nextAti = C._attack;
                  this.nextAi = C._attack1;
               }
               else
               {
                  this.nextAti = C._attack;
                  this.nextAi = C._attack4;
               }
            }
            this.InsertDummyKeyS();
         }
      }
      
      public function A_attack4() : void
      {
         // method body index: 1482 method index: 1844
      }
      
      public function A_up_attack() : void
      {
         // method body index: 1483 method index: 1845
      }
      
      public function A_down_attack() : void
      {
         // method body index: 1484 method index: 1846
         if(rid != null && ite_t != null && !ite_t.deleted && ite_t.ite_type == C._itemType_potion && f.attack.length > 0)
         {
            aList.push(new AttackingInfo(Global.atk_pick,ite_t,ix,ix,(ix + ite_t.ix * 2) / 3,(iz + ite_t.iz * 2) / 3,(iy + ite_t.iy * 2) / 3));
         }
      }
      
      public function A_forward_attack() : void
      {
         // method body index: 1485 method index: 1847
      }
      
      public function A_jump_attack() : void
      {
         // method body index: 1486 method index: 1848
         if(agi != C._rid)
         {
            if(a.landAi != -1)
            {
               if(f.onGround)
               {
                  this.lfooty = 0;
               }
               else
               {
                  this.lfooty = f.footY;
               }
               if(vy >= 0 && y + this.lfooty >= landY)
               {
                  y = landY - this.lfooty;
                  this.nextAgi = a.landAgi;
                  this.nextAti = a.landAti;
                  this.nextAi = a.landAi;
                  this.MakeDustNow();
                  world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
               }
            }
            else if(this.IfLandSetATo(C._basic,C._jump_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
      }
      
      public function A_jump_up_attack() : void
      {
         // method body index: 1487 method index: 1849
         if(agi != C._rid)
         {
            if(this.IfLandSetATo(C._basic,C._jump_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
      }
      
      public function A_jump_down_attack() : void
      {
         // method body index: 1488 method index: 1850
         if(agi != C._rid)
         {
            if(this.IfLandSetATo(C._basic,C._jump_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
      }
      
      public function A_jump_forward_attack() : void
      {
         // method body index: 1489 method index: 1851
         if(agi != C._rid)
         {
            if(this.IfLandSetATo(C._basic,C._jump_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
      }
      
      public function A_dash_attack() : void
      {
         // method body index: 1490 method index: 1852
         if(agi != C._rid)
         {
            if(a.landAi != -1)
            {
               if(f.onGround)
               {
                  this.lfooty = 0;
               }
               else
               {
                  this.lfooty = f.footY;
               }
               if(vy >= 0 && y + this.lfooty >= landY)
               {
                  y = landY - this.lfooty;
                  this.nextAgi = a.landAgi;
                  this.nextAti = a.landAti;
                  this.nextAi = a.landAi;
                  this.MakeDustNow();
                  world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
               }
            }
            else if(this.IfLandSetATo(C._basic,C._dash_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
         else if(f.allowKeyTrigger && (this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar") && (rid.ati == C._basic && (rid.ai == C._run || rid.ai == C._jump_forward_start || rid.ai == C._jump_forward) || rid.ati == C._attack && rid.ai == C._run_attack))
         {
            if(rid != null && this.keyS2 == "ga")
            {
               this.nextAi = C._down_attack;
            }
            else
            {
               this.nextAi = C._rid_run_attack;
            }
            this.InsertDummyKeyS();
         }
      }
      
      public function A_dash_up_attack() : void
      {
         // method body index: 1491 method index: 1853
         if(agi != C._rid)
         {
            if(this.IfLandSetATo(C._basic,C._dash_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
      }
      
      public function A_dash_down_attack() : void
      {
         // method body index: 1492 method index: 1854
         if(agi != C._rid)
         {
            if(this.IfLandSetATo(C._basic,C._dash_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
      }
      
      public function A_dash_forward_attack() : void
      {
         // method body index: 1493 method index: 1855
         if(agi != C._rid)
         {
            if(this.IfLandSetATo(C._basic,C._dash_land))
            {
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            }
         }
      }
      
      public function A_dash_back_attack() : void
      {
         // method body index: 1494 method index: 1856
         if(this.IfLandSetATo(C._basic,C._dash_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
      }
      
      public function A_run_attack() : void
      {
         // method body index: 1495 method index: 1857
      }
      
      public function A_back_attack() : void
      {
         // method body index: 1496 method index: 1858
      }
      
      private function CheckRunAttack() : Boolean
      {
         // method body index: 1497 method index: 1859
         if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
         {
            if(ite != null)
            {
               if(ite.ite_type == C._itemType_heavy)
               {
                  if(this.TryGotoAction(C._attack,C._forward_attack))
                  {
                     this.InsertDummyKeyS();
                     return true;
                  }
                  return false;
               }
            }
            if(type == Spt.HORSE)
            {
               if(this.keyS3 == "dua" && (ag.action[C._attack] as Array)[C._up_attack] != null && (rod == null || rod.cat == null))
               {
                  this.nextAti = C._attack;
                  this.nextAi = C._up_attack;
                  this.InsertDummyKeyS();
                  return true;
               }
               if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
               {
                  if((ag.action[C._attack] as Array)[C._run_attack] != null)
                  {
                     this.nextAti = C._attack;
                     this.nextAi = C._run_attack;
                     this.InsertDummyKeyS();
                     return true;
                  }
               }
               return false;
            }
            if(ite_t != null && ite_t.ite_type == C._itemType_potion && rid == null && cat == null && ite == null)
            {
               this.MakeDust();
               vx /= 4;
               vz /= 4;
               world.PlaySfx(G.sfxRun_stop,ix,iy,iz,!quiet);
               this.nextAi = C._pick_item;
               this.InsertDummyKeyS();
               return true;
            }
            if(this.TryGotoAction(C._attack,C._run_attack))
            {
               this.InsertDummyKeyS();
               if((ag.action[this.nextAti] as Array)[this.nextAi] == (ag.action[this.nextAti] as Array)[C._attack1])
               {
                  this.nextAi = C._attack1;
               }
               return true;
            }
         }
         return false;
      }
      
      public function A_rotate() : void
      {
         // method body index: 1498 method index: 1860
         if(dur == f.duration && f.last)
         {
            if(this.rotateC > 0 && (cat != null || ite != null))
            {
               mp -= 20;
               if(mp < 0)
               {
                  mp = 0;
               }
               --this.rotateC;
               this.nextAti = C._attack;
               this.nextAi = C._rotate;
            }
            else if(this.keyS1 == "g" && mp > 20 && this.rotateC > this.rotateCmin && (cat != null || ite != null))
            {
               mp -= 20;
               --this.rotateC;
               this.InsertDummyKeyS();
               this.nextAti = C._attack;
               this.nextAi = C._rotate;
            }
            else
            {
               this.nextAti = C._nor;
               this.nextAi = C._rotate_end;
            }
         }
         else
         {
            this.xx = this.zz = 0;
            if(this.pR && facing == 0)
            {
               this.xx = spt.walkSpeedX * ag.speedXRate;
            }
            else if(this.pL && facing == 1)
            {
               this.xx = -spt.walkSpeedX * ag.speedXRate;
            }
            if(this.pU)
            {
               this.zz = -spt.walkSpeedX * ag.speedXRate * this.zDiv;
            }
            else if(this.pD)
            {
               this.zz = spt.walkSpeedX * ag.speedXRate * this.zDiv;
            }
            if(this.xx != 0 && this.zz != 0)
            {
               this.xx *= this.diaDiv;
               this.zz *= this.diaDiv;
            }
            x += this.xx / 2;
            z += this.zz / 2;
         }
      }
      
      public function A_hit1() : void
      {
         // method body index: 1499 method index: 1861
      }
      
      public function A_hit2() : void
      {
         // method body index: 1500 method index: 1862
      }
      
      public function A_hit3() : void
      {
         // method body index: 1501 method index: 1863
         if(dur == f.duration && f.last)
         {
            if((ag.action[C._hurt] as Array)[C._dizzy] == null)
            {
               this.nextAgi = C._nor;
            }
            this.nextAi = C._dizzy;
         }
      }
      
      public function A_hit1_back() : void
      {
         // method body index: 1502 method index: 1864
      }
      
      public function A_hit2_back() : void
      {
         // method body index: 1503 method index: 1865
      }
      
      public function A_hit3_back() : void
      {
         // method body index: 1504 method index: 1866
         if(dur == f.duration && f.last)
         {
            if((ag.action[C._hurt] as Array)[C._dizzy] == null)
            {
               this.nextAgi = C._nor;
            }
            this.nextAi = C._dizzy;
         }
      }
      
      public function A_fall1_4() : void
      {
         // method body index: 1505 method index: 1867
         if(sfxGuard == World.sfxTypeIceGuard && hp <= 0)
         {
            stun = 0;
            selfStun = 0;
            SetA(C._nor,C._hurt,C._lie);
            this.A_lie();
            return;
         }
         dur = 0;
         if(float > 0)
         {
            if(y > landY - 400 && vy > -30)
            {
               vy -= 14;
            }
            vx /= 1.05;
            vz /= 1.05;
         }
         if(vy < this.fall1y)
         {
            if(ai != C._fall1)
            {
               this.nextAi = C._fall1;
            }
         }
         else if(vy < this.fall2y)
         {
            if(ai != C._fall2)
            {
               this.nextAi = C._fall2;
            }
         }
         else if(vy < this.fall3y)
         {
            if(ai != C._fall3)
            {
               this.nextAi = C._fall3;
            }
         }
         else if(ai != C._fall4)
         {
            this.nextAi = C._fall4;
         }
         if(float < 30)
         {
            this.CheckBreakFall();
         }
         this.CheckFall5();
      }
      
      public function A_fall_back1_2() : void
      {
         // method body index: 1506 method index: 1868
         if(sfxGuard == World.sfxTypeIceGuard && hp <= 0)
         {
            stun = 0;
            selfStun = 0;
            SetA(C._nor,C._hurt,C._lie);
            this.A_lie();
            return;
         }
         dur = 0;
         if(vy < this.fall1y)
         {
            if(ai != C._fall_back1)
            {
               this.nextAi = C._fall_back1;
            }
         }
         else if(vy < this.fall2y)
         {
            if(ai != C._fall_back2)
            {
               this.nextAi = C._fall_back2;
            }
         }
         else if(vy < this.fall3y)
         {
            if(ai != C._fall3)
            {
               this.nextAi = C._fall3;
            }
         }
         else if(ai != C._fall4)
         {
            this.nextAi = C._fall4;
         }
         this.CheckBreakFall();
         this.CheckFall5();
      }
      
      public function CheckBreakFall() : void
      {
         // method body index: 1507 method index: 1869
         if(dizzy < 0)
         {
            return;
         }
         if(hp > 0 && stun == 0 && fall < World.allowBreakFall && (this.keyS1 == "j" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "rr" || this.keyS2 == "ll" || this.keyS2 == "dd" || this.keyS2 == "uu" || this.con >= 0 && this.keyL[7] > world.clock - 15 && (this.keyS3 == "rul" || this.keyS3 == "rdl") || this.con >= 0 && this.keyL[7] > world.clock - 15 && (this.keyS3 == "lul" || this.keyS3 == "ldl")))
         {
            if(this.TryGotoAction(C._hurt,C._breakfall))
            {
               useAb = false;
               fire = 0;
               thunder = 0;
               if(float == 0)
               {
                  hsd = 0;
               }
               float = 0;
               o = 0;
               if(facing == 0)
               {
                  if(vx > -this.bfVx)
                  {
                     vx = -this.bfVx;
                  }
                  if(this.pU || this.keyS1 == "u")
                  {
                     vx *= this.diaDiv;
                     vz = vx * this.zDiv;
                  }
                  else if(this.pD || this.keyS1 == "d")
                  {
                     vx *= this.diaDiv;
                     vz = -vx * this.zDiv;
                  }
               }
               else if(facing == 1)
               {
                  if(vx < this.bfVx)
                  {
                     vx = this.bfVx;
                  }
                  if(this.pU || this.keyS1 == "u")
                  {
                     vx *= this.diaDiv;
                     vz = -vx * this.zDiv;
                  }
                  else if(this.pD || this.keyS1 == "d")
                  {
                     vx *= this.diaDiv;
                     vz = vx * this.zDiv;
                  }
               }
               if(vy > this.bfVy)
               {
                  vy = this.bfVy;
               }
               world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
               st -= stJumpDeducted * spt.st_rate;
               this.st_s = 0;
               if(st < 0)
               {
                  st = 0;
               }
            }
            this.InsertDummyKeyS();
         }
      }
      
      public function CheckFall5() : void
      {
         // method body index: 1508 method index: 1870
         if(y + f.footY >= landY && vy >= 0)
         {
            if(vx < -20)
            {
               vx = (vx - -20) / 2 + -20;
            }
            else if(vx > 20)
            {
               vx = (vx - 20) / 2 + 20;
            }
            y = landY - 1;
            useAb = false;
            fire = 0;
            thunder = 0;
            o = 0;
            if(vy > this.rebThes || ai >= C._fall_spin1 && ai <= C._fall_spin3)
            {
               vy = this.rebVy;
               stun = this.rebStun;
               this.nextAi = C._fall5;
               if(Boolean(Global.storyMode && (team == 0 && !isSoldier || storyO != null && (storyO.lie_invincible || world.grpForBoss[storyO.grp]) && diff < 3)) || Boolean(Global.vsMode && diff > 0 && !isSoldier) || Global.battleMode && diff > 0 && bt_troop != null && bt_troop.troop_type == C._troopType_hero)
               {
                  if(invC >= 0 && hp > 1.5)
                  {
                     invC = 60;
                     if(x < world.left + 250 && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training))
                     {
                        if(world.left > 1000)
                        {
                           world.left -= 1000;
                        }
                        if(world.right > world.sclX2 + 1000)
                        {
                           world.right -= 1000;
                        }
                     }
                  }
               }
               world.PlaySfx(G.sfxFall,ix,iy,iz,!quiet);
            }
            else
            {
               brk = brk0;
               brkin = 0;
               fall = 0;
               if(dizzy > 0)
               {
                  dizzy = 0;
               }
               this.nextAi = C._lie;
               if(Boolean(Global.storyMode && (team == 0 && !isSoldier || storyO != null && (storyO.lie_invincible || world.grpForBoss[storyO.grp]) && diff < 3)) || Boolean(Global.vsMode && diff > 0 && !isSoldier) || Global.battleMode && diff > 0 && bt_troop != null && bt_troop.troop_type == C._troopType_hero)
               {
                  if(invC >= 0 && hp > 1.5)
                  {
                     invC = 40;
                     if(x < world.left + 250 && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training))
                     {
                        if(world.left > 1000)
                        {
                           world.left -= 1000;
                        }
                        if(world.right > world.sclX2 + 1000)
                        {
                           world.right -= 1000;
                        }
                     }
                  }
               }
               world.PlaySfx(G.sfxFall,ix,iy,iz,!quiet);
            }
            this.MakeDustNow();
         }
      }
      
      public function A_fall5() : void
      {
         // method body index: 1509 method index: 1871
         if(sfxGuard == World.sfxTypeIceGuard && hp <= 0)
         {
            stun = 0;
            selfStun = 0;
            SetA(C._nor,C._hurt,C._lie);
            this.A_lie();
            return;
         }
         dur = 0;
         if(stun == 0 && vy > this.fall6y)
         {
            this.nextAi = C._fall6;
         }
      }
      
      public function A_fall6() : void
      {
         // method body index: 1510 method index: 1872
         dur = 0;
         if(this.IfLandSetATo(C._hurt,C._lie))
         {
            if(Boolean(Global.storyMode && (team == 0 && !isSoldier || storyO != null && (storyO.lie_invincible || world.grpForBoss[storyO.grp]) && diff < 3)) || Boolean(Global.vsMode && diff > 0 && !isSoldier) || Global.battleMode && diff > 0 && bt_troop != null && bt_troop.troop_type == C._troopType_hero)
            {
               if(invC >= 0 && hp > 1.5)
               {
                  invC = 40;
               }
            }
            o = 0;
            brk = brk0;
            brkin = 0;
            fall = 0;
            if(dizzy > 0)
            {
               dizzy = 0;
            }
            world.PlaySfx(G.sfxFall,ix,iy,iz,!quiet);
         }
      }
      
      public function A_fall7() : void
      {
         // method body index: 1511 method index: 1873
      }
      
      public function A_fall8() : void
      {
         // method body index: 1512 method index: 1874
      }
      
      public function A_fall_spin1() : void
      {
         // method body index: 1513 method index: 1875
         this.CheckFall5();
         if(vy > this.spin2y)
         {
            this.nextAi = C._fall_spin2;
         }
      }
      
      public function A_fall_spin2() : void
      {
         // method body index: 1514 method index: 1876
         this.CheckFall5();
      }
      
      public function A_fall_spin3() : void
      {
         // method body index: 1515 method index: 1877
         this.CheckFall5();
      }
      
      public function A_breakfall() : void
      {
         // method body index: 1516 method index: 1878
         if(this.pD && vz < spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 2)
         {
            vz += spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 10;
         }
         else if(this.pU && vz > -spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 2)
         {
            vz -= spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 10;
         }
         if(this.IfLandSetATo(C._nor,C._jump_land))
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
         }
      }
      
      private function TryGotoAction(param1:int, param2:int) : Boolean
      {
         // method body index: 1517 method index: 1879
         if((ag.action[param1] as Array)[param2] != null)
         {
            this.InsertDummyKeyS();
            this.nextAti = param1;
            this.nextAi = param2;
            return true;
         }
         if((this.normalAg.action[param1] as Array)[param2] != null)
         {
            this.InsertDummyKeyS();
            this.nextAgi = C._nor;
            this.nextAti = param1;
            this.nextAi = param2;
            return true;
         }
         return false;
      }
      
      public function GetUpInvc() : void
      {
         // method body index: 1518 method index: 1880
         if(!isSoldier)
         {
            if(Global.storyMode)
            {
               if(hp > 1.5)
               {
                  if(con >= 0)
                  {
                     if(diff == 3)
                     {
                        if(invC > -90)
                        {
                           invC = -90;
                        }
                     }
                     else if(diff == 2)
                     {
                        if(invC > -60)
                        {
                           invC = -60;
                        }
                     }
                     else if(diff == 1)
                     {
                        if(invC > -30)
                        {
                           invC = -30;
                        }
                     }
                     else if(invC > -30)
                     {
                        invC = -30;
                     }
                  }
                  else if(cloneParent == null)
                  {
                     if(Boolean(storyO != null) && (Boolean(storyO.lie_invincible || world.grpForBoss[storyO.grp])) && diff < 3)
                     {
                        invC = 10;
                     }
                     else
                     {
                        invC = 0;
                     }
                  }
                  else
                  {
                     invC = 0;
                  }
               }
            }
            else if(hp > 1.5)
            {
               if(con >= 0)
               {
                  if(diff > 0)
                  {
                     if(invC > -30)
                     {
                        invC = -30;
                     }
                  }
                  else if(invC >= 0)
                  {
                     invC = 0;
                  }
               }
               else if(cloneParent == null)
               {
                  invC = 10;
               }
               else
               {
                  invC = 0;
               }
            }
         }
      }
      
      public function A_lie() : void
      {
         // method body index: 1519 method index: 1881
         if(hp <= 0)
         {
            hp = 0;
            ++dieCounter;
            if(sfxGuard == World.sfxTypeIceGuard && dieCounter < 150)
            {
               dieCounter = 120;
            }
            if(dieCounter >= 120)
            {
               if(dieCounter == 120)
               {
                  invC = -30;
                  ii = wobj.length - 1;
                  while(ii >= 0)
                  {
                     oo = wobj[ii] as Obj;
                     if(oo.cloneParent == this)
                     {
                        oo.hp = 0;
                        if(oo.ati != C._hurt || oo.ai != C._lie)
                        {
                           oo.SetA(C._nor,C._hurt,C._fall1);
                           if(oo.vy > -30)
                           {
                              oo.vy = -30;
                           }
                        }
                     }
                     --ii;
                  }
               }
               if(sfxGuard == World.sfxTypeIceGuard && dieCounter < 150)
               {
                  this.CreateIcePieces();
                  dieCounter = 151;
               }
            }
            else
            {
               if(this.have_fall_action || f.last)
               {
                  dieCounter = 119;
               }
               if(Global.vsMode)
               {
                  if(isSoldier)
                  {
                     if(team >= 0 && team < 4 && ml != null && ml.reserved_remain > 0 && world.winWaitC == 0)
                     {
                        if(world.rebornQueueTime[team] < world.clock)
                        {
                           world.rebornQueueTime[team] = world.clock + 24;
                           this.rebornTime = world.clock + 24;
                        }
                        else
                        {
                           world.rebornQueueTime[team] += 24;
                           this.rebornTime = world.rebornQueueTime[team];
                        }
                     }
                  }
               }
            }
            if(!die)
            {
               if(con >= 0 && Global.connecting && ml != null)
               {
               }
               die = true;
            }
            st = 0;
            mp = 0;
            if(dur == f.duration && f.last)
            {
               --dur;
            }
            return;
         }
         if(st < mSt)
         {
            st += 2;
         }
         if(dur == f.duration && f.last)
         {
            this.GetUpInvc();
            this.nextAi = C._getup;
            hsd = 0;
            world.PlaySfx(G.sfxRun_stop,ix,iy,iz,!quiet);
         }
         if(dizzy >= 0)
         {
            if(this.keyS1 == "j" && dizzy >= 0 && uks[this.keyS3] == null && uks[this.keyS4] == null)
            {
               hsd = 0;
               this.TryGotoAction(C._hurt,C._lie_turn);
            }
            else if(this.keyS2 == "uu")
            {
               if(this.TryGotoAction(C._hurt,C._lie_roll_up))
               {
                  st -= stRollDeducted * spt.st_rate;
                  this.st_s = 0;
                  if(st < 0)
                  {
                     st = 0;
                  }
                  if(!isSoldier)
                  {
                     if(con >= 0 && Global.storyMode)
                     {
                        if(diff == 3)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 2)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 1)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                        else if(diff == 0)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                     }
                     else if(con >= 0)
                     {
                        this.invCwhenDoneRoll = -60;
                     }
                     else
                     {
                        this.invCwhenDoneRoll = 10;
                     }
                     if(hp < 1.5)
                     {
                        this.invCwhenDoneRoll = 0;
                        this.invC2whenDoneRoll = 0;
                     }
                  }
               }
            }
            else if(this.keyS2 == "dd")
            {
               if(this.TryGotoAction(C._hurt,C._lie_roll_down))
               {
                  st -= stRollDeducted * spt.st_rate;
                  this.st_s = 0;
                  if(st < 0)
                  {
                     st = 0;
                  }
                  if(!isSoldier)
                  {
                     if(con >= 0 && Global.storyMode)
                     {
                        if(diff == 3)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 2)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 1)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                        else if(diff == 0)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                     }
                     else if(con >= 0)
                     {
                        this.invCwhenDoneRoll = -60;
                     }
                     else
                     {
                        this.invCwhenDoneRoll = 10;
                     }
                     if(hp < 1.5)
                     {
                        this.invCwhenDoneRoll = 0;
                        this.invC2whenDoneRoll = 0;
                     }
                  }
               }
            }
            else if(this.keyS2 == "ll" || this.con >= 0 && this.keyL[7] > world.clock - 15 && (this.keyS3 == "lul" || this.keyS3 == "ldl"))
            {
               if(this.TryGotoAction(C._basic,C._roll))
               {
                  st -= stRollDeducted * spt.st_rate;
                  this.st_s = 0;
                  if(st < 0)
                  {
                     st = 0;
                  }
                  if(rid == null)
                  {
                     facing = 1 - facing;
                  }
                  if(!isSoldier)
                  {
                     if(con >= 0 && Global.storyMode)
                     {
                        if(diff == 3)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 2)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 1)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                        else if(diff == 0)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                     }
                     else if(con >= 0)
                     {
                        this.invCwhenDoneRoll = -60;
                     }
                     else
                     {
                        this.invCwhenDoneRoll = 10;
                     }
                     if(hp < 1.5)
                     {
                        this.invCwhenDoneRoll = 0;
                        this.invC2whenDoneRoll = 0;
                     }
                  }
               }
            }
            else if(this.keyS2 == "rr" || this.con >= 0 && this.keyL[7] > world.clock - 15 && (this.keyS3 == "rur" || this.keyS3 == "rdr"))
            {
               if(this.TryGotoAction(C._basic,C._roll))
               {
                  st -= stRollDeducted * spt.st_rate;
                  this.st_s = 0;
                  if(st < 0)
                  {
                     st = 0;
                  }
                  if(!isSoldier)
                  {
                     if(con >= 0 && Global.storyMode)
                     {
                        if(diff == 3)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 2)
                        {
                           this.invCwhenDoneRoll = -60;
                        }
                        else if(diff == 1)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                        else if(diff == 0)
                        {
                           this.invCwhenDoneRoll = -30;
                        }
                     }
                     else if(con >= 0)
                     {
                        this.invCwhenDoneRoll = -60;
                     }
                     else
                     {
                        this.invCwhenDoneRoll = 10;
                     }
                     if(hp < 1.5)
                     {
                        this.invCwhenDoneRoll = 0;
                        this.invC2whenDoneRoll = 0;
                     }
                  }
               }
            }
         }
      }
      
      public function A_getup() : void
      {
         // method body index: 1520 method index: 1882
         useAb = false;
      }
      
      public function A_lie_roll() : void
      {
         // method body index: 1521 method index: 1883
         this.MakeDust();
         this.xx = this.zz = 0;
         if(f.allowKeyTrigger)
         {
            if(this.keyS1 == "a" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "au" || this.keyS2 == "ad" || this.keyS2 == "al" || this.keyS2 == "ar")
            {
               if(ite_t != null && !ite_t.deleted && ite_t.ite_type == C._itemType_potion)
               {
                  aList.push(new AttackingInfo(Global.atk_pick,ite_t,ix,ix,ix,iz,iy));
                  this.InsertDummyKeyS();
               }
            }
            if(this.pR)
            {
               this.xx = spt.runSpeedX * ag.speedXRate;
            }
            else if(this.pL)
            {
               this.xx = -spt.runSpeedX * ag.speedXRate;
            }
            if(ai == C._lie_roll_up)
            {
               this.zz = -spt.walkSpeedX * ag.speedXRate * this.zDiv;
            }
            else
            {
               this.zz = spt.walkSpeedX * ag.speedXRate * this.zDiv;
            }
            if(this.xx != 0 && this.zz != 0)
            {
               this.xx *= this.diaDiv;
               this.zz *= this.diaDiv;
            }
            x += this.xx;
            z += this.zz;
         }
         else
         {
            if(invC > 0)
            {
               invC = 0;
            }
            if(this.invCwhenDoneRoll < 0)
            {
               if(invC > this.invCwhenDoneRoll && hp > 1.5)
               {
                  invC = this.invCwhenDoneRoll;
               }
               this.invCwhenDoneRoll = 0;
               hsd = 0;
            }
            else if(this.invCwhenDoneRoll > 0)
            {
               if(invC < this.invCwhenDoneRoll && hp > 1.5)
               {
                  invC = this.invCwhenDoneRoll;
               }
               this.invCwhenDoneRoll = 0;
               hsd = 0;
            }
            if(this.invC2whenDoneRoll > 0)
            {
               if(hp > 1.5)
               {
                  invC2 = this.invC2whenDoneRoll;
               }
               this.invC2whenDoneRoll = 0;
               hsd = 0;
            }
         }
      }
      
      public function A_lie_turn() : void
      {
         // method body index: 1522 method index: 1884
         if(f.allowKeyTrigger || dur >= f.duration - 1 && f.last)
         {
            if((this.keyS1 == "j" && uks[this.keyS3] == null && uks[this.keyS4] == null || this.keyS2 == "dd" || this.keyS2 == "uu") && (ag.action[C._basic] as Array)[C._dash] != null)
            {
               if(this.pR)
               {
                  facing = 0;
               }
               else if(this.pL)
               {
                  facing = 1;
               }
               this.nextAti = C._basic;
               this.DashStarted();
            }
            else if(this.CheckSomerSault())
            {
               this.nextAti = C._basic;
            }
            else if(this.CheckRollAfterLand())
            {
               this.nextAti = C._basic;
            }
         }
      }
      
      public function A_lie_hit() : void
      {
         // method body index: 1523 method index: 1885
      }
      
      public function A_breakguard() : void
      {
         // method body index: 1524 method index: 1886
         if(vx < -1 && facing == 1)
         {
            facing = 0;
         }
         else if(vx > 1 && facing == 0)
         {
            facing = 1;
         }
         if(vx < -7 || vx > 7)
         {
            this.MakeDust();
         }
      }
      
      public function A_breakguard_sky() : void
      {
         // method body index: 1525 method index: 1887
         if(vx < -1 && facing == 1)
         {
            facing = 0;
         }
         else if(vx > 1 && facing == 0)
         {
            facing = 1;
         }
         if(rid == null && dur == f.duration && f.last)
         {
            --dur;
         }
         if(y + f.footY >= landY && vy >= 0)
         {
            world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
            this.MakeDustNow();
            if(facing == 0 && vx < -5 || facing == 1 && vx > 5)
            {
               this.TryGotoAction(C._hurt,C._breakguard);
               if(facing == 0)
               {
                  if(vx > -45)
                  {
                     vx = -45;
                  }
               }
               else if(vx < 45)
               {
                  vx = 45;
               }
            }
            else if(this.TryGotoAction(C._basic,C._final_land))
            {
               if(agi == C._cat && cat == null || agi == C._hea && ite == null)
               {
                  this.nextAgi = C._nor;
               }
            }
         }
      }
      
      public function A_stepback() : void
      {
         // method body index: 1526 method index: 1888
      }
      
      public function A_dizzy() : void
      {
         // method body index: 1527 method index: 1889
         fall = 200;
         if(dizzy > 45)
         {
            dizzy = 45;
         }
         if(dizzy == 0)
         {
            brk = brk0;
            brkin = 0;
            fall = 0;
            if(dizzy > 0)
            {
               dizzy = 0;
            }
            this.nextAti = C._basic;
            this.nextAi = C._stand;
         }
      }
      
      public function A_caught() : void
      {
         // method body index: 1528 method index: 1890
      }
      
      public function A_caught_struggle() : void
      {
         // method body index: 1529 method index: 1891
      }
      
      public function A_caught_hit() : void
      {
         // method body index: 1530 method index: 1892
      }
      
      public function A_fall_hit_wall() : void
      {
         // method body index: 1531 method index: 1893
      }
      
      public function CreateIcePieces() : void
      {
         // method body index: 1532 method index: 1894
         world.PlaySfx(G.sfxIce2,ix,iy,iz,!quiet);
         pi = World.icePieceF;
         while(pi < World.icePieceF + 3)
         {
            pj = 0;
            while(pj < 2)
            {
               newObj = world.AddObjT(pi,x,z,y,facing,1,null,true);
               newObj.gravitable = true;
               newObj.vy = (Global.r[Global.rp++ % 5000] as Number) * 15 - 35;
               newObj.vx = ((Global.r[Global.rp++ % 5000] as Number) * 50 - 25) * dir;
               newObj.vo = ((Global.r[Global.rp++ % 5000] as Number) * 5 + 1) * dir;
               newObj.y += newObj.vy * 2;
               newObj.x += newObj.vx * 8;
               newObj.o += newObj.vo * 5;
               newObj.landY = landY;
               dir = -dir;
               ++pj;
            }
            pj = 0;
            while(pj < 2)
            {
               newObj = world.AddObjT(pi,x,z,y,facing,1,null,true);
               newObj.gravitable = true;
               newObj.vy = (Global.r[Global.rp++ % 5000] as Number) * 20 - 60;
               newObj.vx = ((Global.r[Global.rp++ % 5000] as Number) * 30 - 15) * dir;
               newObj.vo = ((Global.r[Global.rp++ % 5000] as Number) * 5 + 1) * dir;
               newObj.y += newObj.vy * 2;
               newObj.x += newObj.vx * 8;
               newObj.o += newObj.vo * 5;
               newObj.landY = landY;
               dir = -dir;
               ++pj;
            }
            ++pi;
         }
      }
      
      public function CreateIcePieces2() : void
      {
         // method body index: 1533 method index: 1895
         pi = World.icePieceF + 1;
         while(pi < World.icePieceF + 3)
         {
            if(Global.r[Global.rp++] as Number > 0.5)
            {
               newObj = world.AddObjT(pi,x,z,y,facing,1,null,true);
               newObj.gravitable = true;
               newObj.vy = (Global.r[Global.rp++ % 5000] as Number) * 15 - 35;
               newObj.vx = ((Global.r[Global.rp++ % 5000] as Number) * 50 - 25) * dir;
               newObj.vo = ((Global.r[Global.rp++ % 5000] as Number) * 5 + 1) * dir;
               newObj.y += newObj.vy * 2;
               newObj.x += newObj.vx * 8;
               newObj.o += newObj.vo * 5;
               newObj.landY = landY;
               dir = -dir;
            }
            else
            {
               newObj = world.AddObjT(pi,x,z,y,facing,1,null,true);
               newObj.gravitable = true;
               newObj.vy = (Global.r[Global.rp++ % 5000] as Number) * 20 - 60;
               newObj.vx = ((Global.r[Global.rp++ % 5000] as Number) * 30 - 15) * dir;
               newObj.vo = ((Global.r[Global.rp++ % 5000] as Number) * 5 + 1) * dir;
               newObj.y += newObj.vy * 2;
               newObj.x += newObj.vx * 8;
               newObj.o += newObj.vo * 5;
               newObj.landY = landY;
               dir = -dir;
            }
            ++pi;
         }
      }
      
      public function A_fall_ice() : void
      {
         // method body index: 1534 method index: 1896
         if(ice == 0 || hp <= 0)
         {
            if(hp <= 0)
            {
               hp = 0;
            }
            o = 0;
            if(vy > -40)
            {
               vy = -40;
            }
            if(this.have_fall_action)
            {
               this.nextAi = C._fall1;
            }
            else if(hp <= 0)
            {
               this.nextAi = C._lie;
            }
            else
            {
               this.nextAi = C._hit1;
            }
            ice = 30;
            this.CreateIcePieces();
         }
      }
      
      public function A_fall_fire() : void
      {
         // method body index: 1535 method index: 1897
         if(!useAb)
         {
            this.catB = f.body[0] as Body;
            if(this.catB != null)
            {
               ab.x1 = this.catB.x1;
               ab.x2 = this.catB.x2;
               ab.y1 = this.catB.y1;
               ab.y2 = this.catB.y2;
               ab.z1 = this.catB.z1;
               ab.z2 = this.catB.z2;
               useAb = true;
            }
         }
         if(dur == f.duration && f.last)
         {
            this.nextAi = C._fall_fire;
         }
         if(vy < this.fall1y)
         {
            o = 0;
         }
         else if(vy < this.fall2y)
         {
            o = -15;
         }
         else if(vy < this.fall3y)
         {
            o = -30;
         }
         else
         {
            o = -45;
         }
         this.MakeBurnSmoke();
         this.CheckBreakFall();
         if(fire == 0)
         {
            this.MakeBurnSmoke3();
         }
         else
         {
            this.CheckFall5();
            if(fire == 0)
            {
               this.MakeBurnSmoke3Land();
            }
         }
      }
      
      public function A_fall_thunder() : void
      {
         // method body index: 1536 method index: 1898
         if(!useAb)
         {
            this.catB = f.body[0] as Body;
            if(this.catB != null)
            {
               ab.x1 = this.catB.x1;
               ab.x2 = this.catB.x2;
               ab.y1 = this.catB.y1;
               ab.y2 = this.catB.y2;
               ab.z1 = this.catB.z1;
               ab.z2 = this.catB.z2;
               useAb = true;
            }
         }
         if(dur == f.duration && f.last)
         {
            this.nextAi = C._fall_thunder;
         }
         if(vy < this.fall1y)
         {
            o = 0;
         }
         else if(vy < this.fall2y)
         {
            o = -15;
         }
         else if(vy < this.fall3y)
         {
            o = -30;
         }
         else
         {
            o = -45;
         }
         this.CheckBreakFall();
         if(thunder > 0)
         {
            this.CheckFall5();
         }
      }
      
      override public function ToActionHit(param1:int) : void
      {
         // method body index: 1537 method index: 1899
         this.CheckIceBreak();
         if((ag.action[C._hurt] as Array)[param1] == null)
         {
            if((this.normalAg.action[C._hurt] as Array)[param1] == null)
            {
               return;
            }
            this.fAgi = C._nor;
         }
         else if(this.fAgi == C._cat && cat == null || this.fAgi == C._hea && ite == null)
         {
            this.fAgi = C._nor;
         }
         else
         {
            this.fAgi = agi;
         }
         if(cau == null)
         {
            this.nextAgi = this.fAgi;
            this.nextAti = C._hurt;
            this.nextAi = param1;
            SetA(this.nextAgi,this.nextAti,this.nextAi);
         }
         else
         {
            vx = vy = vz = 0;
         }
         if(sfxHurt > -1 && Math.random() < 0.2)
         {
            world.PlaySfx(sfxHurt,ix,iy,iz,!quiet);
         }
      }
      
      public function CheckIceBreak() : void
      {
         // method body index: 1538 method index: 1900
         if(sfxGuard == World.sfxTypeIceGuard)
         {
            this.CreateIcePieces2();
         }
         if(ati == C._hurt && ai == C._fall_ice)
         {
            this.CreateIcePieces();
            ice = 50;
         }
      }
      
      override public function ToActionFall(param1:int) : void
      {
         // method body index: 1539 method index: 1901
         this.CheckIceBreak();
         if(ati == C._hurt && ai == C._lie)
         {
            SetA(agi,ati,C._fall5);
            return;
         }
         if((ag.action[C._hurt] as Array)[param1] == null)
         {
            if((this.normalAg.action[C._hurt] as Array)[param1] == null)
            {
               return;
            }
            this.fAgi = C._nor;
         }
         else
         {
            this.fAgi = agi;
         }
         if(cau != null)
         {
            if(cau.cat == this && !cau.deleted)
            {
               cau.cat = null;
            }
            cau = null;
            stunAgi = this.fAgi;
            stunAti = C._hurt;
            stunAi = param1;
         }
         else
         {
            if(rid != null)
            {
               rid = null;
            }
            if(ite != null)
            {
               if(ite.hdr == this && !ite.deleted)
               {
                  ite.hdr = null;
               }
               ite = null;
            }
            this.nextAgi = this.fAgi;
            this.nextAti = C._hurt;
            this.nextAi = param1;
            SetA(this.nextAgi,this.nextAti,this.nextAi);
         }
         fall = World.fallhit3 + 1;
         if(sfxHurt > -1 && Math.random() < 0.5)
         {
            world.PlaySfx(sfxHurt,ix,iy,iz,!quiet);
         }
      }
      
      override public function ToActionIce() : void
      {
         // method body index: 1540 method index: 1902
         if(ice > 0 || fire > 0 || invC2 > 0)
         {
            ice = 10;
         }
         else
         {
            ice = 80;
         }
         if(hsd > 220)
         {
            if(invC >= -40 && hp > 1.5)
            {
               invC = 40;
            }
            ice = 10;
         }
         if((ag.action[C._hurt] as Array)[C._fall_ice] == null)
         {
            if((this.normalAg.action[C._hurt] as Array)[C._fall_ice] == null)
            {
               return;
            }
            this.fAgi = C._nor;
         }
         else
         {
            this.fAgi = agi;
         }
         if(cau != null)
         {
            if(cau.cat == this && !cau.deleted)
            {
               cau.cat = null;
            }
            cau = null;
         }
         else
         {
            if(rid != null)
            {
               rid = null;
            }
            if(ite != null)
            {
               if(ite.hdr == this && !ite.deleted)
               {
                  ite.hdr = null;
               }
               ite = null;
            }
            this.nextAgi = this.fAgi;
            this.nextAti = C._hurt;
            this.nextAi = C._fall_ice;
            o = 0;
            SetA(this.nextAgi,this.nextAti,this.nextAi);
         }
         if(sfxHurt > -1 && Math.random() < 0.5)
         {
            world.PlaySfx(sfxHurt,ix,iy,iz,!quiet);
         }
      }
      
      override public function ToActionFire(param1:int) : void
      {
         // method body index: 1541 method index: 1903
         this.CheckIceBreak();
         if(hsd > 220)
         {
            if(invC >= -40 && hp > 1.5)
            {
               invC = 40;
            }
         }
         if(fire == 0)
         {
            this.MakeBurnSmoke3();
         }
         if(vx > 2 && facing == 0)
         {
            facing = 1;
         }
         else if(vx < -2 && facing == 1)
         {
            facing = 0;
         }
         if(fire < param1)
         {
            fire = param1;
         }
         if((ag.action[C._hurt] as Array)[C._fall_fire] == null)
         {
            if((this.normalAg.action[C._hurt] as Array)[C._fall_fire] == null)
            {
               return;
            }
            this.fAgi = C._nor;
         }
         else
         {
            this.fAgi = agi;
         }
         if(cau != null)
         {
            if(cau.cat == this && !cau.deleted)
            {
               cau.cat = null;
            }
            cau = null;
         }
         else
         {
            if(rid != null)
            {
               rid = null;
            }
            if(ite != null)
            {
               if(ite.hdr == this && !ite.deleted)
               {
                  ite.hdr = null;
               }
               ite = null;
            }
            this.nextAgi = this.fAgi;
            this.nextAti = C._hurt;
            this.nextAi = C._fall_fire;
            o = 0;
            SetA(this.nextAgi,this.nextAti,this.nextAi);
         }
         fall = World.fallhit3 + 1;
         if(sfxHurt > -1 && Math.random() < 0.5)
         {
            world.PlaySfx(sfxHurt,ix,iy,iz,!quiet);
         }
      }
      
      override public function ToActionThunder(param1:int) : void
      {
         // method body index: 1542 method index: 1904
         this.CheckIceBreak();
         if(hsd > 220)
         {
            if(invC >= -40 && hp > 1.5)
            {
               invC = 40;
            }
         }
         if(vx > 2 && facing == 0)
         {
            facing = 1;
         }
         else if(vx < -2 && facing == 1)
         {
            facing = 0;
         }
         if(thunder < param1)
         {
            thunder = param1;
         }
         if((ag.action[C._hurt] as Array)[C._fall_thunder] == null)
         {
            if((this.normalAg.action[C._hurt] as Array)[C._fall_thunder] == null)
            {
               return;
            }
            this.fAgi = C._nor;
         }
         else
         {
            this.fAgi = agi;
         }
         if(cau != null)
         {
            if(cau.cat == this && !cau.deleted)
            {
               cau.cat = null;
            }
            cau = null;
         }
         else
         {
            if(rid != null)
            {
               rid = null;
            }
            if(ite != null)
            {
               if(ite.hdr == this && !ite.deleted)
               {
                  ite.hdr = null;
               }
               ite = null;
            }
            this.nextAgi = this.fAgi;
            this.nextAti = C._hurt;
            this.nextAi = C._fall_thunder;
            o = 0;
            SetA(this.nextAgi,this.nextAti,this.nextAi);
         }
         fall = World.fallhit3 + 1;
         if(sfxHurt > -1 && Math.random() < 0.5)
         {
            world.PlaySfx(sfxHurt,ix,iy,iz,!quiet);
         }
      }
      
      override public function ToActionGuard(param1:int) : void
      {
         // method body index: 1543 method index: 1905
         if((ag.action[C._hurt] as Array)[param1] == null)
         {
            if((this.normalAg.action[C._hurt] as Array)[param1] == null)
            {
               return;
            }
            stunAgi = C._nor;
         }
         else
         {
            stunAgi = agi;
         }
         stunAti = C._hurt;
         stunAi = param1;
         if(sfxHurt > -1 && Math.random() < 0.2)
         {
            world.PlaySfx(sfxHurt,ix,iy,iz,!quiet);
         }
         if(facing == 0)
         {
            if(vx > -20)
            {
               vx = -20;
            }
         }
         else if(vx < 20)
         {
            vx = 20;
         }
      }
      
      public function SetKeyS() : void
      {
         // method body index: 1544 method index: 1906
         if(facing == 0)
         {
            this.keyS = this.keyS_r;
         }
         else
         {
            this.keyS = this.keyS_l;
         }
         if(this.keyL[9] > world.clock - 15)
         {
            this.keyS1 = this.keyS.substr(9,1);
            if(this.keyL[8] > world.clock - 15)
            {
               this.keyS2 = this.keyS.substr(8,2);
            }
            else
            {
               this.keyS2 = "";
            }
         }
         else
         {
            this.keyS1 = this.keyS2 = "";
         }
         if(this.keyS1 == "u" || this.keyS1 == "d")
         {
            this.keyS3 = this.keyS.substr(6,3);
            this.keyS4 = this.keyS.substr(5,4);
         }
         else if(this.keyS1 == "l" || this.keyS1 == "r")
         {
            if(this.keyS2 == "ur" || this.keyS2 == "dr" || this.keyS2 == "ul" || this.keyS2 == "dl")
            {
               this.keyS3 = this.keyS.substr(5,3);
               this.keyS4 = this.keyS.substr(4,4);
            }
            else
            {
               this.keyS3 = this.keyS.substr(6,3);
               this.keyS4 = this.keyS.substr(5,4);
            }
         }
         else
         {
            this.keyS3 = this.keyS.substr(7,3);
            this.keyS4 = this.keyS.substr(6,4);
         }
         this.keyS5 = this.keyS.substr(5,5);
      }
      
      public function CheckKeySTimeout() : void
      {
         // method body index: 1545 method index: 1907
         if(this.keyL[9] > world.clock - 15)
         {
            if(this.keyL[8] <= world.clock - 15)
            {
               this.keyS2 = "";
            }
         }
         else
         {
            this.keyS1 = this.keyS2 = "";
         }
      }
      
      public function SetKeyP() : void
      {
         // method body index: 1546 method index: 1908
         this.pU = this.pD = false;
         if((this.keyP & C._kU) == C._kU && (this.keyP & C._kD) != C._kD)
         {
            this.pU = true;
         }
         else if((this.keyP & C._kD) == C._kD && (this.keyP & C._kU) != C._kU)
         {
            this.pD = true;
         }
         this.pL = this.pR = false;
         if((this.keyP & C._kL) == C._kL && (this.keyP & C._kR) != C._kR)
         {
            this.pL = true;
         }
         else if((this.keyP & C._kR) == C._kR && (this.keyP & C._kL) != C._kL)
         {
            this.pR = true;
         }
      }
      
      override public function Delete() : void
      {
         // method body index: 1547 method index: 1909
         super.Delete();
         if(world != null)
         {
            world.RemoveObjFromObjAndObjZ(this);
         }
         this.ReleaseAll();
      }
      
      private function A_Custom() : void
      {
         // method body index: 1548 method index: 1910
         if(a.mpBurn > 0 && mp <= 0 && f.last)
         {
            this.nextAgi = a.nextAgi;
            this.nextAti = a.nextAti;
            this.nextAi = a.nextAi;
            return;
         }
         if(agi == C._cat && f.cat != null && f.attack.length == 0 && cat == null)
         {
            if(y >= landY)
            {
               this.nextAi = C._stand;
               this.nextAti = C._basic;
               this.nextAgi = C._nor;
            }
            else
            {
               this.nextAi = C._jump;
               this.nextAti = C._basic;
               this.nextAgi = C._nor;
            }
            return;
         }
         if(f.vx != 0 && a.special == C._spec_runVx)
         {
            this.xx = this.zz = 0;
            if(facing == 0)
            {
               this.xx = f.vx;
               if(this.pL && a.nextAi != -1)
               {
                  this.nextAgi = a.nextAgi;
                  this.nextAti = a.nextAti;
                  this.nextAi = a.nextAi;
               }
            }
            else
            {
               this.xx = -f.vx;
               if(this.pR && a.nextAi != -1)
               {
                  this.nextAgi = a.nextAgi;
                  this.nextAti = a.nextAti;
                  this.nextAi = a.nextAi;
               }
            }
            if(f.fSpec != C._fSpec_notDz)
            {
               if(this.pU)
               {
                  this.zz = -f.vx * this.zDiv;
                  this.xx *= this.diaDiv;
               }
               else if(this.pD)
               {
                  this.zz = f.vx * this.zDiv;
                  this.zz *= this.diaDiv;
               }
            }
            vx = this.xx;
            vz = this.zz;
            this.MakeDust();
         }
         else if(a.special == C._spec_jumpDxy)
         {
            if(con >= 0 || this.tg == null)
            {
               if(this.pR && vx < spt.jumpSpeedX * ag.speedXRate)
               {
                  vx += spt.jumpSpeedX * ag.speedXRate / 10;
               }
               else if(this.pL && vx > -spt.jumpSpeedX * ag.speedXRate)
               {
                  vx -= spt.jumpSpeedX * ag.speedXRate / 10;
               }
               if(this.pD && vz < spt.jumpSpeedX * ag.speedXRate * this.diaDiv)
               {
                  vz += spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 10;
               }
               else if(this.pU && vz > -spt.jumpSpeedX * ag.speedXRate * this.diaDiv)
               {
                  vz -= spt.jumpSpeedX * ag.speedXRate * this.diaDiv / 10;
               }
            }
            else
            {
               this.tgdx = this.tg.x - x;
               this.tgdz = this.tg.z - z;
               if(this.tgdx > spt.jumpSpeedX * ag.speedXRate * 7)
               {
                  vx = spt.jumpSpeedX * ag.speedXRate;
               }
               else if(this.tgdx < -spt.jumpSpeedX * ag.speedXRate * 7)
               {
                  vx = -spt.jumpSpeedX * ag.speedXRate;
               }
               else
               {
                  vx = this.tgdx / 7;
               }
               if(this.tgdz > spt.jumpSpeedX * ag.speedXRate * this.diaDiv * 7)
               {
                  vz = spt.jumpSpeedX * ag.speedXRate * this.diaDiv;
               }
               else if(this.tgdz < -spt.jumpSpeedX * ag.speedXRate * this.diaDiv * 7)
               {
                  vz = -spt.jumpSpeedX * ag.speedXRate * this.diaDiv;
               }
               else
               {
                  vz = this.tgdz / 7;
               }
            }
         }
         if(f.fSpec != 0)
         {
            if(f.fSpec == C._fSpec_findTg && con >= 0)
            {
               this.FindTg();
            }
         }
         if(a.landAi != -1)
         {
            if(this.IfLandSetATo(a.landAti,a.landAi))
            {
               this.nextAgi = a.landAgi;
               world.PlaySfx(G.sfxRun2,ix,iy,iz,!quiet);
               this.MakeDustNow();
               CheckClearAedList();
            }
         }
      }
      
      public function FindTg() : void
      {
         // method body index: 1549 method index: 1911
         this.tg = null;
         shtp = 999999;
         ii = wobj.length - 1;
         while(ii >= 0)
         {
            oo = wobj[ii] as Obj;
            if(oo != null && oo != this)
            {
               if(oo.type == Spt.HUMAN && (oo.ai != C._kneel || oo.ati != C._basic) || oo.ite_type >= C._itemType_castle && (oo as ObjI).dura0 > 0)
               {
                  if(oo.team != team && Boolean((region[bt_region] as Bg_region).near[oo.bt_region]))
                  {
                     tempi = Math.abs(oo.x - x) + Math.abs(oo.z - z);
                     if(tempi < shtp)
                     {
                        shtp = tempi;
                        this.tg = oo;
                     }
                  }
               }
            }
            --ii;
         }
      }
      
      public function HorseRebornBeneathOwner() : void
      {
         // method body index: 1550 method index: 1912
         type = spt.type;
         ix = x = this.horseOwner.x;
         iz = z = this.horseOwner.z;
         iy = y = this.horseOwner.y;
         vx = vy = vz = 0;
         obsx = 0;
         facing = this.horseOwner.facing;
         hp = this.mHp;
         mp = this.mMp;
         st = this.mSt;
         invC = -30;
         dieCounter = 0;
         die = false;
         rod = this.horseOwner;
         this.horseOwner.rid = this;
         team = this.horseOwner.team;
         aTeam = this.horseOwner.team;
         world.AddObjToObj(this);
         SetA(C._nor,C._basic,C._stand);
         this.horseOwner.SetA(C._rid,C._basic,C._rid_get_on);
      }
      
      override public function Run() : void
      {
         // method body index: 1551 method index: 1913
         if(dieCounter > 0)
         {
            if(dieCounter == 151 && this.type == Spt.HUMAN && cloneParent == null)
            {
               if(team > 0)
               {
                  ++world.enemyKilledCount;
                  if(Global.get_potion_every_defeat > 0 && world.enemyKilledCount % Global.get_potion_every_defeat == 0 && (Global.manlist[0] as ManList).mlo != null)
                  {
                     this.newObjI = world.AddObjI(Global.iteHash[con < 0 ? ((Global.manlist[0] as ManList).mlo.hp > (Global.manlist[0] as ManList).mlo.mHp * 0.5 ? "potion_blue" : "potion_red") : (world.mliOurBackup.length > 0 ? "potion_blue" : "potion_red")] as int,C._ground,x,z,y,0,1);
                  }
               }
               if(team == 0 && Global.playing_mode == C.mode_vs)
               {
                  rr = Global.r[Global.rp++ % 5000] as Number;
                  this.newObjI = world.AddObjI(Global.iteHash[(Global.manlist[0] as ManList).mlo.hp > (Global.manlist[0] as ManList).mlo.mHp * 0.5 ? "potion_blue" : "potion_red"] as int,C._ground,x,z,y,0,1);
               }
               if(x < world.left + 250 && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training))
               {
                  if(world.left > 1000)
                  {
                     world.left -= 1000;
                  }
                  if(world.right > world.sclX2 + 1000)
                  {
                     world.right -= 1000;
                  }
               }
            }
            if(dieCounter > 150)
            {
               if(this.inObj)
               {
                  if(!(dieCounter < 185 && Global.vsMode && team > 0 && world.objComputerBackup.length > 0 && cloneParent == null))
                  {
                     world.RemoveObjFromObj(this);
                  }
               }
               if(Global.vsMode)
               {
                  if(ml != null && ml.reserved_remain > 0 && world.winWaitC == 0 && world.clock > this.rebornTime)
                  {
                     this.rebornNearHero = null;
                     this.rebornShortestDist = 999999;
                     ii = wobj.length - 1;
                     while(ii >= 0)
                     {
                        oo = wobj[ii] as Obj;
                        if(oo != null && oo.team == this.team && oo != this && oo.type == Spt.HUMAN)
                        {
                           if(!oo.isSoldier)
                           {
                              if(oo == commanderObj)
                              {
                                 this.rebornNearHero = oo as ObjH;
                                 break;
                              }
                              this.rebornDist = Math.abs(x - oo.x) + Math.abs(z - oo.z);
                              if(this.rebornDist < this.rebornShortestDist)
                              {
                                 this.rebornShortestDist = this.rebornDist;
                                 this.rebornNearHero = oo as ObjH;
                              }
                           }
                        }
                        --ii;
                     }
                     if(this.rebornNearHero != null)
                     {
                        if(commanderObj == null || commanderObj.die)
                        {
                           commanderObj = this.rebornNearHero;
                        }
                        if(this.goAI == cmd_Stay || this.goAI == cmd_GoThere)
                        {
                           ix = x = (Global.r[Global.rp++ % 5000] as Number) * 320 - 160 + this.gox;
                           iz = z = (Global.r[Global.rp++ % 5000] as Number) * 160 - 80 + this.goz;
                        }
                        else
                        {
                           ix = x = (Global.r[Global.rp++ % 5000] as Number) * 320 - 160 + this.rebornNearHero.x;
                           iz = z = (Global.r[Global.rp++ % 5000] as Number) * 160 - 80 + this.rebornNearHero.z;
                        }
                        --ml.reserved_remain;
                        hp = this.mHp;
                        mp = this.mMp;
                        st = this.mSt;
                        invC = -5;
                        dieCounter = 0;
                        die = false;
                        iy = -500;
                        y = -500;
                        SetA(C._nor,C._basic,C._jump);
                        world.AddObjToObj(this);
                        if(this.ownHorse != null && this.ownHorse.dieCounter > 0)
                        {
                           this.ownHorse.dieCounter = 300;
                        }
                     }
                     else if(world.rebornQueueTime[team] < world.clock)
                     {
                        world.rebornQueueTime[team] = world.clock + 24;
                        this.rebornTime = world.clock + 24;
                     }
                     else
                     {
                        world.rebornQueueTime[team] += 24;
                        this.rebornTime = world.rebornQueueTime[team];
                     }
                  }
                  else if(this.horseOwner != null && this.horseOwner.hp > 0)
                  {
                     if(this.horseOwner.ai <= C._run && this.horseOwner.agi <= C._gua && this.horseOwner.ati == C._basic)
                     {
                        ++dieCounter;
                        if(dieCounter > 300)
                        {
                           if(this.horseOwner.storyO != null && (Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training) && (this.horseOwner.storyO.h == "ot" || this.horseOwner.storyO.h == "pt" || (this.horseOwner.storyO.h == "om" || this.horseOwner.storyO.h == "pm")))
                           {
                              world.last_dragon_time = world.clock;
                              this.HorseRebornBeneathOwner();
                           }
                           else
                           {
                              this.HorseRebornBeneathOwner();
                           }
                        }
                     }
                  }
                  else
                  {
                     if(dieCounter == 151 && this.type == Spt.HUMAN && cloneParent == null && !this.wasHorse)
                     {
                        temps = Global.GetWord("font" + team) + Global.GetWordSN(spt.id) + Global.GetWord("fontc") + Global.GetWord("isbeaten");
                        if(team > 0 && world.objComputerBackup.length > 0)
                        {
                           tempO = world.objComputerBackup.shift();
                           world.obj.push(tempO);
                           world.objZ.push(tempO);
                           tempO.inObj = true;
                           tempO.inObjZ = true;
                           tempO.ix = this.ix;
                           if((Global.manlist[0] as ManList).mlo != null && (Global.manlist[0] as ManList).mlo.x > this.ix)
                           {
                              tempO.ix -= 2700;
                           }
                           else
                           {
                              tempO.ix += 2700;
                           }
                           tempO.x = tempO.ix;
                           tempO.z = tempO.iz = this.iz;
                           tempO.y = tempO.iy = -500;
                           tempO.SetA(C._nor,C._basic,C._jump);
                           if(tempO.ml != null)
                           {
                              tempO.ml.shownUp = true;
                           }
                           G.SeeIfChangeBGM(tempO.spt.id,tempO.app);
                           temps += Global.GetWord("font" + team) + Global.GetWordSN(tempO.spt.id) + Global.GetWord("fontc") + Global.GetWord("comesin");
                           G.AddGameLog(temps);
                           temps = null;
                           if(world.objComputerBackup.length <= 0)
                           {
                              G.AddGameLog(Global.GetWord("font" + team) + Global.GetWord("enemybackup0") + Global.GetWord("fontc"));
                           }
                           tempO = null;
                        }
                        if(team == 0)
                        {
                           if(world.mliOurBackup.length > 0)
                           {
                              tempj = this.ml.i;
                              tempi2 = this.con;
                              tempi = world.mliOurBackup.shift();
                              (Global.manlist[tempi] as ManList).con = tempi2;
                              (Global.manlist[tempi] as ManList).i = tempj;
                              (Global.manlist[tempj] as ManList).con = -1;
                              (Global.manlist[tempj] as ManList).i = tempi;
                              Global.tempManList = Global.manlist[tempi] as ManList;
                              Global.manlist[tempi] = Global.manlist[tempj] as ManList;
                              Global.manlist[tempj] = Global.tempManList;
                              (Global.manlist[tempj] as ManList).newly_take_over = true;
                              (Global.manlist[tempj] as ManList).shownUp = true;
                              tempO = (Global.manlist[tempj] as ManList).mlo;
                              world.obj.push(tempO);
                              world.objZ.push(tempO);
                              tempO.inObj = true;
                              tempO.inObjZ = true;
                              tempO.ix = this.ix;
                              tempO.facing = this.facing;
                              tempO.invC = -100;
                              tempO.con = tempi2;
                              tempO.keyP_changed = true;
                              tempO.LabelBig = 100;
                              tempO.x = tempO.ix;
                              tempO.z = tempO.iz = this.iz;
                              tempO.y = tempO.iy = -500;
                              tempO.SetA(C._nor,C._basic,C._jump);
                              ii = wobj.length - 1;
                              while(ii >= 0)
                              {
                                 ooh = wobj[ii] as ObjH;
                                 if(ooh != null && ooh.team == this.team && ooh != this && ooh.type == Spt.HUMAN && ooh.commanderObj == this)
                                 {
                                    ooh.commanderObj = tempO;
                                 }
                                 --ii;
                              }
                              temps += Global.GetWord("font" + team) + Global.GetWordSN(tempO.spt.id) + Global.GetWord("fontc") + Global.GetWord("comesin");
                              G.AddGameLog(temps);
                              temps = null;
                              if(world.mliOurBackup.length <= 0)
                              {
                                 G.AddGameLog(Global.GetWord("font" + team) + Global.GetWord("webackup0") + Global.GetWord("fontc"));
                              }
                              this.con = -1;
                              Global.SetStrDef(this);
                              Global.SetStrDef(tempO);
                              tempO = null;
                              Global.tempManList = null;
                           }
                           else if(con >= 0)
                           {
                              this.rebornShortestDist = 999999;
                              tempi = -1;
                              ii = 1;
                              while(ii < Global.manlist.length)
                              {
                                 if((Global.manlist[ii] as ManList).exist && (Global.manlist[ii] as ManList).team == 0 && (Global.manlist[ii] as ManList).mlo != null && (Global.manlist[ii] as ManList).mlo.inObj && (Global.manlist[ii] as ManList).mlo.hp > 0)
                                 {
                                    oo = (Global.manlist[ii] as ManList).mlo;
                                    this.rebornDist = Math.abs(x - oo.x) + Math.abs(z - oo.z);
                                    if(this.rebornDist < this.rebornShortestDist)
                                    {
                                       this.rebornShortestDist = this.rebornDist;
                                       tempi = ii;
                                    }
                                    oo = null;
                                 }
                                 ++ii;
                              }
                              if(tempi != -1)
                              {
                                 (Global.manlist[tempi] as ManList).con = 0;
                                 (Global.manlist[0] as ManList).con = -1;
                                 Global.tempManList = Global.manlist[tempi] as ManList;
                                 Global.manlist[tempi] = Global.manlist[0] as ManList;
                                 Global.manlist[0] = Global.tempManList;
                                 (Global.manlist[0] as ManList).newly_take_over = true;
                                 tempO = (Global.manlist[0] as ManList).mlo;
                                 tempO.invC = -100;
                                 tempO.con = 0;
                                 tempO.keyP_changed = true;
                                 tempO.LabelBig = 100;
                                 ii = wobj.length - 1;
                                 while(ii >= 0)
                                 {
                                    ooh = wobj[ii] as ObjH;
                                    if(ooh != null && ooh.team == this.team && ooh != this && ooh.type == Spt.HUMAN && ooh.commanderObj == this)
                                    {
                                       ooh.commanderObj = tempO;
                                    }
                                    --ii;
                                 }
                                 temps += Global.GetWord("font" + team) + Global.GetWord("playernowtakeover0") + Global.GetWord("fontc") + Global.GetWord("playernowtakeover1") + Global.GetWord("font" + team) + Global.GetWordSN(tempO.spt.id) + Global.GetWord("fontc") + Global.GetWord("playernowtakeover2");
                                 G.AddGameLog(temps);
                                 temps = null;
                                 this.con = -1;
                                 Global.SetStrDef(this);
                                 Global.SetStrDef(tempO);
                              }
                              tempO = null;
                              Global.tempManList = null;
                           }
                        }
                        if(Global.gamesetup_card == C.card_4 && team == 0 && Global.pow[spt.id] != null)
                        {
                           oo = null;
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              if(wobj[ii] as Obj != null && (wobj[ii] as Obj).team == this.team && wobj[ii] as Obj != this && (wobj[ii] as Obj).type == Spt.HUMAN)
                              {
                                 oo = wobj[ii] as Obj;
                                 if(Global.pow[oo.spt.id] != null)
                                 {
                                    if(oo.mpu < 20 * 33)
                                    {
                                       oo.mpu = 20 * 33;
                                    }
                                    if(oo.hp_add < 125)
                                    {
                                       oo.hp_add = 125;
                                    }
                                 }
                              }
                              --ii;
                           }
                           if(oo != null)
                           {
                              if(temps != null)
                              {
                                 G.AddGameLog(temps);
                                 temps = null;
                              }
                              G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                           }
                           oo = null;
                        }
                        else if(Global.cr[spt.id] != null)
                        {
                           oo = null;
                           temps2 = null;
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              if(wobj[ii] as Obj != null && (wobj[ii] as Obj).team == this.team && (wobj[ii] as Obj).type == Spt.HUMAN && Global.cr[spt.id][(wobj[ii] as Obj).spt.id] == true)
                              {
                                 oo = wobj[ii] as Obj;
                                 if(Global.pow[oo.spt.id] != null && oo.hp > 0 && oo.cloneParent == null)
                                 {
                                    if(oo.mpu < 18 * 33 && oo.mp_add < 200)
                                    {
                                       oo.mpu = 20 * 33;
                                       if(temps != null)
                                       {
                                          G.AddGameLog(temps);
                                          temps = null;
                                       }
                                       if(temps2 == null)
                                       {
                                          temps2 = Global.GetWord("font" + team) + Global.GetWord("sorrow") + Global.GetWordSN(oo.spt.id);
                                       }
                                       else
                                       {
                                          temps2 += ", " + Global.GetWordSN(oo.spt.id);
                                       }
                                    }
                                 }
                              }
                              --ii;
                           }
                           if(temps2 != null)
                           {
                              G.AddGameLog(temps2 + Global.GetWord("sorrow2") + Global.GetWord("fontc"));
                              temps2 = null;
                           }
                           oo = null;
                        }
                        if(temps != null)
                        {
                           G.AddGameLog(temps);
                           temps = null;
                        }
                     }
                     ++dieCounter;
                  }
               }
               else if(Global.storyMode)
               {
                  if(this.horseOwner != null)
                  {
                     if(this.horseOwner.hp <= 0)
                     {
                        if(this.horseOwner.storyO == null || !this.horseOwner.storyO.toHire)
                        {
                           if(this.horseOwner.ownHorse == this)
                           {
                              this.horseOwner.ownHorse = null;
                           }
                           this.horseOwner = null;
                        }
                     }
                     else if(this.horseOwner.hp > 0 && this.horseOwner.ai <= C._run && this.horseOwner.agi <= C._gua && this.horseOwner.ati == C._basic)
                     {
                        ++dieCounter;
                        if(dieCounter > 300)
                        {
                           this.HorseRebornBeneathOwner();
                        }
                     }
                  }
                  else if(dieCounter == 9999)
                  {
                     if(hp <= 0)
                     {
                        hp = 1;
                     }
                     die = false;
                     dieCounter = 0;
                     if(y < 0)
                     {
                        SetA(C._nor,C._basic,C._jump);
                     }
                     else
                     {
                        SetA(C._nor,C._basic,C._stand);
                     }
                     if(!inObj)
                     {
                        inObj = true;
                        world.obj.push(this);
                     }
                     if(!inObjZ)
                     {
                        inObjZ = true;
                        world.objZ.push(this);
                     }
                  }
                  else
                  {
                     if(this.ownHorse != null && (storyO == null || !storyO.toHire))
                     {
                        if(this.ownHorse.horseOwner == this)
                        {
                           return;
                        }
                        this.ownHorse = null;
                     }
                     if(storyO != null)
                     {
                        if(storyO.toHire)
                        {
                           if(this.horseLife > 1)
                           {
                              this.rebornNearHero = null;
                              this.rebornShortestDist = 999999;
                              ii = wobj.length - 1;
                              while(ii >= 0)
                              {
                                 oo = wobj[ii] as Obj;
                                 if(oo != null && oo.team == this.team && oo != this && oo.type == Spt.HUMAN)
                                 {
                                    if(!oo.isSoldier)
                                    {
                                       if(oo == commanderObj)
                                       {
                                          this.rebornNearHero = oo as ObjH;
                                          break;
                                       }
                                       this.rebornDist = Math.abs(x - oo.x) + Math.abs(z - oo.z);
                                       if(this.rebornDist < this.rebornShortestDist)
                                       {
                                          this.rebornShortestDist = this.rebornDist;
                                          this.rebornNearHero = oo as ObjH;
                                       }
                                    }
                                 }
                                 --ii;
                              }
                              if(this.rebornNearHero != null)
                              {
                                 if(commanderObj == null || commanderObj.die)
                                 {
                                    commanderObj = this.rebornNearHero;
                                 }
                                 if(this.goAI == cmd_Stay || this.goAI == cmd_GoThere)
                                 {
                                    ix = x = (Global.r[Global.rp++ % 5000] as Number) * 320 - 160 + this.gox;
                                    iz = z = (Global.r[Global.rp++ % 5000] as Number) * 160 - 80 + this.goz;
                                 }
                                 else
                                 {
                                    ix = x = (Global.r[Global.rp++ % 5000] as Number) * 320 - 160 + this.rebornNearHero.x;
                                    iz = z = (Global.r[Global.rp++ % 5000] as Number) * 160 - 80 + this.rebornNearHero.z;
                                 }
                                 if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
                                 {
                                    if(ix > world.sclX - 600)
                                    {
                                       ix = world.sclX - 600;
                                    }
                                    if(ix < world.left + 200)
                                    {
                                       ix = world.left + 200;
                                    }
                                    x = ix;
                                 }
                                 --this.horseLife;
                                 hp = this.mHp;
                                 mp = this.mMp;
                                 st = this.mSt;
                                 invC = -5;
                                 if(!spt.isSoldier)
                                 {
                                    if(this.horseLife > 1)
                                    {
                                       displayName = (storyO.n == null ? spt.name : storyO.n) + " x " + this.horseLife;
                                    }
                                    else
                                    {
                                       displayName = storyO.n == null ? spt.name : storyO.n;
                                    }
                                 }
                                 else if(this.horseLife > 1)
                                 {
                                    displayName = "x " + this.horseLife;
                                 }
                                 else
                                 {
                                    displayName = "";
                                 }
                                 this.GenNameBitmap();
                                 dieCounter = 0;
                                 die = false;
                                 iy = -500;
                                 y = -500;
                                 SetA(C._nor,C._basic,C._jump);
                                 world.AddObjToObj(this);
                                 if(this.ownHorse != null && this.ownHorse.dieCounter > 0)
                                 {
                                    this.ownHorse.dieCounter = 300;
                                 }
                              }
                              else
                              {
                                 this.horseLife = 0;
                              }
                           }
                           else
                           {
                              this.horseLife = 0;
                           }
                        }
                        else
                        {
                           if(Boolean(storyO != null) && Boolean(world.grpForBoss[storyO.grp]) && (storyO.hp >= 100 || Global.playing_mode != C.mode_story || spt.id != "taylor" || Global.playing_act != 3))
                           {
                              temps = Global.GetWord("defeatboss") + Global.GetWord("font" + team) + Global.GetWordSN(spt.id) + Global.GetWord("defeatboss2") + Global.GetWord("fontc");
                              G.AddGameLog(temps);
                              temps = null;
                              if(world.last_hire_t != world.clock)
                              {
                                 (G.sfx[G.sfxHireTroop] as Sfx).Play(Global.soundVol,0);
                                 world.last_hire_t = world.clock;
                              }
                           }
                           if(Global.cr[spt.id] != null)
                           {
                              oo = null;
                              temps2 = null;
                              ii = wobj.length - 1;
                              while(ii >= 0)
                              {
                                 if(wobj[ii] as Obj != null && (wobj[ii] as Obj).team == this.team && (wobj[ii] as Obj).type == Spt.HUMAN && Global.cr[spt.id][(wobj[ii] as Obj).spt.id] == true)
                                 {
                                    oo = wobj[ii] as Obj;
                                    if(Global.pow[oo.spt.id] != null && oo.hp > 0 && oo.cloneParent == null)
                                    {
                                       if(oo.mpu < 18 * 33 && oo.mp_add < 200)
                                       {
                                          oo.mpu = 20 * 33;
                                          if(temps != null)
                                          {
                                             G.AddGameLog(temps);
                                             temps = null;
                                          }
                                          if(temps2 == null)
                                          {
                                             temps2 = Global.GetWord("font" + team) + Global.GetWord("sorrow") + Global.GetWordSN(oo.spt.id);
                                          }
                                          else
                                          {
                                             temps2 += ", " + Global.GetWordSN(oo.spt.id);
                                          }
                                       }
                                    }
                                 }
                                 --ii;
                              }
                              if(temps2 != null)
                              {
                                 G.AddGameLog(temps2 + Global.GetWord("sorrow2") + Global.GetWord("fontc"));
                                 temps2 = null;
                              }
                              oo = null;
                           }
                           if(world.grpReserved[storyO.grp] as int <= 0 && storyO.po != null)
                           {
                              if(storyO.po == "potion_red" && world.last_red_potion + 990 < world.clock || storyO.po == "potion_blue" && world.last_blue_potion + 330 < world.clock || storyO.po == "potion_puppet_hp" && world.last_puppet_hp + 990 < world.clock || storyO.po != "potion_red" && storyO.po != "potion_puppet_hp" && storyO.po != "potion_blue")
                              {
                                 this.newObjI = world.AddObjI(Global.iteHash[storyO.po] as int,C._ground,x,z,y,0,1);
                                 if(storyO.po == "potion_red")
                                 {
                                    world.last_red_potion = world.clock;
                                 }
                                 if(storyO.po == "potion_puppet_hp")
                                 {
                                    world.last_puppet_hp = world.clock;
                                 }
                                 if(storyO.po == "potion_blue")
                                 {
                                    world.last_blue_potion = world.clock;
                                 }
                              }
                           }
                           else if(Global.r[Global.rp++ % 5000] as Number < 1 / ((5 - diff) * 4 + 2))
                           {
                              rr = Global.r[Global.rp++ % 5000] as Number;
                              if(rr < 0.75 && world.last_red_potion + 990 < world.clock || rr >= 0.75 && world.last_blue_potion + 330 < world.clock)
                              {
                                 this.newObjI = world.AddObjI(Global.iteHash[rr < 0.75 ? "potion_red" : "potion_blue"] as int,C._ground,x,z,y,0,1);
                                 if(rr < 0.75)
                                 {
                                    world.last_red_potion = world.clock;
                                 }
                                 else
                                 {
                                    world.last_blue_potion = world.clock;
                                 }
                              }
                           }
                           if(world.grpReserved[storyO.grp] as int > 0)
                           {
                              world.grpReserved[storyO.grp] = (world.grpReserved[storyO.grp] as int) - spt.soldierQ;
                              if(world.grpReserved[storyO.grp] < 0)
                              {
                                 world.grpReserved[storyO.grp] = 0;
                              }
                              this.StoryObjReborn(false);
                              world.AddObjToObj(this);
                           }
                           else
                           {
                              storyO = null;
                           }
                           world.need_check_enemy = true;
                        }
                     }
                     if(con < 0)
                     {
                        if(storyO == null && !recy)
                        {
                           recy = true;
                           world.RemoveObjFromObjZ(this);
                           if(this.ml == null)
                           {
                              world.AddObjToObjRecy(this);
                           }
                        }
                     }
                  }
                  if(team == 0 && (storyO == null || !storyO.toHire) && !this.wasHorse)
                  {
                     if(dieCounter == 150 + 1)
                     {
                        temps = Global.GetWord("font" + team) + Global.GetWordSN(spt.id) + Global.GetWord("fontc") + Global.GetWord("isbeaten");
                        if(ml != null && world.mliOurBackup.length > 0)
                        {
                           tempj = this.ml.i;
                           tempi2 = this.con;
                           tempi = world.mliOurBackup.shift();
                           (Global.manlist[tempi] as ManList).con = tempi2;
                           (Global.manlist[tempi] as ManList).i = tempj;
                           (Global.manlist[tempj] as ManList).con = -1;
                           (Global.manlist[tempj] as ManList).i = tempi;
                           Global.tempManList = Global.manlist[tempi] as ManList;
                           Global.manlist[tempi] = Global.manlist[tempj] as ManList;
                           Global.manlist[tempj] = Global.tempManList;
                           (Global.manlist[tempj] as ManList).newly_take_over = true;
                           (Global.manlist[tempj] as ManList).shownUp = true;
                           tempO = (Global.manlist[tempj] as ManList).mlo;
                           world.obj.push(tempO);
                           world.objZ.push(tempO);
                           tempO.inObj = true;
                           tempO.inObjZ = true;
                           tempO.ix = this.ix;
                           tempO.facing = this.facing;
                           tempO.invC = -100;
                           tempO.con = tempi2;
                           tempO.keyP_changed = true;
                           tempO.LabelBig = 100;
                           tempO.x = tempO.ix;
                           tempO.z = tempO.iz = this.iz;
                           tempO.y = tempO.iy = -500;
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              ooh = wobj[ii] as ObjH;
                              if(ooh != null && ooh.team == this.team && ooh != this && ooh.type == Spt.HUMAN && ooh.commanderObj == this)
                              {
                                 ooh.commanderObj = tempO;
                              }
                              --ii;
                           }
                           tempO.SetA(C._nor,C._basic,C._jump);
                           temps += Global.GetWord("font" + team) + Global.GetWordSN(tempO.spt.id) + Global.GetWord("fontc") + Global.GetWord("comesin");
                           G.AddGameLog(temps);
                           temps = null;
                           if(world.mliOurBackup.length <= 0)
                           {
                              G.AddGameLog(Global.GetWord("font" + team) + Global.GetWord("webackup0") + Global.GetWord("fontc"));
                           }
                           this.con = -1;
                           Global.SetStrDef(this);
                           Global.SetStrDef(tempO);
                           tempO = null;
                           Global.tempManList = null;
                           world.PlaySfx(G.sfxHeal,ix,iy,iz,true);
                           if(Global.playing_mode == C.mode_story || Global.playing_mode == C.mode_mission)
                           {
                              world.PlusLifesAfterDead(0);
                           }
                        }
                        else if(con >= 0)
                        {
                           this.rebornShortestDist = 999999;
                           tempi = -1;
                           ii = 1;
                           while(ii < Global.manlist.length)
                           {
                              if((Global.manlist[ii] as ManList).exist && (Global.manlist[ii] as ManList).team == 0 && (Global.manlist[ii] as ManList).mlo != null && (Global.manlist[ii] as ManList).mlo.inObj && (Global.manlist[ii] as ManList).mlo.hp > 0)
                              {
                                 oo = (Global.manlist[ii] as ManList).mlo;
                                 this.rebornDist = Math.abs(x - oo.x) + Math.abs(z - oo.z);
                                 if(this.rebornDist < this.rebornShortestDist)
                                 {
                                    this.rebornShortestDist = this.rebornDist;
                                    tempi = ii;
                                 }
                                 oo = null;
                              }
                              ++ii;
                           }
                           if(tempi != -1)
                           {
                              (Global.manlist[tempi] as ManList).con = 0;
                              (Global.manlist[0] as ManList).con = -1;
                              Global.tempManList = Global.manlist[tempi] as ManList;
                              Global.manlist[tempi] = Global.manlist[0] as ManList;
                              Global.manlist[0] = Global.tempManList;
                              (Global.manlist[0] as ManList).newly_take_over = true;
                              tempO = (Global.manlist[0] as ManList).mlo;
                              tempO.invC = -100;
                              tempO.con = 0;
                              tempO.keyP_changed = true;
                              tempO.LabelBig = 100;
                              ii = wobj.length - 1;
                              while(ii >= 0)
                              {
                                 ooh = wobj[ii] as ObjH;
                                 if(ooh != null && ooh.team == this.team && ooh != this && ooh.type == Spt.HUMAN && ooh.commanderObj == this)
                                 {
                                    ooh.commanderObj = tempO;
                                 }
                                 --ii;
                              }
                              temps += Global.GetWord("font" + team) + Global.GetWord("playernowtakeover0") + Global.GetWord("fontc") + Global.GetWord("playernowtakeover1") + Global.GetWord("font" + team) + Global.GetWordSN(tempO.spt.id) + Global.GetWord("fontc") + Global.GetWord("playernowtakeover2");
                              G.AddGameLog(temps);
                              temps = null;
                              this.con = -1;
                              Global.SetStrDef(this);
                              Global.SetStrDef(tempO);
                           }
                           else
                           {
                              world.need_check_human = true;
                           }
                           tempO = null;
                           Global.tempManList = null;
                        }
                        if(temps != null)
                        {
                           G.AddGameLog(temps);
                           temps = null;
                        }
                        dieCounter = 150 + 2;
                        if(Global.gamesetup_card == C.card_4 && team == 0 && Global.pow[spt.id] != null)
                        {
                           oo = null;
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              if(wobj[ii] as Obj != null && (wobj[ii] as Obj).team == this.team && wobj[ii] as Obj != this && (wobj[ii] as Obj).type == Spt.HUMAN)
                              {
                                 oo = wobj[ii] as Obj;
                                 if(Global.pow[oo.spt.id] != null)
                                 {
                                    if(oo.mpu < 20 * 33)
                                    {
                                       oo.mpu = 20 * 33;
                                    }
                                    if(oo.hp_add < 125)
                                    {
                                       oo.hp_add = 125;
                                    }
                                 }
                              }
                              --ii;
                           }
                           if(oo != null)
                           {
                              if(temps != null)
                              {
                                 G.AddGameLog(temps);
                                 temps = null;
                              }
                              G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                           }
                           oo = null;
                        }
                        else if(Global.cr[spt.id] != null)
                        {
                           oo = null;
                           temps2 = null;
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              if(wobj[ii] as Obj != null && (wobj[ii] as Obj).team == this.team && (wobj[ii] as Obj).type == Spt.HUMAN && Global.cr[spt.id][(wobj[ii] as Obj).spt.id] == true)
                              {
                                 oo = wobj[ii] as Obj;
                                 if(Global.pow[oo.spt.id] != null && oo.hp > 0 && oo.cloneParent == null)
                                 {
                                    if(oo.mpu < 18 * 33 && oo.mp_add < 200)
                                    {
                                       oo.mpu = 20 * 33;
                                       if(temps != null)
                                       {
                                          G.AddGameLog(temps);
                                          temps = null;
                                       }
                                       if(temps2 == null)
                                       {
                                          temps2 = Global.GetWord("font" + team) + Global.GetWord("sorrow") + Global.GetWordSN(oo.spt.id);
                                       }
                                       else
                                       {
                                          temps2 += ", " + Global.GetWordSN(oo.spt.id);
                                       }
                                    }
                                 }
                              }
                              --ii;
                           }
                           if(temps2 != null)
                           {
                              G.AddGameLog(temps2 + Global.GetWord("sorrow2") + Global.GetWord("fontc"));
                              temps2 = null;
                           }
                           oo = null;
                        }
                     }
                  }
               }
               else if(Global.battleMode)
               {
                  if(this.horseOwner != null)
                  {
                     if(this.horseOwner.hp > 0 && this.horseOwner.ai <= C._run && this.horseOwner.agi <= C._gua && this.horseOwner.ati == C._basic)
                     {
                        ++dieCounter;
                        if(dieCounter > 300)
                        {
                           this.HorseRebornBeneathOwner();
                        }
                     }
                  }
                  else if(bt_troop != null && bt_team >= 0 && !World.bt_lose[bt_team])
                  {
                     if(dieCounter == 150 + 1)
                     {
                        --bt_troop.num;
                        if(bt_troop.num == 0 && bt_troop.reserved == 0)
                        {
                           World.bt_hired_no[bt_team] = 0;
                           ii = 0;
                           while(ii < World.bt_hire_id[bt_team].length)
                           {
                              this.temptroop = (World.bt_troop[bt_team] as Array)[ii] as Bt_troop;
                              if(this.temptroop.reserved > 0 || this.temptroop.num > 0)
                              {
                                 ++World.bt_hired_no[bt_team];
                              }
                              ++ii;
                           }
                           this.temptroop = null;
                        }
                        if(bt_team == Global.battleLocalTeam)
                        {
                           if(bt_troop.troop_type == C._troopType_hero)
                           {
                              G.AddGameLog(Global.GetWordSN(spt.id) + (bt_troop.reserved > 0 ? Global.GetWord("beaten_3s") : Global.GetWord("beaten_m_1")));
                              if(con >= 0)
                              {
                                 if(bt_troop.reserved > 0)
                                 {
                                    World.bmp[7] = null;
                                    world.storyEffect = 7034;
                                    World.blinktext = Global.GetWordSN(spt.id) + Global.GetWord("beaten_3s");
                                    World.blinkcolor = 16777215;
                                    World.blinkhtml = false;
                                 }
                                 else if(world.storyEffect == 0 || world.storyEffect == 7001)
                                 {
                                    World.bmp[7] = null;
                                    world.storyEffect = 7034;
                                    World.blinktext = Global.GetWordSN(spt.id) + (Global.GetWord("beaten_m_1_short") + 20 + Global.GetWord("beaten_m_1_short2"));
                                    World.blinkcolor = 16777215;
                                    World.blinkhtml = false;
                                 }
                              }
                           }
                        }
                        dieCounter = 150 + 2;
                        if(bt_troop.troop_type == C._troopType_hero)
                        {
                           bt_troop.born_time = world.clock + 99;
                        }
                        else if(bt_troop.reserved == 0)
                        {
                           if(bt_troop.num == 0)
                           {
                           }
                           if(!recy)
                           {
                              recy = true;
                              if(this.half_i == 2 && this.team == 0)
                              {
                                 ii = wobj.length - 1;
                                 while(ii >= 0)
                                 {
                                    if(wobj[ii] as ObjH != null && (wobj[ii] as ObjH).bt_troop == this.bt_troop && wobj[ii] as ObjH != this && (wobj[ii] as ObjH).half_i == 1)
                                    {
                                       ooh = wobj[ii] as ObjH;
                                       ooh.half_i = 2;
                                       ooh.goAI = World.last_command_ai;
                                       ooh.gox = World.last_command_x;
                                       ooh.goz = World.last_command_y;
                                       ooh.gor = World.last_command_r;
                                       if(ooh.goAI == ObjH.cmd_KeepClose)
                                       {
                                          ooh.goAI = ObjH.cmd_Come;
                                       }
                                       ooh = null;
                                       break;
                                    }
                                    --ii;
                                 }
                              }
                              world.RemoveObjFromObjZ(this);
                              if(this.ml == null)
                              {
                                 world.AddObjToObjRecy(this);
                              }
                              bt_troop = null;
                           }
                        }
                        if(Global.gamesetup_card == C.card_4 && team == 0 && Global.pow[spt.id] != null)
                        {
                           oo = null;
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              if(wobj[ii] as Obj != null && (wobj[ii] as Obj).team == this.team && wobj[ii] as Obj != this && (wobj[ii] as Obj).type == Spt.HUMAN)
                              {
                                 oo = wobj[ii] as Obj;
                                 if(Global.pow[oo.spt.id] != null)
                                 {
                                    if(oo.mpu < 20 * 33)
                                    {
                                       oo.mpu = 20 * 33;
                                    }
                                    if(oo.hp_add < 125)
                                    {
                                       oo.hp_add = 125;
                                    }
                                 }
                              }
                              --ii;
                           }
                           if(oo != null)
                           {
                              if(temps != null)
                              {
                                 G.AddGameLog(temps);
                                 temps = null;
                              }
                              G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                           }
                           oo = null;
                        }
                        else if(Global.cr[spt.id] != null && world.clock > this.rebornTime + 5940)
                        {
                           oo = null;
                           temps2 = null;
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              if(wobj[ii] as Obj != null && (wobj[ii] as Obj).team == this.team && (wobj[ii] as Obj).type == Spt.HUMAN && Global.cr[spt.id][(wobj[ii] as Obj).spt.id] == true)
                              {
                                 oo = wobj[ii] as Obj;
                                 if(Global.pow[oo.spt.id] != null && oo.hp > 0 && oo.cloneParent == null)
                                 {
                                    if(oo.mpu < 18 * 33 && oo.mp_add < 200)
                                    {
                                       oo.mpu = 20 * 33;
                                       if(temps != null)
                                       {
                                          G.AddGameLog(temps);
                                          temps = null;
                                       }
                                       if(temps2 == null)
                                       {
                                          temps2 = Global.GetWord("font" + team) + Global.GetWord("sorrow") + Global.GetWordSN(oo.spt.id);
                                       }
                                       else
                                       {
                                          temps2 += ", " + Global.GetWordSN(oo.spt.id);
                                       }
                                    }
                                 }
                              }
                              --ii;
                           }
                           if(temps2 != null)
                           {
                              G.AddGameLog(temps2 + Global.GetWord("sorrow2") + Global.GetWord("fontc"));
                              temps2 = null;
                           }
                           oo = null;
                        }
                        if(temps != null)
                        {
                           G.AddGameLog(temps);
                           temps = null;
                        }
                     }
                     else
                     {
                        if(bt_troop.troop_type == C._troopType_hero && con >= 0)
                        {
                           if(bt_troop.reserved == 0)
                           {
                              if(world.clock < bt_troop.born_time + 561 - 30)
                              {
                                 if(world.storyEffect == 0 || world.storyEffect == 7001)
                                 {
                                    World.bmp[7] = null;
                                    world.storyEffect = 7034;
                                    World.blinktext = Global.GetWordSN(spt.id) + (Global.GetWord("beaten_m_1_short") + Math.floor((bt_troop.born_time + 561 - world.clock + 32) / 33) + Global.GetWord("beaten_m_1_short2"));
                                    World.blinkcolor = 16777215;
                                    World.blinkhtml = false;
                                 }
                              }
                           }
                           else if(world.clock < bt_troop.born_time - 30)
                           {
                              if(world.storyEffect == 0 || world.storyEffect == 7001)
                              {
                                 World.bmp[7] = null;
                                 world.storyEffect = 7034;
                                 World.blinktext = Global.GetWordSN(spt.id) + (Global.GetWord("beaten_3s_1") + Math.floor((bt_troop.born_time - world.clock + 32) / 33) + Global.GetWord("beaten_3s_2"));
                                 World.blinkcolor = 16777215;
                                 World.blinkhtml = false;
                              }
                           }
                        }
                        if(world.clock > bt_troop.born_time)
                        {
                           this.hpRate = 100;
                           if(bt_troop.troop_type == C._troopType_hero)
                           {
                              this.dizzy = 0;
                              if(bt_troop.reserved == 0)
                              {
                                 if(world.clock > bt_troop.born_time + 561)
                                 {
                                    ++bt_troop.reserved;
                                    this.hpRate = 35;
                                    if(Global.pow[bt_troop.spt.id] == null)
                                    {
                                       this.hpRate = 100;
                                    }
                                    if(bt_team == Global.battleLocalTeam)
                                    {
                                       G.AddGameLog(Global.GetWordSN(spt.id) + Global.GetWord("revived_nf"));
                                    }
                                 }
                              }
                           }
                           else if(bt_troop.reserved == 0)
                           {
                           }
                           if(bt_troop.reserved > 0)
                           {
                              if(bt_team == Global.battleLocalTeam)
                              {
                                 if(con < 0)
                                 {
                                    if(this.half_i == 2)
                                    {
                                       this.goAI = World.last_command_ai;
                                       this.gox = World.last_command_x;
                                       this.goz = World.last_command_y;
                                       this.gor = World.last_command_r;
                                    }
                                    if(this.half_i == 1)
                                    {
                                       this.goAI = World.last_command_ai_half;
                                       this.gox = World.last_command_x_half;
                                       this.goz = World.last_command_y_half;
                                       this.gor = World.last_command_r_half;
                                    }
                                    if(this.goAI == ObjH.cmd_KeepClose)
                                    {
                                       this.goAI = ObjH.cmd_Come;
                                    }
                                 }
                              }
                              bt_troop.born_time = world.clock + bt_troop.reborn_period;
                              ++bt_troop.num;
                              --bt_troop.reserved;
                              this.rebornNearHero = null;
                              this.rebornCastle = null;
                              this.rebornShortestDist = 999999;
                              if(con >= 0)
                              {
                                 ii = wobj.length - 1;
                                 while(ii >= 0)
                                 {
                                    oo = wobj[ii] as Obj;
                                    if(oo != null && oo.team == this.team)
                                    {
                                       if(oo != this && oo.con >= 0 && oo.hp > 0 && oo.cid == cid)
                                       {
                                          this.rebornNearHero = oo as ObjH;
                                          break;
                                       }
                                       if((oo.ite_type == C._itemType_camp || oo.ite_type == C._itemType_castle) && (oo as ObjI).dura0 > 0)
                                       {
                                          this.rebornDist = Math.abs(x - oo.x) + Math.abs(z - oo.z) * 10 + (oo.ite_type == C._itemType_castle ? (oo.bt_team == this.bt_team ? 0 : 900000) : 0) + (oo.bt_team == this.bt_team ? -1500 : 0);
                                          if(oo.bt_region == bt_region)
                                          {
                                             this.rebornDist /= 20;
                                          }
                                          else if(oo.ite_type == C._itemType_castle)
                                          {
                                             this.rebornDist *= 5;
                                          }
                                          if(this.rebornDist < this.rebornShortestDist)
                                          {
                                             this.rebornShortestDist = this.rebornDist;
                                             this.rebornCastle = oo;
                                          }
                                       }
                                    }
                                    --ii;
                                 }
                              }
                              else
                              {
                                 ii = wobj.length - 1;
                                 while(ii >= 0)
                                 {
                                    oo = wobj[ii] as Obj;
                                    if(oo != null && oo.bt_team == this.bt_team)
                                    {
                                       if((oo.ite_type == C._itemType_camp || oo.ite_type == C._itemType_castle) && (oo as ObjI).dura0 > 0)
                                       {
                                          this.rebornDist = Math.abs(x - oo.x) + Math.abs(z - oo.z) * 10 + (oo.ite_type == C._itemType_castle ? (oo.bt_team == this.bt_team ? 0 : 900000) : 0) + (oo.bt_team == this.bt_team ? -1500 : 0);
                                          if(oo.bt_region == bt_region)
                                          {
                                             this.rebornDist /= 20;
                                          }
                                          else if(oo.ite_type == C._itemType_castle)
                                          {
                                             this.rebornDist *= 5;
                                          }
                                          if(this.rebornDist < this.rebornShortestDist)
                                          {
                                             this.rebornShortestDist = this.rebornDist;
                                             this.rebornCastle = oo;
                                          }
                                       }
                                    }
                                    --ii;
                                 }
                              }
                              if(this.rebornNearHero != null)
                              {
                                 ix = x = (Global.r[Global.rp++ % 5000] as Number) * 320 - 160 + this.rebornNearHero.x;
                                 iz = z = (Global.r[Global.rp++ % 5000] as Number) * 160 - 80 + this.rebornNearHero.z;
                                 iy = y = -500;
                                 invC = -30;
                              }
                              else if(this.rebornCastle != null)
                              {
                                 if(this.rebornCastle.ite_type == C._itemType_castle)
                                 {
                                    ix = x = (Global.r[Global.rp++ % 5000] as Number) * 160 - 80 + this.rebornCastle.x + (this.rebornCastle.facing == 0 ? -460 : 460);
                                    iz = z = (Global.r[Global.rp++ % 5000] as Number) * 80 - 40 + this.rebornCastle.z + 320;
                                 }
                                 else
                                 {
                                    ix = x = (Global.r[Global.rp++ % 5000] as Number) * 160 - 80 + this.rebornCastle.x;
                                    iz = z = (Global.r[Global.rp++ % 5000] as Number) * 80 + this.rebornCastle.z;
                                 }
                                 iy = y = 0;
                              }
                              hp_add = 0;
                              if(this.hpRate < 100)
                              {
                                 hp = Math.floor(this.mHpRed * this.hpRate / 100);
                              }
                              else
                              {
                                 hp = mHp;
                              }
                              this.rebornTime = world.clock;
                              if(con >= 0)
                              {
                                 (G.sfx[G.sfxReborn] as Sfx).Play(Global.soundVol,0);
                              }
                              mp = this.mMp;
                              st = this.mSt;
                              if(con >= 0)
                              {
                                 invC = -120;
                              }
                              else
                              {
                                 invC = -5;
                              }
                              dieCounter = 0;
                              die = false;
                              SetA(C._nor,C._basic,C._jump);
                              world.AddObjToObj(this);
                              if(this.ownHorse != null && this.ownHorse.dieCounter > 0)
                              {
                                 this.ownHorse.dieCounter = 300;
                              }
                              if(spt.id == "sinan" || spt.id == "azrael" || spt.id == "livermore")
                              {
                                 ooh = world.CreateObjH(spt.id == "sinan" || spt.id == "azrael" ? "horse_monster" : (spt.id == "livermore" ? "horse_triceratops" : "horse"),-1,-1,-1,x,z,facing,"");
                                 rid = ooh;
                                 ooh.rod = this;
                                 ooh.str = this.str;
                                 ooh.team = this.team;
                                 ooh.aTeam = this.team;
                                 ooh.invC = -120;
                                 this.SetA(C._rid,C._basic,C._stand);
                                 ooh = null;
                              }
                           }
                        }
                     }
                  }
                  else if(con < 0)
                  {
                     if(!recy)
                     {
                        recy = true;
                        world.RemoveObjFromObjZ(this);
                        if(this.ml == null)
                        {
                           world.AddObjToObjRecy(this);
                        }
                     }
                  }
               }
               return;
            }
         }
         if(world.inputIgnored)
         {
            this.keyS1 = "";
            this.keyS2 = "";
            this.keyS3 = "";
            this.keyS4 = "";
            this.keyS5 = "";
            this.keyP = 0;
            this.pU = this.pD = this.pL = this.pR = false;
            if(world.storyWalk != 0 && type == Spt.HUMAN)
            {
               if(world.storyWalk > 1001)
               {
                  this.pD = true;
               }
               else if(world.storyWalk < -1001)
               {
                  this.pU = true;
               }
               else if(world.storyWalk > 1 && world.storyWalk < 1000)
               {
                  this.pR = true;
               }
               else if(world.storyWalk < -1 && world.storyWalk > -1000)
               {
                  this.pL = true;
               }
            }
            if(world.playingDrama)
            {
               if(f.last)
               {
                  if(ati == C._hurt && ai == C._lie || agi == C._gua && ati == C._basic && ai == C._stand)
                  {
                     dur = 0;
                     if(agi == C._gua)
                     {
                        lastGuard = world.clock;
                     }
                  }
               }
               if(dizzy > 0)
               {
                  dizzy = 100;
               }
               if(dramaA != null)
               {
                  this.DramaAI();
               }
            }
         }
         else
         {
            if(con == -1 && type == Spt.HUMAN && world.clock > 25)
            {
               if((Global.r[Global.rp++ % 5000] as Number) * 4 > diff)
               {
                  this.AI();
               }
            }
            if(con >= 0)
            {
               this.gox = ix;
               this.st = mSt;
               this.gor = bt_region;
            }
         }
         if(hp > 0)
         {
            if(mp_recover == 0)
            {
               if(hp_add > 0)
               {
                  if(hp < mHp)
                  {
                     hp += this.mHpRed / 500;
                  }
                  --hp_add;
               }
               else
               {
                  if(con >= 0 && Global.time_count == 1)
                  {
                     if(Global.player_hp_lose_if_no_hit_for_7s)
                     {
                        if(hp > 0)
                        {
                           hp -= this.mHpRed / 250;
                           if(hp <= 0)
                           {
                              if(ati != C._hurt || ai != C._lie)
                              {
                                 SetA(C._nor,C._hurt,C._fall1);
                                 if(vy > -30)
                                 {
                                    vy = -30;
                                 }
                              }
                           }
                        }
                     }
                     else if(!Global.player_mp_stop_if_no_hit_for_7s)
                     {
                        if(Global.player_mp_lose_if_no_hit_for_7s)
                        {
                           mp -= this.mMp / 125;
                           if(mp < 0)
                           {
                              mp = 0;
                           }
                        }
                     }
                  }
                  if(Global.enemy_regen_hp && team > 0)
                  {
                     hp += this.mHpRed / 1500;
                  }
                  if(con < 0 || Global.time_count != 1 || !Global.player_hp_lose_if_no_hit_for_7s)
                  {
                     if(hp < mHpRed * 0.3)
                     {
                        if(hp < mHpRed * 0.15)
                        {
                           if(ati != C._hurt && invC == 0 && invC2 == 0 && hp >= 1.5)
                           {
                              hp += this.mHpRed / 2000;
                           }
                        }
                        if(Global.card_timer == 0)
                        {
                           if(con >= 0)
                           {
                              if(Global.gamesetup_card == C.card_7)
                              {
                                 if(mpu < 40 * 33)
                                 {
                                    mpu = 40 * 33;
                                 }
                                 Global.card_timer = 120 * 33;
                                 G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + team) + Global.GetWordSN(spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                                 world.PlaySfx(G.sfxCard_Magic,ix,iy,iz,true);
                                 world.AddObjT(World.magicF,ix,iz,f.onGround ? -150 : iy,0,1,World.magicBlend,World.magicZ);
                              }
                              else if(Global.gamesetup_card == C.card_8)
                              {
                                 if(invC > -30 * 33)
                                 {
                                    invC = -30 * 33;
                                 }
                                 Global.card_timer = 120 * 33;
                                 G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + team) + Global.GetWordSN(spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                                 world.PlaySfx(G.sfxCard_Magic,ix,iy,iz,true);
                                 world.AddObjT(World.magicF,ix,iz,f.onGround ? -150 : iy,0,1,World.magicBlend,World.magicZ);
                              }
                              else if(Global.gamesetup_card == C.card_9)
                              {
                                 hp += mHpRed * 0.25;
                                 if(hp > mHp)
                                 {
                                    hp = mHp;
                                 }
                                 if(hp_add < 50)
                                 {
                                    hp_add = 50;
                                 }
                                 Global.card_timer = 120 * 33;
                                 G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + team) + Global.GetWordSN(spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                                 world.PlaySfx(G.sfxCard_Magic,ix,iy,iz,true);
                                 world.AddObjT(World.magicF,ix,iz,f.onGround ? -150 : iy,0,1,World.magicBlend,World.magicZ);
                              }
                              else if(Global.gamesetup_card == C.card_10)
                              {
                                 hp += mHpRed * 0.9;
                                 if(hp > mHp)
                                 {
                                    hp = mHp;
                                 }
                                 if(hp_add < 50)
                                 {
                                    hp_add = 50;
                                 }
                                 Global.card_timer = 120 * 33;
                                 G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + team) + Global.GetWordSN(spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
                                 world.PlaySfx(G.sfxCard_Magic,ix,iy,iz,true);
                                 world.AddObjT(World.magicF,ix,iz,f.onGround ? -150 : iy,0,1,World.magicBlend,World.magicZ);
                              }
                           }
                        }
                     }
                  }
               }
            }
            if(mp_add > 0)
            {
               if(mp < mMp)
               {
                  if(mp_add >= 2.1)
                  {
                     mp += 10.5 * this.mMp / 500;
                     mp_add -= 2.1;
                  }
                  else
                  {
                     mp += mp_add * 5 * this.mMp / 500;
                     mp_add = 0;
                  }
                  if(mp > mMp)
                  {
                     mp = mMp;
                  }
               }
            }
            if(mp_recover == 0)
            {
               if(a.mpBurn > 0)
               {
                  mp -= 1 + a.mpBurn;
                  if(mp < 0)
                  {
                     mp = 0;
                  }
               }
               else if(mp < mMp && (cloneParent == null || Global.storyMode) && (con < 0 || (Global.gamesetup_card == C.card_11 || !Global.player_mp_stop && !Global.player_mp_stop_and_gain_by_attack) && (Global.time_count != 1 || !Global.player_mp_stop_if_no_hit_for_7s && !Global.player_mp_lose_if_no_hit_for_7s)))
               {
                  if(hp > mHpRed / 2)
                  {
                     mp += 3.5 * mMp / 500;
                  }
                  else
                  {
                     mp += (1 + (mHpRed - hp) * 5 / mHpRed) * mMp / 500;
                  }
                  if(con >= 0)
                  {
                     if(Global.gamesetup_card == C.card_11)
                     {
                        if(hp > mHpRed / 2)
                        {
                           mp += 3.5 * mMp / 500;
                        }
                        else
                        {
                           mp += (1 + (mHpRed - hp) * 5 / mHpRed) * mMp / 500;
                        }
                     }
                  }
                  if(diff <= 1 && con == -1 && team != 0)
                  {
                     mp += 3 * mMp / 500;
                  }
               }
            }
            if(mpu > 0)
            {
               --mpu;
               mp = mMp;
            }
            st += 2.5 + this.st_s * this.st_s / 800;
            ++this.st_s;
            if(st > mSt)
            {
               st = mSt;
            }
         }
         if(this.facingb4 != facing)
         {
            keyS_changed = true;
         }
         this.facingb4 = facing;
         this.nextAgi = agi;
         this.nextAti = ati;
         this.nextAi = -1;
         if(rod != null && !rod.deleted && rod.rid == this && !world.playingDrama)
         {
            if(rod.ati != C._hurt)
            {
               this.keyP = rod.keyP;
               this.pU = rod.pU;
               this.pD = rod.pD;
               this.pL = rod.pL;
               this.pR = rod.pR;
               this.keyS = rod.keyS;
               this.keyS1 = rod.keyS1;
               this.keyS2 = rod.keyS2;
               this.keyS3 = rod.keyS3;
               this.keyS4 = rod.keyS4;
            }
            else
            {
               this.pU = false;
               this.pD = false;
               this.pL = false;
               this.pR = false;
               this.keyS = null;
               this.keyS1 = null;
               this.keyS2 = null;
               this.keyS3 = null;
               this.keyS4 = null;
            }
         }
         else if(!world.inputIgnored)
         {
            if(con >= 0)
            {
               if(keyP_changed)
               {
                  this.SetKeyP();
                  keyP_changed = false;
               }
               if(keyS_changed)
               {
                  this.SetKeyS();
                  keyS_changed = false;
                  if(con >= 0 && ml != null)
                  {
                     ++ml.butpress;
                  }
               }
               else
               {
                  this.CheckKeySTimeout();
               }
            }
            else if(con == -1)
            {
               if(type == Spt.HORSE)
               {
                  this.pU = this.pD = this.pR = this.pL = false;
                  if(this.keyS1 != "")
                  {
                     this.keyS1 = "";
                     this.keyS2 = "";
                     this.keyS3 = "";
                     this.keyS4 = "";
                     this.keyS5 = "";
                  }
               }
               if(keyS_changed)
               {
                  if(aiKL > world.clock - 50)
                  {
                     if(facing == 0)
                     {
                        this.keyS = this.keyS_r;
                     }
                     else
                     {
                        this.keyS = this.keyS_l;
                     }
                     this.keyS1 = this.keyS.substr(9,1);
                     this.keyS2 = this.keyS.substr(8,2);
                     this.keyS3 = this.keyS.substr(7,3);
                     this.keyS4 = this.keyS.substr(6,4);
                     this.keyS5 = this.keyS.substr(5,5);
                  }
                  keyS_changed = false;
               }
               if(aiKL == world.clock - 50)
               {
                  this.keyS1 = "";
                  this.keyS2 = "";
                  this.keyS3 = "";
                  this.keyS4 = "";
                  this.keyS5 = "";
                  this.keyP &= ~C._kG;
               }
            }
         }
         if(type == Spt.HUMAN)
         {
            if(rid != null)
            {
               if(rid.rod != this)
               {
                  rid = null;
               }
               else if(f.rid == null)
               {
                  if(ati != C._hurt)
                  {
                     if(rid.rod == this && !rid.deleted)
                     {
                        if(rid.f.onGround)
                        {
                           rid.vx /= 4;
                           rid.vz /= 4;
                        }
                        rid.rod = null;
                        rid.pU = false;
                        rid.pD = false;
                        rid.pL = false;
                        rid.pR = false;
                        rid.keyS = null;
                        rid.keyS1 = null;
                        rid.keyS2 = null;
                        rid.keyS3 = null;
                        rid.keyS4 = null;
                     }
                  }
                  rid = null;
               }
               else if(this.commanding != 1 && this.keyS1 == "j" && uks[this.keyS3] == null && uks[this.keyS4] == null && ati == C._basic && (ai == C._stand || ai == C._walk) && (rid.ai == C._stand || rid.ai == C._walk) && rid.ati == C._basic)
               {
                  if(rid.rod == this && !rid.deleted)
                  {
                     if(rid.f.onGround)
                     {
                        rid.vx /= 4;
                        rid.vz /= 4;
                     }
                     rid.rod = null;
                     rid.pU = false;
                     rid.pD = false;
                     rid.pL = false;
                     rid.pR = false;
                     rid.keyS = null;
                     rid.keyS1 = null;
                     rid.keyS2 = null;
                     rid.keyS3 = null;
                     rid.keyS4 = null;
                  }
                  rid = null;
                  this.nextAgi = C._nor;
                  this.nextAti = C._basic;
                  this.nextAi = C._jump;
                  vy = -35;
                  vx = 0;
                  vz = 0;
                  this.InsertDummyKeyS();
                  lastRide = world.clock;
               }
            }
            else if(f.rid != null && !this.wasHorse)
            {
               this.nextAgi = C._nor;
               this.nextAti = C._basic;
               this.nextAi = C._jump;
            }
            if(agi == C._hea)
            {
               if(ati == C._basic && ai <= C._run_stop && (ite == null || ite.hdr != this || ite.deleted))
               {
                  this.nextAgi = C._nor;
                  this.nextAti = C._basic;
                  if(y >= landY)
                  {
                     this.nextAi = C._stand;
                  }
                  else
                  {
                     this.nextAi = C._jump;
                  }
               }
            }
            else if(ite != null)
            {
               if(ite.hdr == this && !ite.deleted)
               {
                  ite.hdr = null;
                  ite = null;
               }
            }
            if(cau != null)
            {
               if(cau.cat != this || cau.f.cat == null || cau.deleted || brkin <= 0 && cau.ati == C._nor)
               {
                  if(ati != C._hurt || ai < C._fall1 || ai > C._fall_spin3)
                  {
                     this.ToActionFall(C._fall2);
                  }
                  else
                  {
                     if(cau.cat == this && !cau.deleted)
                     {
                        cau.cat = null;
                     }
                     cau = null;
                  }
                  vy = -30;
                  o = 0;
                  if(brkin <= 0)
                  {
                     invC = -30;
                  }
               }
            }
            if(agi == C._cat)
            {
               if(ati == C._basic && ai <= C._run_stop && (cat == null || cat.cau != this || cat.deleted))
               {
                  this.nextAgi = C._nor;
                  this.nextAti = C._basic;
                  if(y >= landY)
                  {
                     this.nextAi = C._stand;
                  }
                  else
                  {
                     this.nextAi = C._jump;
                  }
               }
            }
            else if(cat != null && agi == C._rid)
            {
               if(ati == C._basic && ai == C._basic_catch && (cat == null || cat.cau != this || cat.deleted))
               {
                  this.nextAi = C._stand;
               }
            }
         }
         else if(rod != null && (rod.deleted || rod.rid != this))
         {
            if(f.onGround)
            {
               vx /= 4;
               vz /= 4;
            }
            rod = null;
            this.pU = false;
            this.pD = false;
            this.pL = false;
            this.pR = false;
            this.keyS = null;
            this.keyS1 = null;
            this.keyS2 = null;
            this.keyS3 = null;
            this.keyS4 = null;
            if(this.horseOwner == null)
            {
               if(!Global.battleMode || spt.id == "horse_monster" || spt.id == "horse_triceratops")
               {
                  --this.horseLife;
               }
            }
            if(this.horseLife <= 0)
            {
               hp = 0;
            }
         }
         if(stun == 0 && selfStun == 0 && cau == null)
         {
            if(rid == null)
            {
               this.Physics();
            }
            if(dur == 0 && f.cre != null)
            {
               this.creI = 0;
               for(; this.creI < f.cre.length; ++this.creI)
               {
                  this.cre = f.cre[this.creI] as Pt;
                  if(this.cre.int2 != 4)
                  {
                     if(this.spt.id == "taylor" && (this.cre.int2 == 3 || this.cre.int3 == 3))
                     {
                        tempi = 0;
                        ii = wobj.length - 1;
                        while(ii >= 0)
                        {
                           oo = wobj[ii] as Obj;
                           if(oo is ObjI && (oo as ObjI).attachO2 == this)
                           {
                              ++tempi;
                           }
                           --ii;
                        }
                        if(tempi >= 3)
                        {
                           world.PlaySfx(G.sfxHeal,ix,iy,iz,true);
                           ii = wobj.length - 1;
                           while(ii >= 0)
                           {
                              oo = wobj[ii] as Obj;
                              if(oo is ObjI && (oo as ObjI).attachO2 == this)
                              {
                                 (oo as ObjI).lifeTime = (oo as ObjI).MLifeTime;
                                 world.AddObjT(World.magicF,oo.ix,oo.iz,oo.f.onGround ? -150 : oo.iy,0,1,World.magicBlend,World.magicZ);
                              }
                              --ii;
                           }
                           continue;
                        }
                     }
                     if(facing == 0)
                     {
                        this.newObjI = world.AddObjI(this.cre.int1,this.cre.ai,x + this.cre.x,z + this.cre.z,y + this.cre.y,this.cre.facing,team);
                     }
                     else
                     {
                        this.newObjI = world.AddObjI(this.cre.int1,this.cre.ai,x - this.cre.x,z + this.cre.z,y + this.cre.y,1 - this.cre.facing,team);
                     }
                     this.newObjI.o = this.cre.o;
                     if(this.cre.vx != 0)
                     {
                        if(this.cre.vx == -1)
                        {
                           this.newObjI.vx = 0;
                           this.newObjI.vz = 0;
                        }
                        else
                        {
                           if(this.cre.facing == facing)
                           {
                              this.newObjI.vx = this.cre.vx;
                              if(rid == null)
                              {
                                 if(vx > 0)
                                 {
                                    this.newObjI.vx += vx;
                                 }
                              }
                              else if(rid.vx > 0)
                              {
                                 this.newObjI.vx += rid.vx;
                              }
                           }
                           else
                           {
                              this.newObjI.vx = -this.cre.vx;
                              if(rid == null)
                              {
                                 if(vx < 0)
                                 {
                                    this.newObjI.vx += vx;
                                 }
                              }
                              else if(rid.vx < 0)
                              {
                                 this.newObjI.vx += rid.vx;
                              }
                           }
                           if((this.pU || this.keyS1 == "u") && f.fSpec != C._fSpec_notDz)
                           {
                              this.newObjI.vz = -Math.abs(this.newObjI.vx) * zDiaDivCre + this.cre.vz;
                              this.newObjI.vx *= diaDivCre;
                              if(this.cre.int2 != 0)
                              {
                                 if(this.cre.int2 == 2)
                                 {
                                    this.newObjI.o -= 8.5;
                                 }
                                 else if(this.cre.int2 == 6)
                                 {
                                    this.newObjI.vz -= 3;
                                 }
                              }
                           }
                           else if((this.pD || this.keyS1 == "d") && f.fSpec != C._fSpec_notDz)
                           {
                              this.newObjI.vz = Math.abs(this.newObjI.vx) * zDiaDivCre + this.cre.vz;
                              this.newObjI.vx *= diaDivCre;
                              if(this.cre.int2 != 0)
                              {
                                 if(this.cre.int2 == 2)
                                 {
                                    this.newObjI.o += 8.5;
                                 }
                                 else if(this.cre.int2 == 6)
                                 {
                                    this.newObjI.vz += 3;
                                 }
                              }
                           }
                           else
                           {
                              this.newObjI.vz = this.cre.vz;
                           }
                        }
                     }
                     this.newObjI.vy = this.cre.vy;
                     this.newObjI.vz0 = this.newObjI.vz;
                     if(this.cre.int2 == 5)
                     {
                        this.newObjI.psz = -148;
                     }
                     if(this.cre.int2 == 1)
                     {
                        this.newObjI.aTeam = -1;
                        this.newObjI.aOwner = this.newObjI;
                        this.newObjI.brkOwn = this;
                        this.newObjI.str = this.str;
                     }
                     else
                     {
                        this.newObjI.aTeam = team;
                        this.newObjI.aOwner = this;
                        this.newObjI.str = this.str;
                     }
                     if(this.newObjI.f.body.length > 0 && !this.newObjI.obstacle)
                     {
                        this.newObjI.useAb = true;
                        this.newAb = this.newObjI.ab;
                        this.newAb.ref = this.newObjI.ag.ite_atk1;
                        this.newB = this.newObjI.f.body[0] as Body;
                        this.newAb.x1 = this.newB.x1;
                        this.newAb.x2 = this.newB.x2;
                        this.newAb.y1 = this.newB.y1;
                        this.newAb.y2 = this.newB.y2;
                        this.newAb.z1 = this.newB.z1;
                        this.newAb.z2 = this.newB.z2;
                     }
                     if(this.cre.int2 == 3 || this.cre.int3 == 3)
                     {
                        this.newObjI.attachO2 = this;
                        if(this.f.onGround)
                        {
                           this.newObjI.attachy = this.newObjI.y - (this.y - this.f.footY);
                        }
                        else
                        {
                           this.newObjI.attachy = this.newObjI.y - this.y;
                        }
                        this.newObjI.attachx = this.newObjI.x - this.x;
                        ii = wobj.length - 1;
                        while(ii >= 0)
                        {
                           oo = wobj[ii] as Obj;
                           if(oo is ObjI && (oo as ObjI).attachO2 == this && oo != this.newObjI)
                           {
                              if(this.newObjI.attachx > 0 && (oo as ObjI).attachx > 0)
                              {
                                 (oo as ObjI).attachx += 90;
                              }
                              else if(this.newObjI.attachx < 0 && (oo as ObjI).attachx < 0)
                              {
                                 (oo as ObjI).attachx -= 90;
                              }
                           }
                           --ii;
                        }
                        this.newObjI.attachz = this.newObjI.z - this.z;
                     }
                     if(this.newObjI.f.onGround)
                     {
                        if(this.newObjI.y > landY)
                        {
                           this.newObjI.y = landY;
                        }
                     }
                  }
                  else
                  {
                     tempi = 0;
                     ii = wobj.length - 1;
                     while(ii >= 0)
                     {
                        oo = wobj[ii] as Obj;
                        if(oo.cloneParent == this && oo.hp > 0)
                        {
                           ++tempi;
                        }
                        --ii;
                     }
                     if(this.con >= 0 && G.keyC_hide)
                     {
                        G.keyC_hide = false;
                        G.keyC_counter = 60;
                     }
                     if(tempi < 2)
                     {
                        if(!world.playingDrama)
                        {
                           ooh = world.CreateObjH(Global.cloneRefI[this.cre.int3],this.team,-1,-1,facing == 0 ? int(x + this.cre.x) : int(x - this.cre.x),z + this.cre.z,facing == 0 ? this.cre.facing : int(1 - this.cre.facing),Global.storyMode && this.team == 0 ? "com" : this.displayName);
                        }
                        else
                        {
                           ooh = world.CreateObjH(Global.cloneRefI[this.cre.int3],this.team,-3,-1,facing == 0 ? int(x + this.cre.x) : int(x - this.cre.x),z + this.cre.z,facing == 0 ? this.cre.facing : int(1 - this.cre.facing),this.displayName);
                        }
                        ooh.iy = ooh.y = landY;
                        ooh.invC = -20;
                        ooh.SetLevel(this.lv < 3 ? 1 : this.lv - 2);
                        ooh.mp = ooh.mMp = 100;
                        ooh.hp = ooh.mHp = ooh.mHpRed * 0.05;
                        ooh.mHpRed = ooh.mHp;
                        ooh.commanderObj = this;
                        ooh.cloneParent = this;
                        ooh.LabelBig = -1;
                        ooh.SetApp(this.app);
                        ooh.bt_team = this.bt_team;
                        world.AddObjT(World.magicF,ooh.ix,ooh.iz,ooh.f.onGround ? -150 : ooh.iy,0,1,World.magicBlend,World.magicZ);
                     }
                     else
                     {
                        world.PlaySfx(G.sfxHeal,ix,iy,iz,true);
                        ii = wobj.length - 1;
                        while(ii >= 0)
                        {
                           oo = wobj[ii] as Obj;
                           if(oo.cloneParent == this && oo.dieCounter == 0)
                           {
                              oo.hp = oo.mHp;
                              if(oo.mp_add < 100)
                              {
                                 oo.mp_add = 100;
                              }
                              world.AddObjT(World.magicF,oo.ix,oo.iz,oo.f.onGround ? -150 : oo.iy,0,1,World.magicBlend,World.magicZ);
                           }
                           --ii;
                        }
                     }
                  }
               }
            }
            if(this.nextAi == -1)
            {
               if(a.a_keyTgr != null)
               {
                  this.atgr_i = 0;
                  while(this.atgr_i < a.a_keyTgr.length)
                  {
                     this.atgr = a.a_keyTgr[this.atgr_i] as A_KeyTgr;
                     if(!((app == "a" || app == "e") && this.spt.id == "livermore" && (this.atgr.k == "guJ" || this.atgr.k == "glJ" || this.atgr.k == "grJ")))
                     {
                        if(!(this.atgr.mp > mp || this.atgr.hp / 1000 * mHpRed > hp - 1 || this.atgr.mp > mMp2))
                        {
                           if((this.atgr.kl == 1 && (this.atgr.k == this.keyS1.toLowerCase() || this.atgr.k == "R" && (this.pR && facing == 0 || this.pL && facing == 1)) || this.atgr.kl == 2 && this.atgr.k == this.keyS2 || this.atgr.kl == 3 && this.atgr.k == this.keyS3 || this.atgr.kl == 4 && this.atgr.k == this.keyS4 || this.atgr.kl == 5 && this.atgr.k == this.keyS5) && (this.atgr.rkt == false || f.allowKeyTrigger))
                           {
                              if(this.atgr.agi != C._cat || cat != null)
                              {
                                 this.InsertDummyKeyS();
                                 this.nextAgi = this.atgr.agi;
                                 this.nextAti = this.atgr.ati;
                                 this.nextAi = this.atgr.ai;
                                 if(agi == C._nor)
                                 {
                                    if(this.pR)
                                    {
                                       facing = 0;
                                    }
                                    else if(this.pL)
                                    {
                                       facing = 1;
                                    }
                                 }
                                 mp -= this.atgr.mp;
                                 if(!Global.storyMode || storyO == null || !world.grpForBoss[storyO.grp])
                                 {
                                    if(con >= 0)
                                    {
                                       hp -= this.atgr.hp / 1000 * mHpRed;
                                    }
                                 }
                                 break;
                              }
                           }
                           else if(this.atgr.atf && (this.atgr.kl == 1 && this.atgr.kr == this.keyS1.toLowerCase() || this.atgr.kl == 2 && this.atgr.kr == this.keyS2 || this.atgr.kl == 3 && this.atgr.kr == this.keyS3 || this.atgr.kl == 4 && this.atgr.kr == this.keyS4 || this.atgr.kl == 5 && this.atgr.kr == this.keyS5) && (this.atgr.rkt == false || f.allowKeyTrigger))
                           {
                              if(this.atgr.agi != C._cat || cat != null)
                              {
                                 facing = 1 - facing;
                                 this.InsertDummyKeyS();
                                 this.nextAgi = this.atgr.agi;
                                 this.nextAti = this.atgr.ati;
                                 this.nextAi = this.atgr.ai;
                                 mp -= this.atgr.mp;
                                 if(!Global.storyMode || storyO == null || !world.grpForBoss[storyO.grp])
                                 {
                                    if(con >= 0)
                                    {
                                       hp -= this.atgr.hp / 1000 * mHpRed;
                                    }
                                 }
                                 break;
                              }
                           }
                        }
                     }
                     ++this.atgr_i;
                  }
               }
            }
            if(this.nextAi == -1)
            {
               if(con >= 0 && type == Spt.HUMAN)
               {
                  if(this.commanding != 1)
                  {
                     if(this.keyS1 == "c")
                     {
                        this.commanding = 1;
                        this.commandcounter = 395;
                        this.InsertDummyKeyS();
                        world.PlaySfx(G.sfxCancel,ix,iy,iz,true);
                     }
                     --this.commandcounter;
                     if(this.commandcounter <= 0)
                     {
                        this.commanding = 0;
                     }
                  }
                  else if(this.commanding > 0)
                  {
                     if(this.commanding == 1)
                     {
                        if(this.keyS1 == "c")
                        {
                           if(Global.battleMode)
                           {
                              this.commanding = 0;
                              this.commandcounter = 0;
                              this.keyS1 = "-";
                           }
                           else
                           {
                              this.commanding = 0;
                              this.commandcounter = 0;
                              this.keyS1 = "-";
                           }
                           G.PlaySfx(G._sfx_bubble);
                        }
                        else if(this.keyS1 == "d")
                        {
                           this.commanding = 2;
                           this.commandcounter = 45;
                           this.keyS1 = "-";
                           this.CommandCome(ix,iz);
                           world.PlaySfx(G.sfxCommand_Come,ix,iy,iz,true);
                        }
                        else if(this.keyS1 == "u")
                        {
                           this.commanding = 3;
                           this.commandcounter = 45;
                           this.keyS1 = "-";
                           this.CommandMove();
                           world.PlaySfx(G.sfxCommand_Move,ix,iy,iz,true);
                        }
                        else if(this.keyS1 == "l" || this.keyS1 == "r")
                        {
                           if(this.pL && !this.pR)
                           {
                              this.commanding = 5;
                              this.commandcounter = 45;
                              this.keyS1 = "-";
                              tempi = ix - 800;
                              if(tempi < world.sclX + 200)
                              {
                                 tempi = world.sclX + 200;
                              }
                              this.CommandGo(tempi,iz);
                              world.PlaySfx(G.sfxCommand_Stay,ix,iy,iz,true);
                           }
                           else if(this.pR && !this.pL)
                           {
                              this.commanding = 6;
                              this.commandcounter = 45;
                              this.keyS1 = "-";
                              tempi = ix + 800;
                              if(tempi > world.sclX2 + 200)
                              {
                                 tempi = world.sclX2 - 200;
                              }
                              this.CommandGo(tempi,iz);
                              world.PlaySfx(G.sfxCommand_Stay,ix,iy,iz,true);
                           }
                        }
                        --this.commandcounter;
                        if(this.commandcounter <= 0)
                        {
                           this.commanding = 0;
                        }
                     }
                  }
               }
               if(ati != C._custom)
               {
                  this.atiA = this.funcs[ati];
                  if(this.atiA != null)
                  {
                     this.aFunc = this.atiA[ai] as Function;
                     if(this.aFunc != null)
                     {
                        this.aFunc();
                     }
                     else
                     {
                        trace("43541- Function " + ai + " of " + ati + " undefined!");
                     }
                  }
                  else
                  {
                     trace("48534- Function of " + ati + " undefined!");
                  }
               }
               else
               {
                  this.A_Custom();
               }
            }
            if(dizzy != 0)
            {
               if(dizzy > 0)
               {
                  --dizzy;
               }
               else if(this.ati == C._basic && this.ai != C._dizzy && this.vy == 0)
               {
                  this.nextAgi = C._nor;
                  this.nextAti = C._hurt;
                  this.nextAi = C._dizzy;
               }
               else if(this.ai == C._dizzy)
               {
                  ++dizzy;
               }
            }
            if(this.nextAi != -1)
            {
               SetA(this.nextAgi,this.nextAti,this.nextAi);
            }
            else
            {
               if(a.allowTurnFace)
               {
                  if(!this.wasHorse)
                  {
                     if(this.pR)
                     {
                        facing = 0;
                     }
                     else if(this.pL)
                     {
                        facing = 1;
                     }
                  }
                  else if((this.pR && facing == 1 || this.pL && facing == 0) && (rod == null || rod.ati == C._basic && (rod.ai <= C._walk || rod.ai == C._basic_guard || rod.ai == C._basic_catch)))
                  {
                     ++this.ridTurnC;
                  }
                  else
                  {
                     this.ridTurnC = 0;
                  }
               }
               ++dur;
               if(dur > f.duration)
               {
                  dur = 0;
                  if(!f.last)
                  {
                     ++fi;
                     f = spt.frame[fi] as Frame;
                     if(f == null)
                     {
                        trace("Frame not defined [" + fi + "] in spt " + spt.name);
                     }
                     if(f.sfx > -1)
                     {
                        world.PlaySfx(f.sfx,ix,iy,iz,!quiet);
                     }
                     CheckClearAedList();
                  }
                  else if(a.selfLoop)
                  {
                     fi = a.frameIndex;
                     f = a.frame;
                     CheckClearAedList();
                  }
                  else if(ati == C._custom)
                  {
                     if(a.nextAi == -1)
                     {
                        if(agi != C._rid && cat != null)
                        {
                           if((ag.action[C._basic] as Array)[C._basic_catch] != null)
                           {
                              SetA(agi,C._basic,C._basic_catch);
                           }
                           else if(this.catchAg != null)
                           {
                              if(y >= landY)
                              {
                                 if((this.catchAg.action[C._basic] as Array)[C._stand] != null)
                                 {
                                    SetA(C._cat,C._basic,C._stand);
                                 }
                                 else
                                 {
                                    SetA(C._nor,C._basic,C._stand);
                                 }
                              }
                              else if((this.catchAg.action[C._basic] as Array)[C._jump] != null)
                              {
                                 SetA(C._cat,C._basic,C._jump);
                              }
                              else if((this.catchAg.action[C._basic] as Array)[C._stand] != null)
                              {
                                 SetA(C._cat,C._basic,C._stand);
                              }
                              else
                              {
                                 SetA(C._nor,C._basic,C._stand);
                              }
                           }
                        }
                        else if(y >= landY || agi == C._rid)
                        {
                           if((ag.action[C._basic] as Array)[C._stand] != null)
                           {
                              SetA(agi,C._basic,C._stand);
                           }
                           else
                           {
                              SetA(C._nor,C._basic,C._stand);
                           }
                        }
                        else if((ag.action[C._basic] as Array)[C._jump] != null)
                        {
                           SetA(agi,C._basic,C._jump);
                        }
                        else if((ag.action[C._basic] as Array)[C._stand] != null)
                        {
                           SetA(agi,C._basic,C._stand);
                        }
                        else
                        {
                           SetA(C._nor,C._basic,C._stand);
                        }
                     }
                     else if(a.nextAgi == C._cat && cat == null && a.nextAti == C._basic)
                     {
                        SetA(C._nor,C._basic,a.nextAi);
                     }
                     else
                     {
                        SetA(a.nextAgi,a.nextAti,a.nextAi);
                     }
                  }
                  else if(cat != null && agi != C._rid)
                  {
                     if((ag.action[C._basic] as Array)[C._basic_catch] != null)
                     {
                        SetA(agi,C._basic,C._basic_catch);
                     }
                     else if(this.catchAg != null)
                     {
                        if(y >= landY)
                        {
                           if((this.catchAg.action[C._basic] as Array)[C._stand] != null)
                           {
                              SetA(C._cat,C._basic,C._stand);
                           }
                           else
                           {
                              SetA(C._nor,C._basic,C._stand);
                           }
                        }
                        else if((this.catchAg.action[C._basic] as Array)[C._jump] != null)
                        {
                           SetA(C._cat,C._basic,C._jump);
                        }
                        else if((this.catchAg.action[C._basic] as Array)[C._stand] != null)
                        {
                           SetA(C._cat,C._basic,C._stand);
                        }
                        else
                        {
                           SetA(C._nor,C._basic,C._stand);
                        }
                     }
                  }
                  else if(cat == null || (ag.action[C._basic] as Array)[C._basic_catch] == null)
                  {
                     if(a.nextAi != -1)
                     {
                        SetA(a.nextAgi,a.nextAti,a.nextAi);
                     }
                     else
                     {
                        if(agi == C._cat && cat == null)
                        {
                           agi = C._nor;
                        }
                        else if(agi == C._hea && ite == null)
                        {
                           agi = C._nor;
                        }
                        if(y >= landY || agi == C._rid)
                        {
                           o = 0;
                           SetA(agi,C._basic,C._stand);
                        }
                        else
                        {
                           o = 0;
                           SetA(agi,C._basic,C._jump);
                        }
                     }
                  }
                  else
                  {
                     SetA(agi,C._basic,C._basic_catch);
                  }
               }
            }
            if(brkOwn != null)
            {
               if(brkin > World.brkStart)
               {
                  if(!brkOwn.deleted)
                  {
                     this.brkI = 0;
                     while(this.brkI < brkOwn.aedList.length)
                     {
                        if(this.id == brkOwn.aedList[this.brkI] as String)
                        {
                           brkOwn.aedList.splice(this.brkI,1);
                           brkOwn.aedListT.splice(this.brkI,1);
                           brkOwn.aEnd = false;
                           break;
                        }
                        ++this.brkI;
                     }
                  }
               }
               brkOwn = null;
            }
         }
         if(stun <= 1)
         {
            if(stunAi != -1)
            {
               SetA(stunAgi,stunAti,stunAi);
               stunAi = -1;
            }
         }
         if(aedList.length > 0)
         {
            if(world.clock - aedListT[0] > 20)
            {
               aedList.splice(0,1);
               aedListT.splice(0,1);
               aEnd = false;
            }
         }
         if(cau == null)
         {
            this.CalcGuard();
         }
         if(standOn == null)
         {
            landY = 0;
         }
         else
         {
            standOn0 = standOn;
            standOn = null;
         }
         standedBy = null;
         if(fall > 0 && cau == null)
         {
            --fall;
         }
         if(brkin > 0)
         {
            --brkin;
         }
         if(brk > brk0)
         {
            --brk;
         }
         if(stun > 0)
         {
            --stun;
         }
         if(selfStun > 0)
         {
            --selfStun;
         }
         if(invC > 0)
         {
            --invC;
         }
         else if(invC < 0)
         {
            ++invC;
         }
         if(invC2 > 0)
         {
            --invC2;
         }
         if(ice > 0)
         {
            --ice;
         }
         if(hsd > 0 && ati != C._hurt)
         {
            --hsd;
         }
         if(float > 0)
         {
            --float;
         }
         --stucking;
         ite_td = 999;
         ite_t = null;
         if(ite != null && ite.hdr == this)
         {
            ite.ax += ax;
            ite.az += az;
         }
         x += ax;
         z += az;
         ax = 0;
         az = 0;
         if(cau != null || rid != null)
         {
            repelable = false;
         }
         else
         {
            repelable = true;
         }
         super.Run();
      }
      
      override public function PosRider() : void
      {
         // method body index: 1552 method index: 1914
         if(!rod.deleted && rod.rid == this)
         {
            this.f_rid = f.rid;
            this.rod_f = rod.f;
            this.rod_f_rid = this.rod_f.rid;
            if(this.f_rid != null && this.rod_f_rid != null)
            {
               rod.facing = facing;
               if(facing == 0)
               {
                  rod.ix = rod.x = x - this.rod_f_rid.x + this.f_rid.x;
               }
               else
               {
                  rod.ix = rod.x = x + this.rod_f_rid.x - this.f_rid.x;
               }
               rod.iy = rod.y = y - this.rod_f_rid.y + this.f_rid.y;
               rod.iz = rod.z = z - this.rod_f_rid.z;
               rod.vx = rod.vy = rod.vz = 0;
            }
         }
      }
      
      override public function PosCatchee() : void
      {
         // method body index: 1553 method index: 1915
         if(!cat.deleted && cat.cau == this)
         {
            this.f_cat = f.cat;
            if(this.f_cat != null)
            {
               if(cat.ai != this.f_cat.ai || cat.agi != C._nor || cat.ati != C._hurt)
               {
                  cat.SetA(C._nor,C._hurt,this.f_cat.ai);
               }
               if(facing == 0)
               {
                  cat.ix = cat.x = x + this.f_cat.x;
               }
               else
               {
                  cat.ix = cat.x = x - this.f_cat.x;
               }
               if(this.f_cat.facing == 0)
               {
                  cat.facing = facing;
               }
               else
               {
                  cat.facing = 1 - facing;
               }
               cat.y = this.f_cat.y + y;
               if(cat.f.onGround)
               {
                  if(cat.y > landY)
                  {
                     cat.y = landY;
                  }
               }
               else if(cat.y + cat.f.footY > landY)
               {
                  cat.y = landY - cat.f.footY;
               }
               cat.iy = cat.y;
               cat.iz = cat.z = this.f_cat.z + z;
               cat.vx = cat.vy = cat.vz = 0;
               if(dur == 0)
               {
                  if(this.f_cat.int1 > 0)
                  {
                     cat.o = this.f_cat.o;
                     if(cat.f.body.length > 0)
                     {
                        cat.useAb = true;
                        cat.aOwner = this;
                        cat.aTeam = team;
                        this.catAb = cat.ab;
                        this.catAb.ref = Global.atk_catcheeThrown;
                        this.catB = cat.f.body[0] as Body;
                        this.catAb.x1 = this.catB.x1;
                        this.catAb.x2 = this.catB.x2;
                        this.catAb.y1 = this.catB.y1;
                        this.catAb.y2 = this.catB.y2;
                        this.catAb.z1 = this.catB.z1;
                        this.catAb.z2 = this.catB.z2;
                     }
                  }
                  else if(this.f_cat.int1 == -1)
                  {
                     if(cat.aedList.length > 0)
                     {
                        cat.aedList = [];
                        cat.aedListT = [];
                     }
                     cat.aTeam = cat.team;
                     cat.aOwner = cat;
                     cat.aEnd = false;
                     cat.useAb = false;
                  }
                  else if(this.f_cat.int1 == -3)
                  {
                     cat.invC = 0;
                  }
                  if(this.f_cat.int1 == -2 || this.f_cat.int2 == -2)
                  {
                     cat.invC = f.duration + 2;
                  }
                  if(this.f_cat.vy == 0)
                  {
                     cat.o = this.f_cat.o;
                  }
                  else
                  {
                     cat.fall = World.fallhit3 + 30;
                     cat.o = 0;
                     cat.vy = this.f_cat.vy;
                     if(this.pU || this.keyS1 == "u")
                     {
                        cat.vz = -this.f_cat.vx * this.zDiaDiv;
                        if(facing == 0)
                        {
                           cat.vx = this.f_cat.vx * this.diaDiv;
                        }
                        else
                        {
                           cat.vx = -this.f_cat.vx * this.diaDiv;
                        }
                     }
                     else if(this.pD || this.keyS1 == "d")
                     {
                        cat.vz = this.f_cat.vx * this.zDiaDiv;
                        if(facing == 0)
                        {
                           cat.vx = this.f_cat.vx * this.diaDiv;
                        }
                        else
                        {
                           cat.vx = -this.f_cat.vx * this.diaDiv;
                        }
                     }
                     else
                     {
                        cat.vz = 0;
                        if(facing == 0)
                        {
                           cat.vx = this.f_cat.vx;
                        }
                        else
                        {
                           cat.vx = -this.f_cat.vx;
                        }
                     }
                     if(cat.sfxHurt > -1 && Math.random() < 0.5)
                     {
                        world.PlaySfx(cat.sfxHurt,ix,iy,iz,!quiet);
                     }
                     cat.cau = null;
                     cat = null;
                  }
               }
            }
         }
         else
         {
            cat = null;
         }
      }
      
      override public function PosItem() : void
      {
         // method body index: 1554 method index: 1916
         if(!ite.deleted && ite.hdr == this)
         {
            this.f_ite = f.ite;
            if(this.f_ite != null)
            {
               if(this.f_ite.vy == 0)
               {
                  if(ite.ai != this.f_ite.ai)
                  {
                     ite.SetA(ite.agi,C._basic,this.f_ite.ai);
                  }
               }
               if(facing == 0)
               {
                  ite.ix = ite.x = x + this.f_ite.x;
               }
               else
               {
                  ite.ix = ite.x = x - this.f_ite.x;
               }
               if(this.f_ite.facing == 0)
               {
                  ite.facing = facing;
               }
               else
               {
                  ite.facing = 1 - facing;
               }
               ite.iy = ite.y = this.f_ite.y + y;
               ite.iz = ite.z = this.f_ite.z + z;
               ite.vx = ite.vy = ite.vz = 0;
               if(dur == 0)
               {
                  if(this.f_ite.int1 > 0)
                  {
                     ite.o = this.f_ite.o;
                     if(ite.f.body.length > 0)
                     {
                        ite.useAb = true;
                        ite.aOwner = this;
                        ite.aTeam = team;
                        this.iteAb = ite.ab;
                        if(this.f_ite.int1 == 1)
                        {
                           this.iteAb.ref = ite.ag.ite_atk1;
                        }
                        else
                        {
                           this.iteAb.ref = ite.ag.ite_atk2;
                        }
                        this.iteB = ite.f.body[0] as Body;
                        this.iteAb.x1 = this.iteB.x1;
                        this.iteAb.x2 = this.iteB.x2;
                        this.iteAb.y1 = this.iteB.y1;
                        this.iteAb.y2 = this.iteB.y2;
                        this.iteAb.z1 = this.iteB.z1;
                        this.iteAb.z2 = this.iteB.z2;
                     }
                  }
                  ite.o = this.f_ite.o;
                  if(this.f_ite.int1 == -1)
                  {
                     if(ite.aedList.length > 0)
                     {
                        ite.aedList = [];
                        ite.aedListT = [];
                     }
                     ite.aEnd = false;
                     ite.useAb = false;
                  }
                  if(this.f_ite.vy != 0)
                  {
                     ite.SetA(ite.agi,C._basic,C._throw);
                     ite.aOwner = this;
                     ite.aTeam = team;
                     ite.fall = 200;
                     ite.o = this.f_ite.o;
                     ite.vy = this.f_ite.vy / ((ite.weight + 1) / 2);
                     if(this.pU || this.keyS1 == "u")
                     {
                        ite.vz = -this.f_ite.vx * this.zDiaDiv;
                        if(facing == 0)
                        {
                           ite.vx = this.f_ite.vx * this.diaDiv;
                        }
                        else
                        {
                           ite.vx = -this.f_ite.vx * this.diaDiv;
                        }
                     }
                     else if(this.pD || this.keyS1 == "d")
                     {
                        ite.vz = this.f_ite.vx * this.zDiaDiv;
                        if(facing == 0)
                        {
                           ite.vx = this.f_ite.vx * this.diaDiv;
                        }
                        else
                        {
                           ite.vx = -this.f_ite.vx * this.diaDiv;
                        }
                     }
                     else
                     {
                        ite.vz = 0;
                        if(facing == 0)
                        {
                           ite.vx = this.f_ite.vx;
                        }
                        else
                        {
                           ite.vx = -this.f_ite.vx;
                        }
                     }
                     ite.vx /= ite.weight;
                     ite.vz /= ite.weight;
                     ite.hdr = null;
                     ite = null;
                  }
               }
            }
         }
      }
      
      private function CalcGuard() : void
      {
         // method body index: 1555 method index: 1917
         g0 = ag.shield0;
         g1 = ag.shield1;
         if(!f.UseDefBody && f.body.length > 0)
         {
            this.cgB = f.body[0] as Body;
            if(this.cgB.g0 > g0)
            {
               g0 = this.cgB.g0;
            }
            if(this.cgB.g1 > g1)
            {
               g1 = this.cgB.g1;
            }
         }
      }
      
      private function Physics() : void
      {
         // method body index: 1556 method index: 1918
         if(dur == 0 && stunAi == -1 && this.nextAi == -1)
         {
            if(f.vx != 0 && a.special != C._spec_runVx)
            {
               if(f.vx > 10 && type != Spt.HORSE)
               {
                  this.MakeDustNow();
               }
               if(facing == 0)
               {
                  if(f.fSpec != C._fSpec_notDz)
                  {
                     if(this.pU)
                     {
                        if(f.vy < 0)
                        {
                           this.zz = -Math.abs(f.vx * this.zDiaDivDash);
                           this.xx = f.vx * this.diaDivDash;
                        }
                        else
                        {
                           this.zz = -Math.abs(f.vx * this.zDiaDiv);
                           this.xx = f.vx * this.diaDiv;
                        }
                     }
                     else if(this.pD)
                     {
                        if(f.vy < 0)
                        {
                           this.zz = Math.abs(f.vx * this.zDiaDivDash);
                           this.xx = f.vx * this.diaDivDash;
                        }
                        else
                        {
                           this.zz = Math.abs(f.vx * this.zDiaDiv);
                           this.xx = f.vx * this.diaDiv;
                        }
                     }
                     else
                     {
                        this.zz = 0;
                        this.xx = f.vx;
                     }
                  }
                  else
                  {
                     this.zz = 0;
                     this.xx = f.vx;
                  }
               }
               else if(f.fSpec != C._fSpec_notDz)
               {
                  if(this.pU)
                  {
                     if(f.vy < 0)
                     {
                        this.zz = -Math.abs(f.vx * this.zDiaDivDash);
                        this.xx = -f.vx * this.diaDivDash;
                     }
                     else
                     {
                        this.zz = -Math.abs(f.vx * this.zDiaDiv);
                        this.xx = -f.vx * this.diaDiv;
                     }
                  }
                  else if(this.pD)
                  {
                     if(f.vy < 0)
                     {
                        this.zz = Math.abs(f.vx * this.zDiaDivDash);
                        this.xx = -f.vx * this.diaDivDash;
                     }
                     else
                     {
                        this.zz = Math.abs(f.vx * this.zDiaDiv);
                        this.xx = -f.vx * this.diaDiv;
                     }
                  }
                  else
                  {
                     this.zz = 0;
                     this.xx = -f.vx;
                  }
               }
               else
               {
                  this.zz = 0;
                  this.xx = -f.vx;
               }
               if(this.xx > 0 && vx < this.xx)
               {
                  vx = this.xx;
               }
               else if(this.xx < 0 && vx > this.xx)
               {
                  vx = this.xx;
               }
               if(this.zz > 0 && vz < this.zz)
               {
                  vz = this.zz;
               }
               else if(this.zz < 0 && vz > this.zz)
               {
                  vz = this.zz;
               }
            }
            if(f.vy > 0)
            {
               if(vy < f.vy)
               {
                  vy = f.vy;
               }
            }
            else if(f.vy < 0)
            {
               if(vy > f.vy)
               {
                  vy = f.vy;
               }
               if(facing == 1 && vx > 10)
               {
                  vx = (vx - 10) / 2 + 10;
               }
               else if(facing == 0 && vx < -10)
               {
                  vx = (vx + 10) / 2 - 10;
               }
            }
            if(f.fSpec != 0)
            {
               if(f.fSpec == C._fSpec_halfDx)
               {
                  vx /= 2;
                  vz /= 2;
               }
               else if(f.fSpec == C._fSpec_stopVxy)
               {
                  vx = vz = 0;
               }
            }
         }
         if(rid == null)
         {
            ax += vx;
            az += vz;
            y += vy;
            if(standedBy != null)
            {
               for each(this.standedO in standedBy)
               {
                  if(vy < 0)
                  {
                     this.standedO.y += vy;
                  }
               }
            }
            if(y + foot < landY)
            {
               vy += world.gravity;
            }
            if(y + foot == landY && f.fSpec != C._fSpec_noFriction)
            {
               if(vx > 0)
               {
                  if(vx < world.friction)
                  {
                     vx = 0;
                  }
                  else
                  {
                     vx -= world.friction;
                  }
               }
               else if(vx < 0)
               {
                  if(vx > -world.friction)
                  {
                     vx = 0;
                  }
                  else
                  {
                     vx += world.friction;
                  }
               }
               if(vz > 0)
               {
                  if(vz < world.frictionZ)
                  {
                     vz = 0;
                  }
                  else
                  {
                     vz -= world.frictionZ;
                  }
               }
               else if(vz < 0)
               {
                  if(vz > -world.frictionZ)
                  {
                     vz = 0;
                  }
                  else
                  {
                     vz += world.frictionZ;
                  }
               }
            }
            if(y + foot >= landY)
            {
               y = landY - foot;
               if(vy > 0)
               {
                  if(f.onGround)
                  {
                     vy = 0;
                  }
                  else
                  {
                     landVx = vx;
                  }
                  vx /= 3;
                  vz /= 3;
               }
            }
         }
      }
      
      private function InsertDummyKeyS() : void
      {
         // method body index: 1557 method index: 1919
         if(rod == null)
         {
            keyS_r = keyS_r.substr(1,9) + "-";
            keyS_l = keyS_l.substr(1,9) + "-";
            keyS_changed = true;
         }
         else if(rod != null && !rod.deleted && rod.rid == this)
         {
            oo2 = rod as ObjH;
            if(oo2 != null)
            {
               oo2.keyS_r = oo2.keyS_r.substr(1,9) + "-";
               oo2.keyS_l = oo2.keyS_l.substr(1,9) + "-";
               oo2.keyS_changed = true;
            }
         }
      }
      
      private function InsertDummyKeyA() : void
      {
         // method body index: 1558 method index: 1920
         if(rod == null)
         {
            keyS_r = keyS_r.substr(2,8) + "-a";
            keyS_l = keyS_l.substr(2,8) + "-a";
            keyS_changed = true;
         }
         else if(rod != null && !rod.deleted && rod.rid == this)
         {
            oo2 = rod as ObjH;
            if(oo2 != null)
            {
               oo2.keyS_r = oo2.keyS_r.substr(2,8) + "-a";
               oo2.keyS_l = oo2.keyS_l.substr(2,8) + "-a";
               oo2.keyS_changed = true;
            }
         }
      }
      
      private function AiInsertKey(param1:String) : void
      {
         // method body index: 1559 method index: 1921
         this.aikl = param1.length;
         if(this.aikl == 1)
         {
            keyS_r = keyS_r.substr(1,9) + param1;
            keyS_l = keyS_r.substr(1,9) + (param1 == "l" ? "r" : (param1 == "r" ? "l" : param1));
         }
         else
         {
            keyS_r = keyS_r.substr(this.aikl,10 - this.aikl) + param1;
            keyS_l = keyS_l.substr(this.aikl,10 - this.aikl);
            this.aiki = 0;
            while(this.aiki < this.aikl)
            {
               this.aikc = param1.charAt(this.aiki);
               keyS_l += this.aikc == "l" ? "r" : (this.aikc == "r" ? "l" : this.aikc);
               ++this.aiki;
            }
         }
         this.keyP &= ~C._kG;
         keyS_changed = true;
         aiKL = world.clock;
      }
      
      private function AiPressKey(param1:int) : void
      {
         // method body index: 1560 method index: 1922
         this.keyP |= 1 << param1;
         keyS_changed = true;
         aiKL = world.clock;
      }
      
      private function AssignFunc() : void
      {
         // method body index: 1561 method index: 1923
         this.funcs[C._basic] = new Array();
         this.funcs[C._hurt] = new Array();
         this.funcs[C._attack] = new Array();
         this.funcs[C._basic][C._stand] = this.A_stand;
         this.funcs[C._basic][C._walk] = this.A_walk;
         this.funcs[C._basic][C._run] = this.A_run;
         this.funcs[C._basic][C._run_stop] = this.A_run_stop;
         this.funcs[C._basic][C._jump_start] = this.A_jump_start;
         this.funcs[C._basic][C._jump_forward_start] = this.A_jump_forward_start;
         this.funcs[C._basic][C._jump] = this.A_jump;
         this.funcs[C._basic][C._jump_forward] = this.A_jump_forward;
         this.funcs[C._basic][C._jump_land] = this.A_jump_land;
         this.funcs[C._basic][C._dash_start] = this.A_dash_start;
         this.funcs[C._basic][C._dash_back_start] = this.A_dash_back_start;
         this.funcs[C._basic][C._dash] = this.A_dash;
         this.funcs[C._basic][C._dash_back] = this.A_dash_back;
         this.funcs[C._basic][C._dash_air] = this.A_dash_air;
         this.funcs[C._basic][C._dash_air_back] = this.A_dash_air_back;
         this.funcs[C._basic][C._dash_land] = this.A_dash_land;
         this.funcs[C._basic][C._roll] = this.A_roll;
         this.funcs[C._basic][C._sky_roll] = this.A_sky_roll;
         this.funcs[C._basic][C._somersault] = this.A_somersault;
         this.funcs[C._basic][C._somersault2] = this.A_somersault2;
         this.funcs[C._basic][C._rotate_end] = this.A_rotate_end;
         this.funcs[C._basic][C._final_land] = this.A_final_land;
         this.funcs[C._basic][C._basic_guard] = this.A_basic_guard;
         this.funcs[C._basic][C._basic_catch] = this.A_basic_catch;
         this.funcs[C._basic][C._pick_item] = this.A_pick_item;
         this.funcs[C._basic][C._picked_item] = this.A_picked_item;
         this.funcs[C._basic][C._kneel] = this.A_kneel;
         this.funcs[C._attack][C._attack1] = this.A_attack1;
         this.funcs[C._attack][C._attack2] = this.A_attack2;
         this.funcs[C._attack][C._attack3] = this.A_attack3;
         this.funcs[C._attack][C._attack4] = this.A_attack4;
         this.funcs[C._attack][C._up_attack] = this.A_up_attack;
         this.funcs[C._attack][C._down_attack] = this.A_down_attack;
         this.funcs[C._attack][C._forward_attack] = this.A_forward_attack;
         this.funcs[C._attack][C._jump_attack] = this.A_jump_attack;
         this.funcs[C._attack][C._jump_up_attack] = this.A_jump_up_attack;
         this.funcs[C._attack][C._jump_down_attack] = this.A_jump_down_attack;
         this.funcs[C._attack][C._jump_forward_attack] = this.A_jump_forward_attack;
         this.funcs[C._attack][C._dash_attack] = this.A_dash_attack;
         this.funcs[C._attack][C._dash_up_attack] = this.A_dash_up_attack;
         this.funcs[C._attack][C._dash_down_attack] = this.A_dash_down_attack;
         this.funcs[C._attack][C._dash_forward_attack] = this.A_dash_forward_attack;
         this.funcs[C._attack][C._dash_back_attack] = this.A_dash_back_attack;
         this.funcs[C._attack][C._run_attack] = this.A_run_attack;
         this.funcs[C._attack][C._rotate] = this.A_rotate;
         this.funcs[C._attack][C._back_attack] = this.A_back_attack;
         this.funcs[C._hurt][C._hit1] = this.A_hit1;
         this.funcs[C._hurt][C._hit2] = this.A_hit2;
         this.funcs[C._hurt][C._hit3] = this.A_hit3;
         this.funcs[C._hurt][C._hit1_back] = this.A_hit1_back;
         this.funcs[C._hurt][C._hit2_back] = this.A_hit2_back;
         this.funcs[C._hurt][C._hit3_back] = this.A_hit3_back;
         this.funcs[C._hurt][C._fall1] = this.A_fall1_4;
         this.funcs[C._hurt][C._fall2] = this.A_fall1_4;
         this.funcs[C._hurt][C._fall3] = this.A_fall1_4;
         this.funcs[C._hurt][C._fall4] = this.A_fall1_4;
         this.funcs[C._hurt][C._fall5] = this.A_fall5;
         this.funcs[C._hurt][C._fall6] = this.A_fall6;
         this.funcs[C._hurt][C._fall7] = this.A_fall7;
         this.funcs[C._hurt][C._fall8] = this.A_fall8;
         this.funcs[C._hurt][C._fall_back1] = this.A_fall_back1_2;
         this.funcs[C._hurt][C._fall_back2] = this.A_fall_back1_2;
         this.funcs[C._hurt][C._fall_spin1] = this.A_fall_spin1;
         this.funcs[C._hurt][C._fall_spin2] = this.A_fall_spin2;
         this.funcs[C._hurt][C._fall_spin3] = this.A_fall_spin3;
         this.funcs[C._hurt][C._breakfall] = this.A_breakfall;
         this.funcs[C._hurt][C._lie] = this.A_lie;
         this.funcs[C._hurt][C._getup] = this.A_getup;
         this.funcs[C._hurt][C._lie_roll_up] = this.A_lie_roll;
         this.funcs[C._hurt][C._lie_roll_down] = this.A_lie_roll;
         this.funcs[C._hurt][C._lie_turn] = this.A_lie_turn;
         this.funcs[C._hurt][C._lie_hit] = this.A_lie_hit;
         this.funcs[C._hurt][C._breakguard] = this.A_breakguard;
         this.funcs[C._hurt][C._breakguard_sky] = this.A_breakguard_sky;
         this.funcs[C._hurt][C._stepback] = this.A_stepback;
         this.funcs[C._hurt][C._dizzy] = this.A_dizzy;
         this.funcs[C._hurt][C._caught] = this.A_caught;
         this.funcs[C._hurt][C._caught_struggle] = this.A_caught_struggle;
         this.funcs[C._hurt][C._caught_hit] = this.A_caught_hit;
         this.funcs[C._hurt][C._fall_hit_wall] = this.A_fall_hit_wall;
         this.funcs[C._hurt][C._fall_ice] = this.A_fall_ice;
         this.funcs[C._hurt][C._fall_fire] = this.A_fall_fire;
         this.funcs[C._hurt][C._fall_thunder] = this.A_fall_thunder;
      }
      
      private function AI() : void
      {
         // method body index: 1562 method index: 1924
         this.hasCommander = Global.battleMode || commanderObj != null && !commanderObj.die;
         if(this.hasCommander && this.goAI != ObjH.cmd_FreeMove)
         {
            if(this.goAI == ObjH.cmd_KeepClose || this.goAI == ObjH.cmd_Come)
            {
               this.gox = commanderObj.x;
               this.goz = commanderObj.z;
               this.gor = commanderObj.bt_region;
            }
            if(this.gox < world.left + 190 && x < world.left + 200)
            {
               this.gox = world.left + 600;
            }
            else if(this.gox > world.right - 190 && x > world.right - 200)
            {
               this.gox = world.right - 600;
            }
            this.godx = this.gox - x;
            this.godxA = Math.abs(this.godx);
            this.godz = this.goz - z;
            this.godzA = Math.abs(this.godz);
            if(!this.approachGoPoint)
            {
               if(this.godxA > 1800 || this.godxA > 1200 && rid == null)
               {
                  this.approachGoPoint = true;
               }
               else if(this.godzA > 500)
               {
                  this.approachGoPoint = true;
               }
            }
         }
         else
         {
            this.gox = ix;
            this.goz = iz;
            this.gor = bt_region;
            this.approachGoPoint = false;
            this.goAI = ObjH.cmd_FreeMove;
         }
         if(this.tg == null && Global.r[Global.rp++ % 5000] as Number > diff01 || (Global.r[Global.rp++ % 5000] as Number) * ObjH.diff30_add1 < 2)
         {
            this.tg = null;
            shtp = 999999;
            if(rid == null && ite == null)
            {
               this.tgh = null;
               this.tgi = null;
               shtph = 999999;
               shtpi = 999999;
               this.withFriend = false;
               this.sameLine = false;
               ii = wobj.length - 1;
               while(ii >= 0)
               {
                  oo = wobj[ii] as Obj;
                  tempi2 = Math.abs(oo.z - z);
                  if(oo != null && oo != this && (Boolean(this.goAI == ObjH.cmd_FreeMove) || Boolean((region[bt_region] as Bg_region).near[oo.bt_region])))
                  {
                     if(oo.type == Spt.HUMAN && (oo.ai != C._kneel || oo.ati != C._basic) || oo.ite_type >= C._itemType_castle && (oo as ObjI).dura0 > 0)
                     {
                        tempi = Math.abs(oo.x - x) + tempi2;
                        if(!(region[bt_region] as Bg_region).near[oo.bt_region])
                        {
                           tempi *= 4;
                        }
                        else if(oo.invadingClock > world.clock - 300 && oo.invading == bt_team)
                        {
                           tempi /= 40;
                        }
                        if(oo.team == team && team != -1)
                        {
                           if(tempi < 600)
                           {
                              this.withFriend = true;
                           }
                        }
                        else
                        {
                           if(!this.sameLine && tempi2 < 250 && tempi < oo.RQ)
                           {
                              this.sameLine = true;
                           }
                           if(this.goAI != ObjH.cmd_FreeMove)
                           {
                              tempi3 = Math.abs(oo.x - this.gox);
                              if(this.godxA > tempi3 || tempi3 < 1200)
                              {
                                 if(tempi < shtp)
                                 {
                                    shtp = tempi;
                                    this.tg = oo;
                                 }
                              }
                           }
                           else if(tempi < shtp)
                           {
                              shtp = tempi;
                              this.tg = oo;
                           }
                        }
                     }
                     else if(!this.sameLine)
                     {
                        if(oo.type == Spt.HORSE && !isSoldier)
                        {
                           if(Global.r[Global.rp++ % 5000] as Number < HQ && oo.rod == null)
                           {
                              tempi = (Math.abs(oo.x - x) + Math.abs(oo.z - z)) * HQ;
                              if(this.goAI != ObjH.cmd_FreeMove)
                              {
                                 tempi3 = Math.abs(oo.x - this.gox);
                                 if(this.godxA > tempi3 || tempi3 < 1200)
                                 {
                                    if(tempi < shtph)
                                    {
                                       shtph = tempi;
                                       this.tgh = oo as ObjH;
                                    }
                                 }
                              }
                              else if(tempi < shtph)
                              {
                                 shtph = tempi;
                                 this.tgh = oo as ObjH;
                              }
                           }
                        }
                        else if(oo.type == Spt.ITEM && oo.ite_type < C._itemType_blast && oo.ite_type != C._itemType_potion && standOn == null && this.heavyAg != null)
                        {
                           if(Global.r[Global.rp++ % 5000] as Number < STQ && oo.hdr == null)
                           {
                              tempi = (Math.abs(oo.x - x) + Math.abs(oo.z - z)) * STQ;
                              if(this.goAI != ObjH.cmd_FreeMove)
                              {
                                 tempi3 = Math.abs(oo.x - this.gox);
                                 if(this.godxA > tempi3 || tempi3 < 1200)
                                 {
                                    if(tempi < shtpi)
                                    {
                                       shtpi = tempi;
                                       this.tgi = oo as ObjI;
                                    }
                                 }
                              }
                              else if(tempi < shtpi)
                              {
                                 shtpi = tempi;
                                 this.tgi = oo as ObjI;
                              }
                           }
                        }
                     }
                  }
                  --ii;
               }
               if(this.tg == null)
               {
                  if(this.tgh != null)
                  {
                     this.tg = this.tgh;
                  }
                  else if(this.tgi != null)
                  {
                     this.tg = this.tgi;
                  }
               }
               else if(this.tgh != null && !this.sameLine && shtph < shtp)
               {
                  this.tg = this.tgh;
               }
               else if(this.tgi != null && !this.sameLine && shtpi < shtp && Math.abs(this.tgi.x - this.tg.x) + Math.abs(this.tgi.z - this.tg.z) < STQ * 2000 + 400)
               {
                  this.tg = this.tgi;
               }
            }
            else
            {
               this.withFriend = false;
               ii = wobj.length - 1;
               while(ii >= 0)
               {
                  oo = wobj[ii] as Obj;
                  if(Boolean(oo != null && oo != this) && (Boolean(this.goAI == ObjH.cmd_FreeMove || (region[bt_region] as Bg_region).near[oo.bt_region])) && (oo.type == Spt.HUMAN && (oo.ai != C._kneel || oo.ati != C._basic) || oo.ite_type >= C._itemType_castle && (oo as ObjI).dura0 > 0))
                  {
                     tempi = Math.abs(oo.x - x) + Math.abs(oo.z - z);
                     if(!(region[bt_region] as Bg_region).near[oo.bt_region])
                     {
                        tempi *= 4;
                     }
                     else if(oo.invadingClock > world.clock - 300 && oo.invading == bt_team)
                     {
                        tempi /= 40;
                     }
                     if(oo.team == team && team != -1)
                     {
                        tempi2 = Math.abs(oo.z - z);
                        if(tempi < 600)
                        {
                           this.withFriend = true;
                        }
                     }
                     else if(this.goAI != ObjH.cmd_FreeMove)
                     {
                        tempi3 = Math.abs(oo.x - this.gox);
                        if(this.godxA > tempi3 || tempi3 < 1800)
                        {
                           if(tempi < shtp)
                           {
                              shtp = tempi;
                              this.tg = oo;
                           }
                        }
                     }
                     else if(tempi < shtp)
                     {
                        shtp = tempi;
                        this.tg = oo;
                     }
                  }
                  --ii;
               }
            }
         }
         if(this.tg == null)
         {
            if(hasPollHp && Global.r[Global.rp++ % 5000] as Number < 0.2)
            {
               if(this.AiAttackMove())
               {
                  return;
               }
            }
            if(this.hasCommander)
            {
               if(this.gor == bt_region)
               {
                  if(this.godz > 400)
                  {
                     this.pD = true;
                     this.pU = false;
                  }
                  else if(this.godz < -400)
                  {
                     this.pU = true;
                     this.pD = false;
                  }
               }
               if(this.approachGoPoint)
               {
                  this.ApproachGoPoint();
                  return;
               }
               this.AiFollowCommanderWhenNoTarget();
               return;
            }
            this.pR = false;
            this.pL = false;
            this.pU = false;
            this.pD = false;
            return;
         }
         this.tgdx = this.tg.x - x;
         this.tgdz = this.tg.z - z;
         this.tgdxA = Math.abs(this.tgdx);
         this.tgdzA = Math.abs(this.tgdz);
         this.tgdxzA = this.tgdxA + this.tgdzA;
         if(this.approachGoPoint)
         {
            if((this.tg == null || this.tg.ite_type != C._itemType_gate || this.tgdxA > 400) && (this.godzA > 700 || (this.tgdxA > this.godxA + (this.goAI == ObjH.cmd_KeepClose ? 300 : 0) || this.tgdzA > this.godzA + (this.goAI == ObjH.cmd_KeepClose ? 200 : 0))))
            {
               this.ApproachGoPoint();
               return;
            }
         }
         if(this.tg.type == Spt.HUMAN)
         {
            if(this.tgdx > -20)
            {
               if(facing == 0)
               {
                  faceTg = true;
               }
               else
               {
                  faceTg = false;
               }
            }
            else if(this.tgdx < 20)
            {
               if(facing == 1)
               {
                  faceTg = true;
               }
               else
               {
                  faceTg = false;
               }
            }
            else
            {
               faceTg = false;
            }
            this.tgRQ = this.tg.RQ + (this.tg.rid == null ? 0 : this.tg.RQ * this.tg.HQ);
            this.myRQ = RQ + (rid == null ? 0 : RQ * HQ);
            if(this.tg.hp > 0 || this.tg == cat)
            {
               if(ati != C._hurt)
               {
                  if(ite == null)
                  {
                     this.aiAtk = this.AiApproach();
                  }
                  else
                  {
                     this.aiAtk = this.AiApproachWithItem();
                  }
               }
               else
               {
                  this.aiAtk = false;
               }
               if(this.tg.isSoldier || this.tg.vx > -30 && this.tg.vx < 30 || this.tgdxA > 800 || this.tgdzA > 400)
               {
                  tgDash = false;
               }
               else
               {
                  tgDash = true;
               }
               if(this.aiAtk)
               {
                  if(!tgDash || y < landY || ai == C._run)
                  {
                     this.AiAttack();
                  }
               }
               this.AiDefend();
            }
            else
            {
               this.tg = null;
            }
         }
         else if(this.tg.type == Spt.HORSE)
         {
            this.AiApproachHorse();
         }
         else if(this.tg.ite_type < C._itemType_blast)
         {
            this.AiApproachItem();
         }
         else if(this.tg.ite_type == C._itemType_castle)
         {
            this.AiApproachCastle();
         }
         else if(this.tg.ite_type > C._itemType_castle)
         {
            this.AiApproachCamp();
         }
      }
      
      private function AiApproachMelee() : Boolean
      {
         // method body index: 1563 method index: 1925
         if(this.tg.bt_region != bt_region && (this.tgdxA > 1200 || this.tgdzA > 800))
         {
            return this.AiApproachRegion(this.tg.bt_region);
         }
         if(rid != null)
         {
            if(faceTg)
            {
               if(this.tgdx > 200 || x < world.left + 200)
               {
                  this.pR = true;
                  this.pL = false;
                  if(this.tgdxA / this.tgdzA > 2.5 && Global.r[Global.rp++ % 5000] as Number < 0.2)
                  {
                     this.AiInsertKey("rr");
                  }
               }
               else if(this.tgdx < -200 || x > world.right - 200)
               {
                  this.pR = false;
                  this.pL = true;
                  if(this.tgdxA / this.tgdzA > 2.5 && Global.r[Global.rp++ % 5000] as Number < 0.2)
                  {
                     this.AiInsertKey("ll");
                  }
               }
               else
               {
                  this.pL = false;
                  this.pR = false;
               }
               if(!isSoldier || this.tgdxA < 1500)
               {
                  if(tgDash)
                  {
                     if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                     {
                        this.pU = true;
                        this.pD = false;
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = true;
                     }
                  }
                  else if(this.tgRQ <= this.myRQ || this.tgdxA < 900 || this.tg.mp < 50 || this.tg.ati == C._hurt || diff >= 2)
                  {
                     if(this.tgdz > 45)
                     {
                        this.pD = true;
                        this.pU = false;
                     }
                     else if(this.tgdz < -45)
                     {
                        this.pU = true;
                        this.pD = false;
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = false;
                     }
                  }
                  else if(this.tgRQ > this.myRQ)
                  {
                     if(this.tgdxA > 1000 && this.tgdzA < 280)
                     {
                        if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                        {
                           this.pU = true;
                           this.pD = false;
                        }
                        else
                        {
                           this.pU = false;
                           this.pD = true;
                        }
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = false;
                     }
                  }
               }
               if(!isSoldier && rid.ai == C._run && Global.r[Global.rp++ % 5000] as Number < 0.1 && Global.r[Global.rp++ % 5000] as Number < 0.1)
               {
                  this.AiInsertKey("j");
               }
            }
            else
            {
               if(rid.obsx > 0)
               {
                  this.pR = true;
                  this.pL = false;
                  this.AiInsertKey("rr");
                  rid.obsx = 0;
               }
               else if(rid.obsx < 0)
               {
                  this.pR = false;
                  this.pL = true;
                  this.AiInsertKey("ll");
                  rid.obsx = 0;
               }
               else
               {
                  if(rid.ai != C._rotate_end && (this.tgdxA > 1200 || x < world.left + 200 || x > world.right - 200 || this.tgdzA > 300 && this.tgdzA > this.tgdxA || this.tg.facing != facing && this.tgdxA > 700))
                  {
                     if(this.tgdx < 0)
                     {
                        this.AiInsertKey("ll");
                        this.pL = true;
                        this.pR = false;
                        return false;
                     }
                     this.AiInsertKey("rr");
                     this.pL = false;
                     this.pR = true;
                     return false;
                  }
                  if(!isSoldier && rid.ai == C._run && this.tg.facing == facing && Global.r[Global.rp++ % 5000] as Number < 0.03)
                  {
                     this.AiInsertKey("j");
                  }
                  else if(facing == 0)
                  {
                     this.pR = true;
                     this.pL = false;
                     if(rid.ati == C._basic && rid.ai == C._walk)
                     {
                        this.AiInsertKey("rr");
                     }
                  }
                  else
                  {
                     this.pL = true;
                     this.pR = false;
                     if(rid.ati == C._basic && rid.ai == C._walk)
                     {
                        this.AiInsertKey("ll");
                     }
                  }
               }
               if(ati != C._basic || diff >= 2)
               {
                  if(this.tgdz > 45)
                  {
                     this.pD = true;
                     this.pU = false;
                  }
                  else if(this.tgdz < -45)
                  {
                     this.pU = true;
                     this.pD = false;
                  }
                  else
                  {
                     this.pU = false;
                     this.pD = false;
                  }
               }
               else if(this.tg.ati != C._hurt)
               {
                  if(this.tg.facing == facing || this.tg.ati != C._basic)
                  {
                     if(this.tgdxA < 1000 && this.tgdzA < 350)
                     {
                        if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                        {
                           this.pU = true;
                           this.pD = false;
                        }
                        else
                        {
                           this.pU = false;
                           this.pD = true;
                        }
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = false;
                     }
                  }
               }
            }
         }
         else if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            if((this.tg.x > world.right - 300 || this.tg.x < world.left + 300 || this.tgdx < this.tg.RQ) && ati == C._basic && (this.tg.ati == C._hurt && this.tg.ai == C._lie || this.tg.invC < -5 || invC > 5 || this.tg.invC2 > 5) && world.clock > 200)
            {
               if(x > world.left + 700 && this.tgdx > 0 || x > world.right - 700)
               {
                  this.pR = false;
                  this.pL = true;
                  if(st > 300)
                  {
                     if(ai != C._run && Global.r[Global.rp++ % 5000] as Number < 0.4)
                     {
                        this.AiInsertKey("ll");
                     }
                  }
               }
               else
               {
                  this.pR = true;
                  this.pL = false;
                  if(st > 300)
                  {
                     if(ai != C._run && Global.r[Global.rp++ % 5000] as Number < 0.4)
                     {
                        this.AiInsertKey("rr");
                     }
                  }
               }
               if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
               {
                  this.pU = true;
                  this.pD = false;
               }
               else
               {
                  this.pU = false;
                  this.pD = true;
               }
               return false;
            }
            if(this.tgdx > 200 || this.tgdx > 20 && facing == 1)
            {
               this.pR = true;
               this.pL = false;
               if(st > 300)
               {
                  if(this.tgdx > 900 || Global.r[Global.rp++ % 5000] as Number < 0.03)
                  {
                     this.AiInsertKey("rr");
                  }
               }
            }
            else if(this.tgdx < -200 || this.tgdx < -20 && facing == 0)
            {
               this.pR = false;
               this.pL = true;
               if(st > 300)
               {
                  if(this.tgdx < -900 || Global.r[Global.rp++ % 5000] as Number < 0.03)
                  {
                     this.AiInsertKey("ll");
                  }
               }
            }
            else
            {
               this.pL = false;
               this.pR = false;
            }
            if(!isSoldier || this.tgdxA < 1500)
            {
               if(this.tgRQ <= this.myRQ || this.tgdxA < 900 || this.tg.mp < 50 || this.tg.ati == C._hurt || diff >= 3)
               {
                  if(this.tgdz > 45)
                  {
                     this.pD = true;
                     this.pU = false;
                  }
                  else if(this.tgdz < -45)
                  {
                     this.pU = true;
                     this.pD = false;
                  }
                  else
                  {
                     this.pU = false;
                     this.pD = false;
                  }
               }
               else if(this.tgRQ > this.myRQ)
               {
                  if(this.tgdxA > 1000 && this.tgdzA < 280)
                  {
                     if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                     {
                        this.pU = true;
                        this.pD = false;
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = true;
                     }
                  }
                  else
                  {
                     this.pU = false;
                     this.pD = false;
                  }
               }
            }
            if(ati == C._basic && ai == C._run)
            {
               if(this.tgdzA > 180 && this.tgdxA < 230)
               {
                  if(facing == 0)
                  {
                     this.pR = false;
                     this.pL = true;
                  }
                  else
                  {
                     this.pR = true;
                     this.pL = false;
                  }
               }
            }
            if((Global.r[Global.rp++ % 5000] as Number < 0.04 || Global.r[Global.rp++ % 5000] as Number < 0.2 && ai == C._run && st > stDashDeducted) && this.tgdxA < 850 && this.tgdzA < 270)
            {
               this.AiInsertKey("j");
            }
         }
         return true;
      }
      
      private function AiApproachRange() : Boolean
      {
         // method body index: 1564 method index: 1926
         if(this.tg.bt_region != bt_region && (this.tgdxA > 1200 || this.tgdzA > 800))
         {
            return this.AiApproachRegion(this.tg.bt_region);
         }
         if(rid != null)
         {
            if(faceTg && this.tgdxA > 400)
            {
               if(this.tgdx > 850)
               {
                  this.pR = true;
                  this.pL = false;
                  if(this.tgdx > 2500 || x < world.left + 200)
                  {
                     if(this.tgdxA / this.tgdzA > 2.5 && Global.r[Global.rp++ % 5000] as Number < 0.2)
                     {
                        this.AiInsertKey("rr");
                     }
                  }
               }
               else if(this.tgdx < -850)
               {
                  this.pR = false;
                  this.pL = true;
                  if(this.tgdx < -2500 || x > world.right - 200)
                  {
                     if(this.tgdxA / this.tgdzA > 2.5 && Global.r[Global.rp++ % 5000] as Number < 0.2)
                     {
                        this.AiInsertKey("ll");
                     }
                  }
               }
               else
               {
                  this.pL = false;
                  this.pR = false;
               }
               if(rid.ai == C._run && rid.ati == C._basic)
               {
                  if(this.tgdxA > 600 && this.tgdxA < 1600)
                  {
                     if(facing == 0)
                     {
                        this.pR = false;
                        this.pL = true;
                     }
                     else
                     {
                        this.pR = true;
                        this.pL = false;
                     }
                  }
               }
               if(!isSoldier || this.tgdxA < 1500)
               {
                  if(tgDash || this.tgdxA < 500 && this.tgdzA < 280)
                  {
                     if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                     {
                        this.pU = true;
                        this.pD = false;
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = true;
                     }
                  }
                  if(this.tgRQ <= this.myRQ || this.tgdxA < 900 || this.tg.mp < 50 || this.tg.ati == C._hurt || diff >= 3)
                  {
                     if(this.tgdz > 45)
                     {
                        this.pD = true;
                        this.pU = false;
                     }
                     else if(this.tgdz < -45)
                     {
                        this.pU = true;
                        this.pD = false;
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = false;
                     }
                  }
                  else if(this.tgRQ > this.myRQ)
                  {
                     if(this.tgdxA > 1000 && this.tgdzA < 280)
                     {
                        if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                        {
                           this.pU = true;
                           this.pD = false;
                        }
                        else
                        {
                           this.pU = false;
                           this.pD = true;
                        }
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = false;
                     }
                  }
               }
               if(rid.ai == C._run && Global.r[Global.rp++ % 5000] as Number < 0.1 && Global.r[Global.rp++ % 5000] as Number < 0.1)
               {
                  this.AiInsertKey("j");
               }
            }
            else
            {
               if(rid.obsx > 0)
               {
                  this.pR = true;
                  this.pL = false;
                  this.AiInsertKey("rr");
                  rid.obsx = 0;
               }
               else if(rid.obsx < 0)
               {
                  this.pR = false;
                  this.pL = true;
                  this.AiInsertKey("ll");
                  rid.obsx = 0;
               }
               else
               {
                  if(rid.ai != C._rotate_end && (this.tgdxA > 1200 || x < world.left + 200 || x > world.right - 200 || this.tgdzA > 300 && this.tgdxA > 500 || this.tg.facing != facing && this.tgdxA > 700))
                  {
                     if(this.tgdx < 0)
                     {
                        this.AiInsertKey("ll");
                        this.pL = true;
                        this.pR = false;
                        return false;
                     }
                     this.AiInsertKey("rr");
                     this.pL = false;
                     this.pR = true;
                     return false;
                  }
                  if(rid.ai == C._run && this.tg.facing == facing && Global.r[Global.rp++ % 5000] as Number < 0.03)
                  {
                     this.AiInsertKey("j");
                  }
                  else if(facing == 0)
                  {
                     this.pR = true;
                     this.pL = false;
                     if(rid.ati == C._basic && rid.ai == C._walk)
                     {
                        this.AiInsertKey("rr");
                     }
                  }
                  else
                  {
                     this.pL = true;
                     this.pR = false;
                     if(rid.ati == C._basic && rid.ai == C._walk)
                     {
                        this.AiInsertKey("ll");
                     }
                  }
               }
               if(!isSoldier || this.tgdxA < 1500)
               {
                  if(ati != C._basic && this.tgdxA > 400)
                  {
                     if(this.tgdz > 45)
                     {
                        this.pD = true;
                        this.pU = false;
                     }
                     else if(this.tgdz < -45)
                     {
                        this.pU = true;
                        this.pD = false;
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = false;
                     }
                  }
                  else if(this.tg.ati != C._hurt)
                  {
                     if(this.tgdxA < 1000 && this.tgdzA < 350)
                     {
                        if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                        {
                           this.pU = true;
                           this.pD = false;
                        }
                        else
                        {
                           this.pU = false;
                           this.pD = true;
                        }
                     }
                     else
                     {
                        this.pU = false;
                        this.pD = false;
                     }
                  }
               }
            }
         }
         else if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            if(!this.escTg || ati != C._basic || this.tg.ai == C._dash_attack || diff >= 3)
            {
               if(!this.withFriend)
               {
                  if(this.tgdx > 700 || this.tgdx > 20 && facing == 1)
                  {
                     this.pR = true;
                     this.pL = false;
                     if(st > 300 && (this.tgdx > 3000 || Global.r[Global.rp++ % 5000] as Number < 0.03))
                     {
                        this.AiInsertKey("rr");
                     }
                  }
                  else if(this.tgdx < -700 || this.tgdx < -20 && facing == 0)
                  {
                     this.pR = false;
                     this.pL = true;
                     if(st > 300 && (this.tgdx < -3000 || Global.r[Global.rp++ % 5000] as Number < 0.03))
                     {
                        this.AiInsertKey("ll");
                     }
                  }
                  else
                  {
                     this.pL = false;
                     this.pR = false;
                  }
                  if(ati == C._basic && ai == C._run)
                  {
                     if(this.tgdxA > 350 && this.tgdxA < 1600)
                     {
                        if(facing == 0)
                        {
                           this.pR = false;
                           this.pL = true;
                        }
                        else
                        {
                           this.pR = true;
                           this.pL = false;
                        }
                     }
                  }
               }
               else
               {
                  if(this.tgdx > 450 || this.tgdx > 20 && facing == 1)
                  {
                     this.pR = true;
                     this.pL = false;
                     if(st > 300 && (this.tgdx > 1200 || Global.r[Global.rp++ % 5000] as Number < 0.03))
                     {
                        this.AiInsertKey("rr");
                     }
                  }
                  else if(this.tgdx < -450 || this.tgdx < -20 && facing == 0)
                  {
                     this.pR = false;
                     this.pL = true;
                     if(st > 300 && (this.tgdx < -1200 || Global.r[Global.rp++ % 5000] as Number < 0.03))
                     {
                        this.AiInsertKey("ll");
                     }
                  }
                  else
                  {
                     this.pL = false;
                     this.pR = false;
                  }
                  if(ati == C._basic && ai == C._run)
                  {
                     if(this.tgdxA > 350 && this.tgdxA < 800)
                     {
                        if(facing == 0)
                        {
                           this.pR = false;
                           this.pL = true;
                        }
                        else
                        {
                           this.pR = true;
                           this.pL = false;
                        }
                     }
                  }
               }
               if(Global.r[Global.rp++ % 5000] as Number < 0.04 && this.tgdxA < 850 && this.tgdzA < 270)
               {
                  this.AiInsertKey("j");
               }
               if(this.tg.ati != C._hurt && this.tgdxA <= 400 && (this.tgdzA < 150 || this.tgdxA / this.tgdzA < 2) && !this.withFriend)
               {
                  if(st > 200 && world.clock % 6000 < 3000)
                  {
                     this.escTg = true;
                  }
                  else if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                  {
                     this.pU = true;
                     this.pD = false;
                  }
                  else
                  {
                     this.pU = false;
                     this.pD = true;
                  }
               }
               else if(this.tgdxA > 400 || this.tg.ati == C._hurt || diff >= 3)
               {
                  if(this.tgdz > 45)
                  {
                     this.pD = true;
                     this.pU = false;
                  }
                  else if(this.tgdz < -45)
                  {
                     this.pU = true;
                     this.pD = false;
                  }
                  else
                  {
                     this.pU = false;
                     this.pD = false;
                  }
               }
               else if(this.tgdz > 250)
               {
                  this.pD = true;
                  this.pU = false;
               }
               else if(this.tgdz < -250)
               {
                  this.pU = true;
                  this.pD = false;
               }
               else
               {
                  this.pU = false;
                  this.pD = false;
               }
            }
            else
            {
               if(x > world.left + 700 && this.tgdx > 0 || x > world.right - 700)
               {
                  this.pR = false;
                  this.pL = true;
                  if(st > 300)
                  {
                     if(ai != C._run && Global.r[Global.rp++ % 5000] as Number < 0.5)
                     {
                        this.AiInsertKey("ll");
                     }
                  }
               }
               else
               {
                  this.pR = true;
                  this.pL = false;
                  if(st > 300)
                  {
                     if(ai != C._run && Global.r[Global.rp++ % 5000] as Number < 0.5)
                     {
                        this.AiInsertKey("rr");
                     }
                  }
               }
               if(Global.r[Global.rp++ % 5000] as Number < 0.2)
               {
                  if(this.tgRQ <= this.myRQ)
                  {
                     if(this.tgdxA > this.tgdzA / 2)
                     {
                        if(this.tgdz < -20)
                        {
                           this.pU = true;
                           this.pD = false;
                        }
                        else if(this.tgdz > 20)
                        {
                           this.pU = false;
                           this.pD = true;
                        }
                        else
                        {
                           this.pU = false;
                           this.pD = false;
                        }
                     }
                  }
                  else if(world.bg != null && (z > world.bg.topY2 + 200 && this.tgdz > 0 || z > world.bg.botY2 - 200))
                  {
                     this.pU = true;
                     this.pD = false;
                  }
                  else
                  {
                     this.pU = false;
                     this.pD = true;
                  }
               }
               if(Global.r[Global.rp++ % 5000] as Number < 0.2 && ai == C._run)
               {
                  this.AiInsertKey("j");
               }
               if(this.tgdxA > 900 || st < 100 || this.withFriend || this.tg.ati == C._hurt)
               {
                  this.escTg = false;
               }
            }
         }
         return true;
      }
      
      private function AiApproachWithItem() : Boolean
      {
         // method body index: 1565 method index: 1927
         if(this.tg.bt_region != bt_region && (this.tgdxA > 1200 || this.tgdzA > 800))
         {
            return this.AiApproachRegion(this.tg.bt_region);
         }
         if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            if(this.tgdx > 30)
            {
               this.pR = true;
               this.pL = false;
               if(st > 300 && this.tgdx < 400 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("rr");
               }
            }
            else if(this.tgdx < -30)
            {
               this.pR = false;
               this.pL = true;
               if(st > 300 && this.tgdx > -400 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("ll");
               }
            }
            else
            {
               this.pL = false;
               this.pR = false;
            }
            if(this.tgRQ <= this.myRQ || this.tgdxA < 900 || this.tg.mp < 50 || this.tg.ati == C._hurt || diff >= 3)
            {
               if(this.tgdz > 45)
               {
                  this.pD = true;
                  this.pU = false;
               }
               else if(this.tgdz < -45)
               {
                  this.pU = true;
                  this.pD = false;
               }
               else
               {
                  this.pU = false;
                  this.pD = false;
               }
            }
            if(ati == C._basic && ai == C._run)
            {
               if(this.tgdzA > 180 && this.tgdxA < 230)
               {
                  if(facing == 0)
                  {
                     this.pR = false;
                     this.pL = true;
                  }
                  else
                  {
                     this.pR = true;
                     this.pL = false;
                  }
               }
            }
            if(Global.r[Global.rp++ % 5000] as Number < 0.04 && this.tgdxA < 550 && this.tgdzA < 170)
            {
               this.AiInsertKey("j");
            }
         }
         return true;
      }
      
      private function AiApproachItem() : void
      {
         // method body index: 1566 method index: 1928
         if(ite != null || this.tg.hdr != null)
         {
            this.tg = null;
            return;
         }
         if(this.tg.bt_region != bt_region && (this.tgdxA > 1200 || this.tgdzA > 800))
         {
            this.AiApproachRegion(this.tg.bt_region);
            return;
         }
         if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            this.pL = false;
            this.pR = false;
            if(this.tgdx > 0)
            {
               if(this.tgdx > 60)
               {
                  this.pR = true;
                  this.pL = false;
               }
               if(ai != C._run && this.tgdxA > 600 && Global.r[Global.rp++ % 5000] as Number < 0.8 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("rr");
               }
            }
            else
            {
               if(this.tgdx < -60)
               {
                  this.pR = false;
                  this.pL = true;
               }
               if(ai != C._run && this.tgdxA > 600 && Global.r[Global.rp++ % 5000] as Number < 0.8 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("ll");
               }
            }
            if(this.tgdz > 20)
            {
               this.pD = true;
               this.pU = false;
            }
            else if(this.tgdz < -20)
            {
               this.pU = true;
               this.pD = false;
            }
            else
            {
               this.pU = false;
               this.pD = false;
            }
            if(ite_t != null && ai < C._pick_item)
            {
               if(ati == C._basic)
               {
                  if(ai == C._run)
                  {
                     if(facing == 0)
                     {
                        this.pR = false;
                        this.pL = true;
                     }
                     else
                     {
                        this.pR = true;
                        this.pL = false;
                     }
                  }
                  else if(ai < C._run)
                  {
                     this.AiInsertKey("a");
                  }
               }
            }
         }
      }
      
      private function AiApproachCamp() : void
      {
         // method body index: 1567 method index: 1929
         if(this.tg.team == team)
         {
            this.tg = null;
            return;
         }
         if(this.tg.bt_region != bt_region && (this.tgdxA > 1200 || this.tgdzA > 800))
         {
            this.AiApproachRegion(this.tg.bt_region);
            return;
         }
         this.tgdx *= 1.5;
         this.tgdxA *= 1.5;
         if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            if(this.tgdz > 20)
            {
               this.pD = true;
               this.pU = false;
            }
            else if(this.tgdz < -20)
            {
               this.pU = true;
               this.pD = false;
            }
            else
            {
               this.pU = false;
               this.pD = false;
            }
            this.pL = false;
            this.pR = false;
            if(this.tg.ite_type == C._itemType_gate || this.tg.ite_type == C._itemType_fence)
            {
               if(this.tgdx > 0 && (this.tg as ObjI).attachO != null && (this.tg as ObjI).attachO.x < x && (this.goAI == ObjH.cmd_FreeMove || this.gox < x))
               {
                  this.tg = (this.tg as ObjI).attachO;
               }
               else if(this.tgdx < 0 && (this.tg as ObjI).attachO != null && (this.tg as ObjI).attachO.x > x && (this.goAI == ObjH.cmd_FreeMove || this.gox > x))
               {
                  this.tg = (this.tg as ObjI).attachO;
               }
            }
            if(this.tgdx > 0)
            {
               if(this.tg.ite_type == C._itemType_gate)
               {
                  if(this.rn && this.tgdzA < 200)
                  {
                     if(this.tgdx > 250)
                     {
                        this.pR = true;
                        this.pL = false;
                     }
                     else if(this.tgdx < 150)
                     {
                        this.pR = false;
                        this.pL = true;
                        return;
                     }
                  }
                  else if(this.tgdx > 60)
                  {
                     this.pR = true;
                     this.pL = false;
                  }
               }
               else if(this.rn && this.tgdzA < 200)
               {
                  if(this.tgdx > 450)
                  {
                     this.pR = true;
                     this.pL = false;
                  }
                  else if(this.tgdx < 350)
                  {
                     this.pR = false;
                     this.pL = true;
                     return;
                  }
               }
               else if(this.tgdx > 60)
               {
                  this.pR = true;
                  this.pL = false;
               }
               if(ai != C._run && this.tgdxA > 600 && Global.r[Global.rp++ % 5000] as Number < 0.8 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("rr");
               }
            }
            else
            {
               if(this.tg.ite_type == C._itemType_gate)
               {
                  if(this.rn && this.tgdzA < 200)
                  {
                     if(this.tgdx < -250)
                     {
                        this.pR = false;
                        this.pL = true;
                     }
                     else if(this.tgdx > -150)
                     {
                        this.pR = true;
                        this.pL = false;
                        return;
                     }
                  }
                  else if(this.tgdx < -60)
                  {
                     this.pR = false;
                     this.pL = true;
                  }
               }
               else if(this.rn && this.tgdzA < 200)
               {
                  if(this.tgdx < -450)
                  {
                     this.pR = false;
                     this.pL = true;
                  }
                  else if(this.tgdx > -350)
                  {
                     this.pR = true;
                     this.pL = false;
                     return;
                  }
               }
               else if(this.tgdx < -60)
               {
                  this.pR = false;
                  this.pL = true;
               }
               if(ai != C._run && this.tgdxA > 600 && Global.r[Global.rp++ % 5000] as Number < 0.8 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("ll");
               }
            }
            if(this.tgdx > 0 && facing == 1 || this.tgdx < 0 && facing == 0)
            {
               if(rid != null)
               {
                  if(this.tgdx > 0)
                  {
                     this.AiInsertKey("rr");
                  }
                  else
                  {
                     this.AiInsertKey("ll");
                  }
               }
               else if(this.tgdx > 0)
               {
                  this.pR = true;
                  this.pL = false;
               }
               else if(this.tgdx < 0)
               {
                  this.pR = true;
                  this.pL = false;
               }
            }
            else if(this.tg.ite_type == C._itemType_gate)
            {
               if(this.tgdxA < 325 + meleeDx && this.tgdzA < 148)
               {
                  this.AiInsertKey("a");
               }
               else if(rid == null)
               {
                  if(this.tgdzA >= 130 && Global.r[Global.rp++ % 5000] as Number < 0.05)
                  {
                     this.AiInsertKey("j");
                  }
               }
            }
            else if(this.tgdxA < 325 + meleeDx && this.tgdzA < 148)
            {
               this.AiInsertKey("a");
            }
            else if(rid == null)
            {
               if(this.tgdzA >= 130 && Global.r[Global.rp++ % 5000] as Number < 0.05)
               {
                  this.AiInsertKey("j");
               }
            }
         }
      }
      
      private function AiApproachCastle() : void
      {
         // method body index: 1568 method index: 1930
         if(this.tg.team == team)
         {
            this.tg = null;
            return;
         }
         if(this.tg.bt_region != bt_region && (this.tgdxA > 1200 || this.tgdzA > 800))
         {
            this.AiApproachRegion(this.tg.bt_region);
            return;
         }
         if(this.tg.facing == 0)
         {
            if(this.tgdz < 0)
            {
               this.tgdx += this.tgdz * 1.315;
            }
            this.tgdx -= 100;
            if(this.tgdz < -600)
            {
               this.tgdz += 600;
            }
            else
            {
               this.tgdz = 0;
            }
            this.tgdzA = Math.abs(this.tgdz);
            this.tgdxA = Math.abs(this.tgdx);
         }
         else
         {
            if(this.tgdz < 0)
            {
               this.tgdx -= this.tgdz * 1.315;
            }
            this.tgdx += 100;
            if(this.tgdz < -600)
            {
               this.tgdz += 600;
            }
            else
            {
               this.tgdz = 0;
            }
            this.tgdzA = Math.abs(this.tgdz);
            this.tgdxA = Math.abs(this.tgdx);
         }
         if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            this.pL = false;
            this.pR = false;
            if(this.tg.facing == 1)
            {
               this.pR = true;
               this.pL = false;
               if(ai != C._run && this.tgdx > 600 && Global.r[Global.rp++ % 5000] as Number < 0.8 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("rr");
               }
            }
            else
            {
               this.pR = false;
               this.pL = true;
               if(ai != C._run && this.tgdx < -600 && Global.r[Global.rp++ % 5000] as Number < 0.8 && this.tgdzA < this.tgdxA / 1.5)
               {
                  this.AiInsertKey("ll");
               }
            }
            if(this.tgdz > 20)
            {
               this.pD = true;
               this.pU = false;
            }
            else if(this.tgdz < -20)
            {
               this.pU = true;
               this.pD = false;
            }
            else
            {
               this.pU = false;
               this.pD = false;
            }
            if(rid != null && (this.tgdx > 0 && facing == 1 || this.tgdx < 0 && facing == 0))
            {
               if(this.tgdx > 0)
               {
                  this.AiInsertKey("rr");
               }
               else
               {
                  this.AiInsertKey("ll");
               }
            }
            else if(obsx != 0 && this.tgdxA < 550 || this.tgdxA < meleeDx && this.tgdzA < 30 || rid != null && this.tgdxA < meleeDx * 3 && this.tgdzA < 30)
            {
               this.AiInsertKey("a");
               obsx = 0;
            }
            else if(rid == null)
            {
               if(this.tgdzA >= 30 && Global.r[Global.rp++ % 5000] as Number < 0.05)
               {
                  this.AiInsertKey("j");
               }
            }
         }
      }
      
      private function AiApproachHorse() : void
      {
         // method body index: 1569 method index: 1931
         if(rid != null || this.tg.rod != null)
         {
            this.tg = null;
            return;
         }
         if(this.tg.bt_region != bt_region && (this.tgdxA > 1200 || this.tgdzA > 800))
         {
            this.AiApproachRegion(this.tg.bt_region);
            return;
         }
         if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            this.pL = false;
            this.pR = false;
            if(this.tgdx > 0)
            {
               if(this.tgdx > 200)
               {
                  this.pR = true;
                  this.pL = false;
               }
               if(ai != C._run && Global.r[Global.rp++ % 5000] as Number < 0.8 && (this.tgdzA < this.tgdxA / 1.5 || this.tgdzA < 60))
               {
                  this.AiInsertKey("rr");
               }
            }
            else
            {
               if(this.tgdx < -200)
               {
                  this.pR = false;
                  this.pL = true;
               }
               if(ai != C._run && Global.r[Global.rp++ % 5000] as Number < 0.8 && (this.tgdzA < this.tgdxA / 1.5 || this.tgdzA < 60))
               {
                  this.AiInsertKey("ll");
               }
            }
            if(this.tgdz > 20)
            {
               this.pD = true;
               this.pU = false;
            }
            else if(this.tgdz < -20)
            {
               this.pU = true;
               this.pD = false;
            }
            else
            {
               this.pU = false;
               this.pD = false;
            }
         }
      }
      
      private function AiAttackRange() : void
      {
         // method body index: 1570 method index: 1932
         if(rid != null)
         {
            if(Global.r[Global.rp++ % 5000] as Number < 0.5)
            {
               if(this.tgdzA < 60 && this.tgdxA < 900)
               {
                  if(this.tgdx > 0 && facing == 0 || this.tgdx < 0 && facing == 1)
                  {
                     this.AiInsertKey("a");
                  }
               }
            }
            if(!this.AiAttackMove())
            {
               this.AiAttackMove();
            }
         }
         else if(ite != null)
         {
            if(Global.r[Global.rp++ % 5000] as Number < 0.33)
            {
               if(st < 50 || faceTg && this.tgdzA < 100 && this.tgdxA < 250 || !f.onGround || this.tgdxA + this.tgdzA > STQ * 2000 + 700)
               {
                  this.AiInsertKey("a");
               }
            }
         }
         else if(Global.r[Global.rp++ % 5000] as Number < 0.5)
         {
            if(this.tgdxA < 400 || ati != C._basic || ai != C._run)
            {
               if(y < this.landY || this.tgdzA < 60 && this.tgdxA < 900)
               {
                  if(this.tgdx > 0 && facing == 0 || this.tgdx < 0 && facing == 1)
                  {
                     this.AiInsertKey("a");
                  }
               }
            }
            if(Global.r[Global.rp++ % 5000] as Number < 0.33)
            {
               this.AiAttackMove();
            }
         }
      }
      
      private function AiAttackMelee() : void
      {
         // method body index: 1571 method index: 1933
         if((Global.playing_mode == C.mode_duel || Global.playing_mode == C.mode_tournament) && (this.tg.ati == C._hurt && this.tg.ai == C._lie || this.tg.invC < -15 || invC > 15 || this.tg.invC2 > 15) && world.clock > 200)
         {
            return;
         }
         if(Global.r[Global.rp++ % 5000] as Number < 0.5)
         {
            if(rid != null)
            {
               if(this.tgdzA < 170 && this.tgdxA < 750 && (faceTg || this.tg.ati == C._hurt))
               {
                  if(Global.r[Global.rp++ % 5000] as Number < HGQ / 7 || this.tg.ati == C._hurt && this.tgdxA < 400 && Global.r[Global.rp++ % 5000] as Number < HGQ)
                  {
                     this.AiInsertKey("ga");
                  }
                  else
                  {
                     this.AiInsertKey("a");
                  }
                  if(Global.r[Global.rp++ % 5000] as Number < 0.4 || this.tg.rid != null || cat != null)
                  {
                     if(facing == 0)
                     {
                        this.pR = true;
                        this.pL = false;
                     }
                     else
                     {
                        this.pR = false;
                        this.pL = true;
                     }
                  }
                  else
                  {
                     this.pR = false;
                     this.pL = false;
                  }
               }
               if(Global.r[Global.rp++ % 5000] as Number < 0.4 || this.tgdxA > 400 || cat != null || !faceTg)
               {
                  this.AiAttackMove();
               }
            }
            else if(ite != null)
            {
               if(Global.r[Global.rp++ % 5000] as Number < 0.33)
               {
                  if(st < 50 || faceTg && this.tgdzA < 100 && this.tgdxA < 250 || !f.onGround || this.tgdxA + this.tgdzA > STQ * 2000 + 700)
                  {
                     this.AiInsertKey("a");
                     if(Global.r[Global.rp++ % 5000] as Number < 0.5)
                     {
                        this.AiInsertKey("g");
                     }
                  }
               }
            }
            else
            {
               if(faceTg && (y < this.landY || ((this.keyP & C._kG) != C._kG || stun > 0 || this.tg.ati != C._attack && this.tg.ati != C._custom) && this.tgdzA < meleeDz && (this.tgdxA < meleeDx || ati == C._basic && (ati == C._run && this.tgdxA < meleeDx + 170)) && (this.tgdx > -10 && facing == 0 || this.tgdx < 10 && facing == 1)))
               {
                  this.AiInsertKey("a");
               }
               if(Global.r[Global.rp++ % 5000] as Number < 0.4)
               {
                  this.AiAttackMove();
               }
            }
         }
      }
      
      private function AiAttackMove() : Boolean
      {
         // method body index: 1572 method index: 1934
         if(a.a_keyTgr != null)
         {
            this.atgr_i = Math.floor((Global.r[Global.rp++ % 5000] as Number) * a.a_keyTgr.length);
            this.atgr = a.a_keyTgr[this.atgr_i] as A_KeyTgr;
            aa = ((spt.actionGroup[this.atgr.agi] as ActionGroup).action[this.atgr.ati] as Array)[this.atgr.ai] as Action;
            if(this.atgr.pollhp == 0)
            {
               if(aa != null && this.atgr.mp <= mp && this.atgr.mp <= mMp2 && this.atgr.hp / 1000 * mHpRed <= hp - 1 && this.tgdz > aa.aiz1 && this.tgdz < aa.aiz2)
               {
                  if(facing == 0)
                  {
                     if(this.tgdx > aa.aix1 && this.tgdx < aa.aix2)
                     {
                        this.AiInsertKey(this.atgr.k);
                        return true;
                     }
                  }
                  else if(this.tgdx > aa.aix1b && this.tgdx < aa.aix2b)
                  {
                     this.AiInsertKey(this.atgr.kr);
                     return true;
                  }
               }
            }
            else if(this.atgr.pollhp < 0)
            {
               if(aa != null && this.atgr.mp <= mp && this.atgr.mp <= mMp2 && this.atgr.hp / 1000 * mHpRed <= hp - 1 && (hp_add == 0 && hp < -mHpRed * this.atgr.pollhp / 100 || this.tgdz > aa.aiz1 && this.tgdz < aa.aiz2 && this.tgdx > aa.aix1 && this.tgdx < aa.aix2))
               {
                  this.AiInsertKey(this.atgr.k);
                  return true;
               }
            }
            else if(world.clock >= this.pollWait)
            {
               this.pollWait = world.clock + 30;
               if(this.atgr.pollhp > 0 && (hp_add == 0 && hp < mHpRed * this.atgr.pollhp / 100 || commanderObj != null && commanderObj.hp < commanderObj.mHpRed * this.atgr.pollhp / 100))
               {
                  if(facing == 0)
                  {
                     this.AiInsertKey(this.atgr.k);
                  }
                  else
                  {
                     this.AiInsertKey(this.atgr.kr);
                  }
               }
               else if(this.atgr.pollhp > 0)
               {
                  ii = wobj.length - 1;
                  while(ii >= 0)
                  {
                     oo = wobj[ii] as ObjH;
                     if(oo != null && oo != this && oo.type == Spt.HUMAN && oo.team == team && oo.ix > ix - aa.aix1 && oo.ix < ix + aa.aix1 && oo.iz > iz - aa.aiz1 && oo.iz < iz + aa.aiz1)
                     {
                        if(oo.hp_add == 0 && oo.hp < oo.mHpRed * this.atgr.pollhp / 100 && oo.hp > 0)
                        {
                           if(facing == 0)
                           {
                              this.AiInsertKey(this.atgr.k);
                           }
                           else
                           {
                              this.AiInsertKey(this.atgr.kr);
                           }
                           return true;
                        }
                     }
                     --ii;
                  }
               }
            }
         }
         return false;
      }
      
      private function AiDefend() : void
      {
         // method body index: 1573 method index: 1935
         if(ati != C._hurt)
         {
            if(tgDash && Global.r[Global.rp++ % 5000] as Number < 0.7 - diff02)
            {
               this.AiPressKey(C._keyG);
               if(ai != C._run)
               {
                  if(this.tgdx < -30 && facing == 1)
                  {
                     this.pR = false;
                     this.pL = true;
                  }
                  else if(this.tgdx > 30 && facing == 0)
                  {
                     this.pR = true;
                     this.pL = false;
                  }
                  else
                  {
                     this.pR = false;
                     this.pL = false;
                  }
               }
            }
            else if(Global.r[Global.rp++ % 5000] as Number < 0.5 - diff02)
            {
               if(this.tg.ati == C._custom || this.tg.ati == C._attack || this.tg.ai == C._run)
               {
                  this.AiPressKey(C._keyG);
                  if(ai != C._run)
                  {
                     if(this.tgdx < -30 && facing == 1)
                     {
                        this.pR = false;
                        this.pL = true;
                     }
                     else if(this.tgdx > 30 && facing == 0)
                     {
                        this.pR = true;
                        this.pL = false;
                     }
                     else
                     {
                        this.pR = false;
                        this.pL = false;
                     }
                  }
               }
               else
               {
                  this.keyP &= ~C._kG;
               }
            }
         }
         else if(Global.r[Global.rp++ % 5000] as Number < 1 / (diff * 2 + 4) && this.allowsom && !this.isSoldier)
         {
            if(ai >= C._fall1 && ai <= C._fall_spin3 || ai == C._fall_hit_wall || ai == C._somersault)
            {
               this.inFallAct = true;
            }
            else
            {
               this.inFallAct = false;
            }
            if(ai == C._lie)
            {
               rr = Global.r[Global.rp++ % 5000] as Number;
               if(this.tgdxzA < 400)
               {
                  rr /= 3;
               }
               if(rr < 0.05)
               {
                  this.AiInsertKey("ll");
               }
               else if(rr < 0.1)
               {
                  this.AiInsertKey("rr");
               }
               else if(rr < 0.15)
               {
                  this.AiInsertKey("uu");
               }
               else if(rr < 0.2)
               {
                  this.AiInsertKey("dd");
               }
               else if(rr < 0.25)
               {
                  this.AiInsertKey("j");
               }
            }
            else if(this.inFallAct)
            {
               rr = Global.r[Global.rp++ % 5000] as Number;
               if(this.tgdxzA < 400)
               {
                  rr /= 3;
               }
               if(rr < 0.05)
               {
                  this.AiInsertKey("ll");
               }
               else if(rr < 0.1)
               {
                  this.AiInsertKey("rr");
               }
               else if(rr < 0.15)
               {
                  this.AiInsertKey("uu");
               }
               else if(rr < 0.2)
               {
                  this.AiInsertKey("dd");
               }
               else if(rr < 0.25)
               {
                  this.AiInsertKey("j");
               }
            }
         }
      }
      
      private function AiFollowCommanderWhenNoTarget() : void
      {
         // method body index: 1574 method index: 1936
         if(this.gor != bt_region && (this.godxA > 1200 || this.godzA > 800))
         {
            this.AiApproachRegion(this.gor);
            return;
         }
         if(this.godx > 600)
         {
            this.pR = true;
            this.pL = false;
            if(this.ai != C._run)
            {
               this.AiInsertKey("rr");
            }
         }
         else if(this.godx < -600)
         {
            this.pR = false;
            this.pL = true;
            if(this.ai != C._run)
            {
               this.AiInsertKey("ll");
            }
         }
         else if(this.godxA < 200)
         {
            if(rid == null && this.ai == C._run || rid != null && rid.ai == C._run)
            {
               if(facing == 0)
               {
                  this.pR = false;
                  this.pL = true;
               }
               else
               {
                  this.pR = true;
                  this.pL = false;
               }
            }
            else if(commanderObj.facing != facing)
            {
               if(rid == null)
               {
                  if(ai == C._stand && ati == C._basic)
                  {
                     facing = commanderObj.facing;
                  }
               }
               else
               {
                  if(rid.ai == C._stand)
                  {
                     if(commanderObj.facing == 0)
                     {
                        this.AiInsertKey("rr");
                     }
                     else
                     {
                        this.AiInsertKey("ll");
                     }
                  }
                  this.pL = false;
                  this.pR = false;
               }
            }
            else
            {
               this.pL = false;
               this.pR = false;
            }
         }
         else if(this.godx > 0)
         {
            this.pR = true;
            this.pL = false;
         }
         else if(this.godx < 0)
         {
            this.pL = true;
            this.pR = false;
         }
         if(this.godxA < this.godzA)
         {
            if(this.godz > 300)
            {
               this.pD = true;
               this.pU = false;
            }
            else if(this.godz < -300)
            {
               this.pU = true;
               this.pD = false;
            }
            else
            {
               this.pU = false;
               this.pD = false;
            }
         }
         else
         {
            this.pU = false;
            this.pD = false;
         }
      }
      
      private function ApproachGoPoint() : void
      {
         // method body index: 1575 method index: 1937
         if(!this.hasCommander)
         {
            this.approachGoPoint = false;
            return;
         }
         if(this.gor != bt_region && (this.godxA > 1200 || this.godzA > 800))
         {
            this.AiApproachRegion(this.gor);
            return;
         }
         if(this.godx > 600)
         {
            this.pR = true;
            this.pL = false;
            if(rid == null && this.ai != C._run || rid != null && rid.ai != C._run)
            {
               this.AiInsertKey("rr");
            }
         }
         else if(this.godx < -600)
         {
            this.pR = false;
            this.pL = true;
            if(rid == null && this.ai != C._run || rid != null && rid.ai != C._run)
            {
               this.AiInsertKey("ll");
            }
         }
         else if(rid == null && this.ai == C._run || rid != null && rid.ai == C._run)
         {
            if(facing == 0)
            {
               this.pR = false;
               this.pL = true;
            }
            else
            {
               this.pR = true;
               this.pL = false;
            }
         }
         else if(this.godx > 300)
         {
            this.pR = true;
            this.pL = false;
         }
         else if(this.godx < -300)
         {
            this.pR = false;
            this.pL = true;
         }
         if(this.godxA < this.godzA)
         {
            if(this.godz > 150)
            {
               this.pD = true;
               this.pU = false;
            }
            else if(this.godz < -150)
            {
               this.pD = false;
               this.pU = true;
            }
         }
         else
         {
            this.pD = false;
            this.pU = false;
         }
         if(this.godzA <= 300 && this.godxA <= 600)
         {
            this.approachGoPoint = false;
            if(this.goAI == ObjH.cmd_GoThere)
            {
               this.goAI = ObjH.cmd_Stay;
               if(bt_team >= 0)
               {
                  World.bt_cn[bt_team] -= spt.soldierQ + 15;
               }
            }
            else if(this.goAI == ObjH.cmd_Come)
            {
               this.goAI = ObjH.cmd_KeepClose;
            }
            else if(this.goAI == ObjH.cmd_GoThereThenFree)
            {
               this.goAI = ObjH.cmd_FreeMove;
            }
         }
         if(bt_region == this.gos)
         {
            if(bt_team >= 0)
            {
               World.bt_cn[bt_team] -= spt.soldierQ + 15;
            }
            this.goAI = ObjH.cmd_FreeMove;
            this.gos = -1;
         }
      }
      
      public function Reset() : void
      {
         // method body index: 1576 method index: 1938
         stucking = 0;
         dizzy = 0;
         this.st_s = 0;
         hp_add = 0;
         this.pollWait = 0;
         outerBound = false;
         quiet = false;
         disableDust = false;
         invC = 0;
         dieCounter = 0;
         die = false;
         vx = vy = vz = 0;
         mpu = 0;
         useAb = false;
         aOwner = this;
         this.keyP = 0;
         this.keyS = "----------";
         this.keyS1 = "";
         this.keyS2 = "";
         this.keyS3 = "";
         this.keyS4 = "";
         this.keyS5 = "";
         this.keyL = [-100,-100,-100,-100,-100,-100,-100,-100,-100,-100];
         obsx = 0;
         this.horseLife = 0;
         classlevel = 0;
         cloneParent = null;
         flagObj = null;
         commanderObj = null;
         this.commanding = 0;
         this.commandcounter = 0;
         this.goAI = ObjH.cmd_KeepClose;
         this.listenAllHuman = false;
         psz = 0;
         this.LabelBig = 0;
         this.half_i = 2;
         bt_team = -1;
         bt_region = 0;
         this.gos = -1;
         this.horseOwner = null;
         this.ownHorse = null;
         this.rebornNearHero = null;
         this.rebornNearSoldier = null;
         this.newObjI = null;
         this.standedO = null;
         this.tg = null;
         this.tgh = null;
         this.tgi = null;
         this.have_fall_action = true;
         this.wasHorse = false;
         this.lhw = false;
         this.nextAgi = 0;
         this.nextAti = 0;
         this.nextAi = 0;
      }
      
      override public function ReleaseAll() : void
      {
         // method body index: 1577 method index: 1939
         this.normalAg = null;
         this.guardAg = null;
         this.catchAg = null;
         this.heavyAg = null;
         this.rideAg = null;
         this.horseOwner = null;
         this.ownHorse = null;
         this.nameBm = null;
         this.rp = null;
         this.rp_2 = null;
         this.rPA = null;
         this.rPA_2 = null;
         this.rPAH = null;
         this.rPA_2H = null;
         lp = null;
         refF = null;
         this.keyL = null;
         this.atiA = null;
         this.cre = null;
         this.atgr = null;
         this.newObjI = null;
         this.newAb = null;
         this.newB = null;
         this.rebornNearHero = null;
         this.rebornNearSoldier = null;
         this.rod_f = null;
         this.rod_f_rid = null;
         this.f_rid = null;
         this.f_cat = null;
         this.catAb = null;
         this.catB = null;
         this.f_ite = null;
         this.iteAb = null;
         this.iteB = null;
         this.cgB = null;
         this.standedO = null;
         this.funcs = null;
         this.tg = null;
         this.tgh = null;
         this.tgi = null;
         cloneParent = null;
         flagObj = null;
         super.ReleaseAll();
      }
      
      public function DramaAI() : void
      {
         // method body index: 1578 method index: 1940
         this.keyS1 = "";
         this.keyS2 = "";
         this.keyS3 = "";
         this.keyS4 = "";
         this.keyS5 = "";
         this.keyP = 0;
         this.pU = this.pD = this.pL = this.pR = false;
         this.keyS1 = this.keyS2 = this.keyS3 = this.keyS4 = this.keyS5 = "";
         if(dramaA.c != -1)
         {
            con = dramaA.c;
         }
         if(dramaA.t != -2)
         {
            team = aTeam = dramaA.t;
         }
         if(dramaA.x != -1 && dramaA.ac == null)
         {
            if(dramaA.x > x + spt.walkSpeedX)
            {
               this.pR = true;
               if(dramaA.x > x + spt.runSpeedX * 40)
               {
                  this.keyS2 = facing == 0 ? "rr" : "ll";
               }
            }
            else if(dramaA.x < x - spt.walkSpeedX)
            {
               this.pL = true;
               if(dramaA.x < x - spt.runSpeedX * 40)
               {
                  this.keyS2 = facing == 0 ? "ll" : "rr";
               }
            }
            else
            {
               ix = x = dramaA.x;
               if(dramaA.f != -1)
               {
                  facing = dramaA.f;
               }
            }
            if(ati == C._basic && ai == C._run)
            {
               this.pL = this.pR = false;
               if(dramaA.x > x - spt.runSpeedX * 15 && dramaA.x < x + spt.runSpeedX * 15)
               {
                  if(facing == 0)
                  {
                     this.pL = true;
                  }
                  else if(facing == 1)
                  {
                     this.pR = true;
                  }
               }
               if(dramaA.z > z + spt.runSpeedX * this.zDiv)
               {
                  this.pD = true;
               }
               else if(dramaA.z < z - spt.runSpeedX * this.zDiv)
               {
                  this.pU = true;
               }
               else
               {
                  iz = z = dramaA.z;
               }
            }
            else if(dramaA.z > z + spt.walkSpeedX * this.zDiv)
            {
               this.pD = true;
            }
            else if(dramaA.z < z - spt.walkSpeedX * this.zDiv)
            {
               this.pU = true;
            }
            else
            {
               iz = z = dramaA.z;
            }
            if(world.drama_hit_a)
            {
               this.pL = this.pR = false;
               this.pU = this.pD = false;
               iz = z = dramaA.z;
               ix = x = dramaA.x;
               if(dramaA.y != -1)
               {
                  iy = y = dramaA.y;
                  if(y > this.landY)
                  {
                     landY = y;
                  }
               }
               else
               {
                  iy = y = 0;
               }
               if(dramaA.f != -1)
               {
                  facing = dramaA.f;
               }
               SetA(C._nor,C._basic,C._stand);
               vx = vy = vz = 0;
               this.keyS2 = "";
               this.keyS1 = "";
            }
            if(dramaA.x == ix && dramaA.z == iz)
            {
               dramaA = null;
            }
            else if(this.obsx != 0)
            {
               this.keyS1 = "j";
               obsx = 0;
            }
         }
         else if(dramaA.wac != null)
         {
            if(a.name.toUpperCase() == dramaA.wac.toUpperCase())
            {
               dramaA = null;
            }
            else if(dramaA.wac.toUpperCase() == "K" && f.allowKeyTrigger)
            {
               dramaA = null;
            }
            else if(dramaA.wac.toUpperCase() == "CREOBJ" && f.cre != null)
            {
               dramaA = null;
            }
         }
         else
         {
            dizzy = 0;
            if(dramaA.ac == "hp1")
            {
               this.mHpRed = this.mHp = this.hp = 1;
            }
            else if(dramaA.ac == "fall")
            {
               SetA(C._nor,C._hurt,C._fall1);
               this.vy = -30;
            }
            else if(dramaA.ac == "hp0")
            {
               this.mHpRed = this.mHp = this.hp = 0;
            }
            else if(dramaA.ac == "inv")
            {
               this.invC = -50;
            }
            else if(dramaA.ac == "inv50")
            {
               this.invC = 50;
            }
            else if(dramaA.ac == "inv0")
            {
               this.invC = 0;
            }
            else if(dramaA.ac == "brk0")
            {
               this.brk = 0;
               this.brkin = 0;
            }
            else if(dramaA.ac == "brknow")
            {
               this.brk = World.brkGuard * 2;
            }
            else if(dramaA.ac == "guard")
            {
               SetA(C._gua,C._basic,C._stand);
               lastGuard = world.clock;
            }
            else if(dramaA.ac == "dizzy")
            {
               dizzy = 300;
               SetA(C._nor,C._hurt,C._dizzy);
            }
            else if(dramaA.ac == "run_fixed_speed")
            {
               this.funcs[C._basic][C._run] = this.A_run_drama_loop;
            }
            else if(dramaA.ac != null)
            {
               if(agi == C._gua)
               {
                  lastGuard = 0;
               }
               if(dramaA.x != -1)
               {
                  iz = z = dramaA.z;
                  ix = x = dramaA.x;
                  if(dramaA.y != -1)
                  {
                     iy = y = dramaA.y;
                     if(y > this.landY)
                     {
                        landY = y;
                     }
                  }
                  vx = vy = vz = 0;
               }
               dramaai_gi = 0;
               while(dramaai_gi < spt.actionGroup.length)
               {
                  dramaai_ag = spt.actionGroup[dramaai_gi] as ActionGroup;
                  if(dramaai_ag != null)
                  {
                     dramaai_ti = 0;
                     while(dramaai_ti < 4)
                     {
                        dramaai_tempA = dramaai_ag.action[dramaai_ti] as Array;
                        if(dramaai_tempA != null)
                        {
                           dramaai_ai = 0;
                           while(dramaai_ai < dramaai_tempA.length)
                           {
                              dramaai_tempAc = dramaai_tempA[dramaai_ai] as Action;
                              if(dramaai_tempAc != null)
                              {
                                 if(dramaai_tempAc.name.toUpperCase() == dramaA.ac.toUpperCase())
                                 {
                                    SetA(dramaai_gi,dramaai_ti,dramaai_ai);
                                    if(dramaA.ac.toUpperCase() == "BREAKGUARD")
                                    {
                                       if(facing == 0)
                                       {
                                          vx = -20;
                                       }
                                       else
                                       {
                                          vx = 20;
                                       }
                                    }
                                    else if(dramaA.ac.toUpperCase() == "SOMERSAULT")
                                    {
                                       vx = facing == 0 ? -spt.jumpSpeedX * dramaai_ag.speedXRate * 1.3 : spt.jumpSpeedX * dramaai_ag.speedXRate * 1.3;
                                       vy = -27;
                                       this.MakeDustNow();
                                       world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
                                    }
                                    else if(dramaA.ac.toUpperCase() == "SKY_ROLL")
                                    {
                                       vx = facing == 0 ? spt.dashSpeedX * dramaai_ag.speedXRate : -spt.dashSpeedX * dramaai_ag.speedXRate;
                                       vy = spt.dashSpeedY * dramaai_ag.speedYRate;
                                       this.MakeDustNow();
                                       world.PlaySfx(G.sfxJump,ix,iy,iz,!quiet);
                                    }
                                    break;
                                 }
                              }
                              ++dramaai_ai;
                           }
                        }
                        ++dramaai_ti;
                     }
                  }
                  ++dramaai_gi;
               }
            }
            if(dramaA.f != -1)
            {
               facing = dramaA.f;
            }
            dramaA = null;
         }
      }
      
      public function CommandCome(param1:int, param2:int) : void
      {
         // method body index: 1579 method index: 1941
         ii = world.objT.length - 1;
         while(ii >= 0)
         {
            if(world.objT[ii] is ObjE)
            {
               comNewObjE = world.objT[ii] as ObjE;
               if(comNewObjE.team == team && comNewObjE.startFi == World.gopointF)
               {
                  comNewObjE.Delete();
               }
            }
            --ii;
         }
         if(G.keyC_whole == 2)
         {
            if(World.last_command_ai_half == ObjH.cmd_Come || World.last_command_ai_half == ObjH.cmd_KeepClose)
            {
               World.last_command_ai_half = ObjH.cmd_FreeMove;
            }
         }
         else
         {
            World.last_command_ai_half = ObjH.cmd_KeepClose;
         }
         World.last_command_ai = ObjH.cmd_KeepClose;
         comNewObjE = world.AddObjT(World.gopointF,param1,param2 + 5,0,0,1,World.gopointBlend,World.gopointZ);
         comNewObjE.followObj = this;
         comNewObjE.team = team;
         ii = wobjZ.length - 1;
         while(ii >= 0)
         {
            ooh = wobjZ[ii] as ObjH;
            if(ooh != null && ooh != this && ooh.type == Spt.HUMAN && (ooh.hp > 0 || Global.battleMode) && (Global.battleMode && ooh.bt_team == bt_team && (ooh.bt_troop == null || ooh.bt_troop.selected) || !Global.battleMode && ooh.team == team) && ooh.con < 0 && (ooh.ai != C._kneel || ooh.ati != C._basic) && (ooh.commanderObj == this || ooh.listenAllHuman))
            {
               if(ooh.half_i >= G.keyC_whole)
               {
                  ooh.gox = param1;
                  ooh.goz = param2;
                  ooh.goAI = ObjH.cmd_Come;
                  if(ooh.listenAllHuman)
                  {
                     ooh.commanderObj = this;
                  }
               }
               else
               {
                  ooh.gox = World.last_command_x_half;
                  ooh.goz = World.last_command_y_half;
                  ooh.gor = World.last_command_r_half;
                  ooh.goAI = World.last_command_ai_half;
               }
            }
            --ii;
         }
         comNewObjE = null;
      }
      
      public function CommandGo(param1:int, param2:int) : void
      {
         // method body index: 1580 method index: 1942
         ii = world.objT.length - 1;
         while(ii >= 0)
         {
            if(world.objT[ii] is ObjE)
            {
               comNewObjE = world.objT[ii] as ObjE;
               if(comNewObjE.team == team && comNewObjE.startFi == World.gopointF)
               {
                  comNewObjE.Delete();
               }
            }
            --ii;
         }
         world.GoPointObsCheck(param1,0,param2);
         param1 = world.gopointx;
         param2 = world.gopointz;
         tempr = world.GetRegionFromPoint(param1,param2);
         comNewObjE = world.AddObjT(World.gopointF,param1,param2 + 5,0,0,1,World.gopointBlend,World.gopointZ);
         comNewObjE.team = team;
         G.command_label_x = param1;
         G.command_label_z = param2;
         if(G.keyC_whole == 1)
         {
            World.last_command_ai_half = ObjH.cmd_Stay;
            World.last_command_x_half = param1;
            World.last_command_y_half = param2;
            World.last_command_r_half = tempr;
         }
         World.last_command_ai = ObjH.cmd_Stay;
         World.last_command_x = param1;
         World.last_command_y = param2;
         World.last_command_r = tempr;
         ii = wobjZ.length - 1;
         while(ii >= 0)
         {
            ooh = wobjZ[ii] as ObjH;
            if(ooh != null && ooh != this && ooh.type == Spt.HUMAN && (ooh.hp > 0 || Global.battleMode) && (Global.battleMode && ooh.bt_team == bt_team && (ooh.bt_troop == null || ooh.bt_troop.selected) || !Global.battleMode && ooh.team == team) && ooh.con < 0 && (ooh.ai != C._kneel || ooh.ati != C._basic) && (ooh.commanderObj == this || ooh.listenAllHuman))
            {
               if(ooh.half_i >= G.keyC_whole)
               {
                  ooh.gox = param1;
                  ooh.goz = param2;
                  ooh.gor = tempr;
                  ooh.goAI = ObjH.cmd_GoThere;
                  if(ooh.listenAllHuman)
                  {
                     ooh.commanderObj = this;
                  }
               }
               else
               {
                  ooh.gox = World.last_command_x_half;
                  ooh.goz = World.last_command_y_half;
                  ooh.gor = World.last_command_r_half;
                  ooh.goAI = World.last_command_ai_half;
               }
            }
            --ii;
         }
         comNewObjE = null;
      }
      
      public function CommandMove() : void
      {
         // method body index: 1581 method index: 1943
         if(G.keyC_whole == 1)
         {
            World.last_command_ai_half = ObjH.cmd_FreeMove;
         }
         World.last_command_ai = ObjH.cmd_FreeMove;
         ii = wobjZ.length - 1;
         while(ii >= 0)
         {
            ooh = wobjZ[ii] as ObjH;
            if(ooh != null && ooh != this && ooh.type == Spt.HUMAN && (ooh.hp > 0 || Global.battleMode) && (Global.battleMode && ooh.bt_team == bt_team && (ooh.bt_troop == null || ooh.bt_troop.selected) || !Global.battleMode && ooh.team == team) && ooh.con < 0 && (ooh.ai != C._kneel || ooh.ati != C._basic) && (ooh.commanderObj == this || ooh.listenAllHuman) && ooh.half_i >= G.keyC_whole)
            {
               ooh.goAI = ObjH.cmd_FreeMove;
               if(ooh.listenAllHuman)
               {
                  ooh.commanderObj = this;
               }
            }
            --ii;
         }
      }
      
      private function AiApproachRegion(param1:int) : Boolean
      {
         // method body index: 1582 method index: 1944
         kp1 = keypoint[(region[bt_region] as Bg_region).to1[param1] as int] as Bg_keypoint;
         if(kp1.x - x < 500 && x - kp1.x < 500 && kp1.z - z < 500 && z - kp1.z < 500)
         {
            kp1 = keypoint[(region[bt_region] as Bg_region).to2[param1] as int] as Bg_keypoint;
         }
         this.tgdx = kp1.x - x;
         this.tgdz = kp1.z - z;
         this.tgdxA = Math.abs(this.tgdx);
         this.tgdzA = Math.abs(this.tgdz);
         if(Global.r[Global.rp++ % 5000] as Number < 0.33)
         {
            if(this.tgdx > 200 || this.tgdx > 20 && facing == 1)
            {
               this.pR = true;
               this.pL = false;
               if(ai != C._run)
               {
                  if(st > 300)
                  {
                     if(this.tgdx > 900 || Global.r[Global.rp++ % 5000] as Number < 0.03)
                     {
                        this.AiInsertKey("rr");
                     }
                  }
                  else if(ite != null)
                  {
                     this.AiInsertKey("a");
                  }
               }
            }
            else if(this.tgdx < -200 || this.tgdx < -20 && facing == 0)
            {
               this.pR = false;
               this.pL = true;
               if(ai != C._run)
               {
                  if(st > 300)
                  {
                     if(this.tgdx < -900 || Global.r[Global.rp++ % 5000] as Number < 0.03)
                     {
                        this.AiInsertKey("ll");
                     }
                  }
                  else if(ite != null)
                  {
                     this.AiInsertKey("a");
                  }
               }
            }
            else
            {
               this.pL = false;
               this.pR = false;
            }
            if(ati == C._basic && ai == C._run)
            {
               if(this.tgdzA > 180 && this.tgdxA < 230)
               {
                  if(facing == 0)
                  {
                     this.pR = false;
                     this.pL = true;
                  }
                  else
                  {
                     this.pR = true;
                     this.pL = false;
                  }
               }
            }
            if(stucking <= 0)
            {
               if(this.tgdxA / this.tgdzA < 2.5)
               {
                  if(this.tgdz < 0)
                  {
                     this.pU = true;
                     this.pD = false;
                  }
                  else
                  {
                     this.pU = false;
                     this.pD = true;
                  }
               }
            }
            else
            {
               this.pU = false;
               this.pD = false;
            }
         }
         return false;
      }
   }
}

