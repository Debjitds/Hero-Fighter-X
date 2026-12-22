package Game
{
   import Data.*;
   import NetworkData.ManList;
   import Storys.DramaA;
   import Storys.StoryObj;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.text.*;
   
   public class Obj
   {
      
      public static var keypoint:Array;
      
      public static var region:Array;
      
      public static var team_ai:Array;
      
      public static var i:int;
      
      public static var keyT:KeyTgr;
      
      private static var ri:int;
      
      private static var re:Bg_region;
      
      // method body index: 155 method index: 155
      public static var matrix:Matrix = // method body index: 155 method index: 155
      new Matrix();
      
      public static var tf:TextField = // method body index: 155 method index: 155
      new TextField();
      
      public static var tfm:TextFormat = // method body index: 155 method index: 155
      new TextFormat();
      
      private static var effStr:Number = // method body index: 155 method index: 155
      1;
      
      public var ren:Boolean = false;
      
      public var stucking:int = 0;
      
      public var hasPollHp:Boolean = false;
      
      public var wontSkip:Boolean = false;
      
      public var inObjZ:Boolean = false;
      
      public var inObj:Boolean = false;
      
      public var app:String = "0";
      
      public var die:Boolean = false;
      
      public var dieCounter:int = 0;
      
      public var id:String;
      
      public var deleted:Boolean = false;
      
      public var displayName:String;
      
      public var spt:Spt;
      
      public var appearance:String;
      
      public var mouseOver:Boolean = false;
      
      public var world:World = null;
      
      public var stunAgi:int;
      
      protected var stunAti:int;
      
      protected var stunAi:int = -1;
      
      public var x:Number = 400;
      
      public var y:Number = 0;
      
      public var z:Number = 300;
      
      public var vx:Number = 0;
      
      public var vy:Number = 0;
      
      public var vz:Number = 0;
      
      public var vo:Number = 0;
      
      public var o:int = 0;
      
      public var ax:Number = 0;
      
      public var az:Number = 0;
      
      public var ix:int = 0;
      
      public var iy:int = 0;
      
      public var iz:int = 0;
      
      public var psz:int = 0;
      
      public var b:int = 10000;
      
      public var bx2:int = 10000;
      
      public var by1:int = 10000;
      
      public var by2:int = 10000;
      
      public var bz1:int = 10000;
      
      public var bz2:int = 10000;
      
      public var landVx:Number = 0;
      
      public var con:int = -1;
      
      public var cid:int = -1;
      
      public var mid:int = -1;
      
      public var ml:ManList = null;
      
      public var storyO:StoryObj = null;
      
      public var dramaA:DramaA = null;
      
      public var outerBound:Boolean = false;
      
      public var ag:ActionGroup = null;
      
      public var agi:int = -1;
      
      public var ati:int = -1;
      
      public var ai:int = -1;
      
      public var fi:int = -1;
      
      public var f:Frame = null;
      
      public var a:Action = null;
      
      public var dur:int = 0;
      
      public var facing:int = 0;
      
      public var facing0:int = 0;
      
      public var lastGuard:int = 0;
      
      public var lastRide:int = 0;
      
      public var standable:Boolean = false;
      
      public var reboundable:Boolean = false;
      
      public var repelable:Boolean = false;
      
      public var landBreak:Boolean = true;
      
      public var blastBreak:Boolean = true;
      
      public var hitable:Boolean = true;
      
      public var obstacle:Boolean = false;
      
      public var aList:Array = // method body index: 156 method index: 156
      new Array();
      
      public var iList:Array = // method body index: 156 method index: 156
      new Array();
      
      public var aedList:Array = // method body index: 156 method index: 156
      new Array();
      
      public var aedListT:Array = // method body index: 156 method index: 156
      new Array();
      
      public var aEnd:Boolean = false;
      
      public var stun:int = 0;
      
      public var selfStun:int = 0;
      
      public var effect:int = 0;
      
      public var effectC:int = 0;
      
      public var fall:int = 0;
      
      public var brkin:int = 0;
      
      public var brkin0:int = 0;
      
      public var brk:int = 0;
      
      public var dizzy:int = 0;
      
      public var g0:Number = 0;
      
      public var g1:Number = 0;
      
      public var team:int = -1;
      
      public var bt_region:int = 0;
      
      public var bt_team:int = -1;
      
      public var aTeam:int = -1;
      
      public var aOwner:Obj;
      
      public var ab:Box = // method body index: 156 method index: 156
      new Box();
      
      public var useAb:Boolean = false;
      
      public var cat:ObjH = null;
      
      public var cau:ObjH = null;
      
      public var rid:ObjH = null;
      
      public var rod:ObjH = null;
      
      public var ite_t:ObjI = null;
      
      public var ite_td:int = 999;
      
      public var ite:ObjI = null;
      
      public var hdr:ObjH = null;
      
      public var brkOwn:Obj = null;
      
      public var type:int;
      
      public var weight:Number = 1;
      
      public var standOn:Obj = null;
      
      public var standOn0:Obj = null;
      
      public var standedBy:Array = null;
      
      public var ite_type:int;
      
      public var ite_dura:Number = 0;
      
      public var ite_atk1:int = -1;
      
      public var ite_atk2:int = -1;
      
      public var ite_gr:Number = 0;
      
      public var ite_vo:Number = 0;
      
      public var ite_lo:Number = 0;
      
      protected var wScale:Number;
      
      protected const shadowWidth:int = 62;
      
      protected const halfShadowWidth:int = 30;
      
      protected const halfShadowHeight:int = 11;
      
      protected var shadowR:Number;
      
      public var sfxHurt:int = -1;
      
      public var sfxBreak:int = -1;
      
      public var sfxGuard:int = -1;
      
      public var landY:int = 0;
      
      public var invC:int = 0;
      
      public var invC2:int = 0;
      
      public var hp:Number = 0;
      
      public var mp:Number = 0;
      
      public var st:Number = 0;
      
      public var mHp:Number = 0;
      
      public var mHpRed:Number = 0;
      
      public var mMp:Number = 0;
      
      public var mMp2:Number = 99999;
      
      public var mSt:int = 0;
      
      public var mpu:int = 0;
      
      public var mp_add:Number = 0;
      
      public var hp_add:int = 0;
      
      public var RQ:int = 500;
      
      public var HQ:Number = 0.4;
      
      public var HGQ:Number = 0.4;
      
      public var STQ:Number = 0.5;
      
      public var meleeDx:int = 230;
      
      public var meleeDz:int = 80;
      
      public var brk0:int = 0;
      
      public var keyS_r:String = "----------";
      
      public var keyS_l:String = "----------";
      
      public var keyS_changed:Boolean = false;
      
      public var keyP_changed:Boolean = false;
      
      public var aiKL:int = 0;
      
      public const diaDivCre:Number = 0.85;
      
      public const zDiaDivCre:Number = 0.12;
      
      public var mapC:int = -1;
      
      public var classlevel:int = 0;
      
      public var lv:Number = 1;
      
      public var lvchk:int = 1;
      
      public var str:Number = 1;
      
      public var x_str:Number = 1;
      
      public var x_def:Number = 1;
      
      public var isSoldier:Boolean = false;
      
      public var walkGrab:Boolean = false;
      
      public var commanderObj:Obj = null;
      
      public var cloneParent:Obj = null;
      
      public var flagObj:Obj = null;
      
      public var bt_troop:Bt_troop = null;
      
      public var quiet:Boolean = false;
      
      public var disableDust:Boolean = false;
      
      public var recy:Boolean = false;
      
      public var obsx:Number = 0;
      
      public var dramaId:String = null;
      
      public var ice:int = 0;
      
      public var float:int = 0;
      
      public var fire:int = 0;
      
      public var thunder:int = 0;
      
      public var hsd:int = 0;
      
      public var invading:int = -1;
      
      public var invadingClock:int = 0;
      
      public var uks:Array = // method body index: 156 method index: 156
      [];
      
      public var foot:int;
      
      private var tempA:Array;
      
      private var lastF:Frame;
      
      public function Obj(param1:String, param2:World, param3:Spt, param4:String = "com", param5:int = -1, param6:int = -1, param7:int = -1)
      {
         // method body index: 156 method index: 156
         super();
         this.id = param1;
         this.world = param2;
         this.displayName = param4;
         this.aTeam = this.team = param5;
         this.con = param6;
         this.ml = null;
         if(param7 == -1)
         {
            this.cid = Global.cid;
         }
         else
         {
            this.cid = param7;
         }
         this.SetSpt(param3);
         this.aOwner = this;
      }
      
      public function SetSpt(param1:Spt) : void
      {
         // method body index: 157 method index: 157
         this.spt = param1;
         if(this.spt != null)
         {
            if(this.con >= 0)
            {
               this.type = Spt.HUMAN;
            }
            else
            {
               this.type = this.spt.type;
            }
            this.weight = this.spt.weight;
            this.hp = this.mHp = this.spt.mHp;
            this.mHpRed = this.mHp;
            this.mp = this.mMp = this.spt.mMp;
            this.st = this.mSt = this.spt.mSt;
            this.RQ = this.spt.RQ;
            this.HQ = this.spt.HQ;
            this.HGQ = this.spt.HGQ;
            this.STQ = this.spt.STQ;
            this.hasPollHp = this.spt.hasPollHp;
            this.brk = this.brk0 = this.spt.brk0;
            this.meleeDx = this.spt.meleeDx;
            this.meleeDz = this.spt.meleeDz;
            if(this.meleeDz < 100)
            {
               this.meleeDz = 100;
            }
            this.isSoldier = this.spt.isSoldier;
            if(Global.vsMode)
            {
               if(this.isSoldier)
               {
                  this.quiet = true;
                  this.disableDust = true;
                  this.classlevel = -1000;
               }
            }
            else if(Global.battleMode)
            {
               if(this.isSoldier)
               {
                  this.quiet = true;
                  this.disableDust = true;
                  this.classlevel = -1000;
               }
            }
            this.walkGrab = this.spt.walkGrab;
            if(this.spt.teamApp && this.team != -1)
            {
               this.SetApp(String.fromCharCode(97 + this.team));
            }
            else
            {
               this.SetApp("0");
            }
            this.uks = [];
            i = 0;
            while(i < this.spt.keyTgr.length)
            {
               keyT = this.spt.keyTgr[i] as KeyTgr;
               if(this.uks[keyT.keys] == null && (keyT.keys == "llA" || keyT.keys == "rrA" || keyT.keys == "llJA" || keyT.keys == "rrJA" || keyT.keys == "guA" || keyT.keys == "gdA" || keyT.keys == "glA" || keyT.keys == "grA" || keyT.keys == "guA" || keyT.keys == "gdA" || keyT.keys == "glA" || keyT.keys == "grA"))
               {
                  this.uks[keyT.keys] = true;
               }
               ++i;
            }
            keyT = null;
         }
         if(this.spt != null && G.draw_ren && (this.spt.type == Spt.HUMAN || this.spt.type == Spt.HORSE) && Global.draw_cache[this.spt.id] != null && Global.playing_mode != C.mode_duel)
         {
            this.ren = true;
         }
         else
         {
            this.ren = false;
         }
      }
      
      public function SetLevel(param1:Number, param2:int = 100) : void
      {
         // method body index: 158 method index: 158
         this.lv = param1;
         this.lvchk = param1 * -314;
      }
      
      public function SetApp(param1:String) : void
      {
         // method body index: 159 method index: 159
         this.app = param1;
      }
      
      public function DrawCombinedOnStage() : void
      {
         // method body index: 160 method index: 160
      }
      
      public function DrawH(param1:BitmapData) : void
      {
         // method body index: 161 method index: 161
      }
      
      public function Draw(param1:BitmapData) : void
      {
         // method body index: 162 method index: 162
      }
      
      public function Delete() : void
      {
         // method body index: 163 method index: 163
         this.deleted = true;
      }
      
      public function ReleaseAll() : void
      {
         // method body index: 164 method index: 164
         this.spt = null;
         this.world = null;
         this.ml = null;
         this.storyO = null;
         this.dramaA = null;
         this.ag = null;
         this.f = null;
         this.a = null;
         this.aList = null;
         this.iList = null;
         this.aedList = null;
         this.aedListT = null;
         this.aOwner = null;
         this.ab = null;
         this.cat = null;
         this.cau = null;
         this.rid = null;
         this.rod = null;
         this.ite_t = null;
         this.ite = null;
         this.hdr = null;
         this.brkOwn = null;
         this.standOn = null;
         this.standedBy = null;
         this.commanderObj = null;
         this.cloneParent = null;
         this.flagObj = null;
         if(this.bt_troop != null)
         {
            this.bt_troop.ReleaseAll();
         }
         this.bt_troop = null;
      }
      
      public function Run() : void
      {
         // method body index: 165 method index: 165
         if(region[this.bt_region].x < this.ix || region[this.bt_region].x2 > this.ix || region[this.bt_region].z < this.iz || region[this.bt_region].z2 < this.iz)
         {
            ri = 0;
            while(ri < region.length)
            {
               re = region[ri] as Bg_region;
               if(this.ix >= re.x && this.ix <= re.x2 && this.iz >= re.z && this.iz <= re.z2)
               {
                  this.bt_region = ri;
                  break;
               }
               ++ri;
            }
         }
         this.foot = 0;
         if(!this.f.onGround)
         {
            this.foot = this.f.footY;
         }
         if(this.facing == 0)
         {
            this.b = this.f.bx1 + this.ix;
            this.bx2 = this.f.bx2 + this.ix;
         }
         else
         {
            this.b = -this.f.bx2 + this.ix;
            this.bx2 = -this.f.bx1 + this.ix;
         }
         if(this.f.onGround)
         {
            this.by1 = this.f.by1 - this.foot + this.iy;
            this.by2 = this.f.by2 - this.foot + this.iy;
         }
         else
         {
            this.by1 = this.f.by1 + this.iy;
            this.by2 = this.f.by2 + this.iy;
         }
         this.bz1 = this.f.bz1 + this.iz;
         this.bz2 = this.f.bz2 + this.iz;
         this.ix = this.x;
         this.iy = this.y;
         this.iz = this.z;
         this.facing0 = this.facing;
         this.brkin0 = this.brkin;
      }
      
      public function SetA(param1:int, param2:int, param3:int) : void
      {
         // method body index: 166 method index: 166
         this.lastF = this.f;
         this.ag = this.spt.actionGroup[param1] as ActionGroup;
         if(this.ag == null)
         {
            trace("ag (" + param1 + ") undefined in spt " + this.spt.name + ".");
            this.agi = this.ati = this.ai = 0;
            param1 = param2 = param3 = 0;
            this.ag = this.spt.actionGroup[this.agi] as ActionGroup;
            this.tempA = this.ag.action[this.ati] as Array;
            this.a = this.tempA[param3] as Action;
            this.f = this.a.frame;
            this.fi = this.a.frameIndex;
            this.dur = 0;
            this.stunAi = -1;
         }
         else if(this.ag != null)
         {
            this.agi = param1;
            this.tempA = this.ag.action[param2] as Array;
            if(this.tempA == null)
            {
               trace("ag[" + param1 + "]\'s aArray[" + param2 + "] is null in spt " + this.spt.name + ".");
               this.agi = this.ati = this.ai = 0;
               param1 = param2 = param3 = 0;
               this.ag = this.spt.actionGroup[this.agi] as ActionGroup;
               this.tempA = this.ag.action[this.ati] as Array;
               this.a = this.tempA[param3] as Action;
               this.f = this.a.frame;
               this.fi = this.a.frameIndex;
               this.dur = 0;
               this.stunAi = -1;
            }
            else
            {
               if(this.aOwner != this && this.aTeam != this.team)
               {
                  if(this.spt.type == Spt.HUMAN)
                  {
                     if(this.ati != C._hurt || this.ati == C._hurt && (param2 != C._hurt || param3 == C._lie))
                     {
                        if(param3 == C._lie)
                        {
                           if(this.hp > 0 && this.ab != null && this.ab.ref == Global.atk_catcheeThrown)
                           {
                              effStr = this.aOwner.str;
                              if(effStr > this.str * 2)
                              {
                                 effStr = this.str * 2 + (effStr - this.str * 2) / 8;
                                 if(effStr > this.str * 3)
                                 {
                                    effStr = this.str * 3 + (effStr - this.str * 3) / 100;
                                 }
                              }
                              else if(effStr < this.str / 2)
                              {
                                 effStr = this.str / 2 - (this.str / 2 - effStr) / 10;
                              }
                              if(Global.battleMode && this.aOwner.bt_team >= 0 && this.bt_team >= 0)
                              {
                                 effStr = effStr * World.bt_atk_def[this.aOwner.bt_team] / World.bt_atk_def[this.bt_team];
                              }
                              this.hp -= 30 * effStr;
                              if(this.aOwner.ml != null)
                              {
                                 this.aOwner.ml.hpattack += 30;
                              }
                              if(this.hp <= 0)
                              {
                                 this.hp = 0;
                                 this.world.Killed(this.aOwner,this);
                              }
                           }
                        }
                        if(this.fire == 0)
                        {
                           this.aTeam = this.team;
                           this.useAb = false;
                           this.aOwner = this;
                        }
                     }
                  }
               }
               this.ati = param2;
               this.a = this.tempA[param3] as Action;
               if(this.a == null)
               {
                  trace("ag[" + param1 + "]\'s aArray[" + param2 + "]\'s a[" + param3 + "] is null in spt " + this.spt.name + ".");
                  this.agi = this.ati = this.ai = 0;
                  param1 = param2 = param3 = 0;
                  this.ag = this.spt.actionGroup[this.agi] as ActionGroup;
                  this.tempA = this.ag.action[this.ati] as Array;
                  this.a = this.tempA[param3] as Action;
                  this.f = this.a.frame;
                  this.fi = this.a.frameIndex;
                  this.dur = 0;
                  this.stunAi = -1;
               }
               else
               {
                  this.ai = param3;
                  this.f = this.a.frame;
                  this.fi = this.a.frameIndex;
                  this.dur = 0;
                  this.stunAi = -1;
                  if(this.f == null)
                  {
                     trace("ag[" + param1 + "]\'s aArray[" + param2 + "]\'s a[" + param3 + "]\'s f is null in spt " + this.spt.name + ".");
                     this.agi = this.ati = this.ai = 0;
                     param1 = param2 = param3 = 0;
                     this.ag = this.spt.actionGroup[this.agi] as ActionGroup;
                     this.tempA = this.ag.action[this.ati] as Array;
                     this.a = this.tempA[param3] as Action;
                     this.f = this.a.frame;
                     this.fi = this.a.frameIndex;
                     this.dur = 0;
                     this.stunAi = -1;
                  }
                  if(this.fi == -1)
                  {
                     trace("ag[" + param1 + "]\'s aArray[" + param2 + "]\'s a[" + param3 + "]\'s fi is -1 in spt " + this.spt.name + ".");
                     this.agi = this.ati = this.ai = 0;
                     param1 = param2 = param3 = 0;
                     this.ag = this.spt.actionGroup[this.agi] as ActionGroup;
                     this.tempA = this.ag.action[this.ati] as Array;
                     this.a = this.tempA[param3] as Action;
                     this.f = this.a.frame;
                     this.fi = this.a.frameIndex;
                     this.dur = 0;
                     this.stunAi = -1;
                  }
                  if(this.f.sfx > -1)
                  {
                     this.world.PlaySfx(this.f.sfx,this.ix,this.iy,this.iz,!this.quiet);
                  }
               }
            }
         }
         if(this.lastF != null)
         {
            if(this.lastF.onGround && !this.f.onGround)
            {
               this.y -= this.f.footY;
               if(this.y > this.landY - this.f.footY)
               {
                  this.y = this.landY - this.f.footY;
               }
            }
            else if(!this.lastF.onGround && this.f.onGround)
            {
               this.y += this.lastF.footY;
               if(this.y > this.landY)
               {
                  this.y = this.landY;
               }
            }
         }
         if(!this.f.onGround && this.y + this.f.footY > this.landY)
         {
            this.y = this.landY - this.f.footY;
         }
         this.CheckClearAedList();
      }
      
      public function ToActionHit(param1:int) : void
      {
         // method body index: 167 method index: 167
      }
      
      public function ToActionFall(param1:int) : void
      {
         // method body index: 168 method index: 168
      }
      
      public function ToActionGuard(param1:int) : void
      {
         // method body index: 169 method index: 169
      }
      
      public function ToActionIce() : void
      {
         // method body index: 170 method index: 170
      }
      
      public function ToActionFire(param1:int) : void
      {
         // method body index: 171 method index: 171
      }
      
      public function ToActionThunder(param1:int) : void
      {
         // method body index: 172 method index: 172
      }
      
      public function CheckClearAedList() : void
      {
         // method body index: 173 method index: 173
         if(this.f.newAttack || this.f.attack.length == 0 && !this.useAb)
         {
            if(this.aedList.length > 0)
            {
               this.aedList = [];
               this.aedListT = [];
            }
            this.aEnd = false;
         }
      }
      
      public function PosRider() : void
      {
         // method body index: 174 method index: 174
      }
      
      public function PosCatchee() : void
      {
         // method body index: 175 method index: 175
      }
      
      public function PosItem() : void
      {
         // method body index: 176 method index: 176
      }
   }
}

