package Data
{
   import Game.*;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class Frame
   {
      
      public var index:int = -1;
      
      public var name:String = "";
      
      public var faceFlip:Boolean = false;
      
      public var vx:Number = 0;
      
      public var vy:Number = 0;
      
      public var dx:Number = 0;
      
      public var newAttack:Boolean = false;
      
      public var attackMany:int = 5;
      
      public var atkXMirror:Boolean = false;
      
      public var attack:Array = // method body index: 549 method index: 554
      new Array();
      
      public var body:Array = // method body index: 549 method index: 554
      new Array();
      
      public var editAttack:Array = // method body index: 549 method index: 554
      new Array();
      
      public var editBody:Array = // method body index: 549 method index: 554
      new Array();
      
      public var editAttackB:Array = // method body index: 549 method index: 554
      new Array();
      
      public var attackB:Array = // method body index: 549 method index: 554
      new Array();
      
      public var bx1:int;
      
      public var bx2:int;
      
      public var by1:int;
      
      public var by2:int;
      
      public var bz1:int;
      
      public var bz2:int;
      
      public var uz:Array = null;
      
      public var lz:Array = null;
      
      public var lp1:LP;
      
      public var lp3:LP;
      
      public var lmat:Array = null;
      
      public var limbPose:Array = // method body index: 549 method index: 554
      new Array();
      
      public var upLimbs:Array = // method body index: 549 method index: 554
      new Array();
      
      public var lowLimbs:Array = // method body index: 549 method index: 554
      new Array();
      
      public var lowAtBottom:Boolean = false;
      
      public var ULseparate:Boolean = false;
      
      public var upPicIndex:int = -1;
      
      public var lowPicIndex:int = -1;
      
      public var topPicIndex:int = -1;
      
      public var botPicIndex:int = -1;
      
      public var upPicReuse:int = -1;
      
      public var lowPicReuse:int = -1;
      
      public var topPicReuse:int = -1;
      
      public var botPicReuse:int = -1;
      
      public var upPicReuseRotate:int = 0;
      
      public var footY:int = 0;
      
      public var footA:Boolean = false;
      
      public var footDy:int = 0;
      
      public var rootDx:int = 0;
      
      public var duration:int;
      
      public var allowKeyTrigger:Boolean = false;
      
      public var rsi:int = -1;
      
      public var rsn:String = "";
      
      public var refIndex:int = 0;
      
      public var ref:Frame = null;
      
      public var refIndex_2:int = 0;
      
      public var ref_2:Frame = null;
      
      public var last:Boolean = false;
      
      public var onGround:Boolean = true;
      
      public var rendered:Array = // method body index: 549 method index: 554
      [];
      
      public var cx1:int = -1;
      
      public var cy1:int = -1;
      
      public var cx2:int = -1;
      
      public var cy2:int = -1;
      
      public var cx1_2:int = -1;
      
      public var cy1_2:int = -1;
      
      public var cx2_2:int = -1;
      
      public var cy2_2:int = -1;
      
      public var dbx1:int = 0;
      
      public var dby1:int = 0;
      
      public var dbx2:int = 0;
      
      public var dby2:int = 0;
      
      public var r:Number = 0.5;
      
      public var r1:Number = 2;
      
      public var UseDefBody:Boolean = true;
      
      public var sfx:int = -1;
      
      public var fSpec:int = 0;
      
      public var effect:int = 0;
      
      public var cat:Pt = null;
      
      public var rid:Pt = null;
      
      public var ite:Pt = null;
      
      public var cre:Array = null;
      
      public function Frame(param1:int = 0)
      {
         // method body index: 549 method index: 554
         var _loc2_:int = 0;
         super();
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            this.limbPose.push(new LimbPose());
            _loc2_++;
         }
      }
      
      public function get at() : String
      {
         // method body index: 550 method index: 555
         if(Global.nowSaving)
         {
            return null;
         }
         if(this.attack == null || this.attack.length == 0)
         {
            return "";
         }
         return (this.attack[0] as Box).refName;
      }
      
      public function set at(param1:String) : void
      {
         // method body index: 551 method index: 556
      }
      
      public function get sf() : String
      {
         // method body index: 552 method index: 557
         if(Global.nowSaving)
         {
            return null;
         }
         if(this.sfx == -1)
         {
            return "";
         }
         return this.sfx.toString();
      }
      
      public function set sf(param1:String) : void
      {
         // method body index: 553 method index: 558
      }
      
      public function get pt() : String
      {
         // method body index: 554 method index: 559
         if(Global.nowSaving)
         {
            return null;
         }
         var _loc1_:String = "";
         if(this.rsi > -1)
         {
            _loc1_ += "M";
         }
         else
         {
            _loc1_ += "-";
         }
         if(this.cat != null && (this.cat.vx == 0 && this.cat.int1 == 0))
         {
            _loc1_ += "c";
         }
         if(this.ite != null && (this.ite.vx == 0 && this.ite.int1 == 0))
         {
            _loc1_ += "i";
         }
         if(this.rid != null)
         {
            _loc1_ += "r";
         }
         return _loc1_;
      }
      
      public function set pt(param1:String) : void
      {
         // method body index: 555 method index: 560
      }
      
      public function get PT() : String
      {
         // method body index: 556 method index: 561
         if(Global.nowSaving)
         {
            return null;
         }
         var _loc1_:String = "";
         if(this.cat != null && (this.cat.vx != 0 || this.cat.int1 != 0))
         {
            _loc1_ += "C";
         }
         if(this.ite != null && (this.ite.vx != 0 || this.ite.int1 != 0))
         {
            _loc1_ += "I";
         }
         return _loc1_;
      }
      
      public function set PT(param1:String) : void
      {
         // method body index: 557 method index: 562
      }
      
      public function ResetPoints(param1:Spt = null) : void
      {
         // method body index: 558 method index: 563
         var _loc2_:int = 0;
         if(param1 != null)
         {
            if(param1.type == Spt.HORSE && this.rid == null)
            {
               this.rid = new Pt();
               this.rid.l = 1;
               this.rid.j = 0;
               this.rid.facing = 0;
            }
         }
         if(this.cat != null)
         {
            this.ResetPoint(this.cat);
         }
         if(this.ite != null)
         {
            this.ResetPoint(this.ite);
         }
         if(this.rid != null)
         {
            this.ResetPoint(this.rid);
         }
         if(this.cre != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this.cre.length)
            {
               this.ResetPoint(this.cre[_loc2_] as Pt);
               _loc2_++;
            }
         }
      }
      
      private function ResetPoint(param1:Pt) : void
      {
         // method body index: 559 method index: 564
         if(param1.l == -1)
         {
            param1.l = 8;
            param1.j = 1;
         }
         this.GetLimbJointCoordinates(param1.l,param1.j);
         param1.l = Global.gL;
         param1.j = Global.gJ;
         param1.x = Global.gX + param1.sx;
         param1.y = Global.gY + param1.sy;
      }
      
      private function GetLimbJointCoordinates(param1:int, param2:int) : void
      {
         // method body index: 560 method index: 565
         var _loc3_:LimbPose = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:Matrix = null;
         var _loc9_:Point = null;
         Global.gL = param1;
         Global.gJ = param2;
         var _loc6_:Frame = this;
         if(!LimbPose.IsLowerBody(param1))
         {
            if(this.ref != null)
            {
               _loc6_ = this.ref;
            }
         }
         else if(this.ref_2 != null)
         {
            _loc6_ = this.ref_2;
         }
         if(param1 >= 0 && param1 < _loc6_.limbPose.length && param2 >= 0 && param2 < (_loc6_.limbPose[param1] as LimbPose).j.length)
         {
            _loc3_ = _loc6_.limbPose[param1] as LimbPose;
            _loc4_ = int(_loc3_.j[param2].x);
            _loc5_ = int(_loc3_.j[param2].y);
         }
         else
         {
            _loc4_ = C.rfW_2;
            _loc5_ = C.rfH_2;
            Global.gL = -1;
            Global.gJ = -1;
         }
         Global.gX = _loc4_ - C.rfW_2;
         Global.gY = _loc5_ - C.rfH_2;
         var _loc7_:LimbPose = null;
         if(!LimbPose.IsLowerBody(param1))
         {
            if(this.ref != null)
            {
               if(this.limbPose.length > 1)
               {
                  _loc7_ = this.limbPose[1] as LimbPose;
               }
            }
         }
         else if(this.ref_2 != null)
         {
            if(this.limbPose.length > 3)
            {
               _loc7_ = this.limbPose[3] as LimbPose;
            }
         }
         if(_loc7_ != null)
         {
            _loc8_ = new Matrix();
            _loc8_.scale(_loc7_.xScale,_loc7_.yScale);
            _loc8_.rotate(_loc7_.rotation * C.pi_180);
            _loc8_.translate(_loc7_.dpx,_loc7_.dpy);
            _loc9_ = _loc8_.transformPoint(new Point(Global.gX,Global.gY));
            Global.gX = _loc9_.x;
            Global.gY = _loc9_.y;
         }
         if(this.onGround)
         {
            Global.gY -= this.footY;
         }
      }
      
      public function ResetBoxes(param1:Spt) : void
      {
         // method body index: 561 method index: 566
         var _loc2_:int = 0;
         var _loc3_:Body = null;
         var _loc4_:Body = null;
         var _loc5_:Body = null;
         var _loc6_:Box = null;
         var _loc7_:Box = null;
         var _loc8_:Box = null;
         var _loc9_:LimbPose = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         this.body = new Array();
         this.attack = new Array();
         if(this.editBody != null)
         {
            if(this.fSpec != C._fSpec_castleZ)
            {
               _loc2_ = 0;
               while(_loc2_ < this.editBody.length)
               {
                  if(this.editBody[_loc2_] != null)
                  {
                     _loc4_ = this.editBody[_loc2_] as Body;
                     _loc5_ = AMF_util.Clone(_loc4_,Body) as Body;
                     this.GetLimbJointCoordinates(_loc4_.l,_loc4_.j);
                     _loc4_.l = Global.gL;
                     _loc4_.j = Global.gJ;
                     _loc5_.x1 = Global.gX - _loc4_.x2 / 2 + _loc4_.x1;
                     _loc5_.y1 = Global.gY - _loc4_.y2 / 2 + _loc4_.y1;
                     _loc5_.x2 = _loc5_.x1 + _loc4_.x2;
                     _loc5_.y2 = _loc5_.y1 + _loc4_.y2;
                     _loc5_.z1 = -_loc4_.z1 / 2;
                     _loc5_.z2 = _loc4_.z1 / 2;
                     _loc5_.cx = (_loc5_.x1 + _loc5_.x2) / 2;
                     _loc5_.cy = (_loc5_.y1 + _loc5_.y2) / 2;
                     _loc5_.w = _loc4_.x2;
                     _loc5_.h = _loc4_.y2;
                     _loc5_.t = _loc4_.z1;
                     this.body.push(_loc5_);
                  }
                  _loc2_++;
               }
            }
            else
            {
               _loc2_ = 0;
               while(_loc2_ < this.editBody.length)
               {
                  if(this.editBody[_loc2_] != null)
                  {
                     _loc4_ = this.editBody[_loc2_] as Body;
                     _loc5_ = AMF_util.Clone(_loc4_,Body) as Body;
                     this.GetLimbJointCoordinates(_loc4_.l,_loc4_.j);
                     _loc4_.l = Global.gL;
                     _loc4_.j = Global.gJ;
                     _loc5_.x1 = Global.gX - _loc4_.x2 / 2 + _loc4_.x1;
                     _loc5_.y1 = Global.gY - _loc4_.y2 / 2;
                     _loc5_.x2 = _loc5_.x1 + _loc4_.x2;
                     _loc5_.y2 = _loc5_.y1 + _loc4_.y2;
                     _loc5_.z1 = -_loc4_.z1 / 2 + _loc4_.y1;
                     _loc5_.z2 = _loc4_.z1 / 2 + _loc4_.y1;
                     _loc5_.cx = (_loc5_.x1 + _loc5_.x2) / 2;
                     _loc5_.cy = (_loc5_.y1 + _loc5_.y2) / 2;
                     _loc5_.w = _loc4_.x2;
                     _loc5_.h = _loc4_.y2;
                     _loc5_.t = _loc4_.z1;
                     this.body.push(_loc5_);
                  }
                  _loc2_++;
               }
            }
         }
         if(this.editAttack != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this.editAttack.length)
            {
               _loc7_ = this.editAttack[_loc2_] as Box;
               if(Global.attackHash[_loc7_.refName] == null)
               {
                  trace("Warning! attackHash of " + _loc7_.refName + " not found! (frame index = " + this.index + ")");
                  _loc7_.ref = -1;
               }
               else
               {
                  _loc7_.ref = Global.attackHash[_loc7_.refName];
               }
               _loc8_ = AMF_util.Clone(_loc7_,Box) as Box;
               this.GetLimbJointCoordinates(_loc7_.l,_loc7_.j);
               _loc7_.l = Global.gL;
               _loc7_.j = Global.gJ;
               _loc8_.x1 = Global.gX - _loc7_.x2 / 2 + _loc7_.x1;
               _loc8_.y1 = Global.gY - _loc7_.y2 / 2 + _loc7_.y1;
               _loc8_.x2 = _loc8_.x1 + _loc7_.x2;
               _loc8_.y2 = _loc8_.y1 + _loc7_.y2;
               _loc8_.z1 = -_loc7_.z1 / 2;
               _loc8_.z2 = _loc7_.z1 / 2;
               this.attack.push(_loc8_);
               _loc2_++;
            }
         }
         if(this.UseDefBody)
         {
            _loc3_ = new Body();
            if(param1.type == Spt.HORSE)
            {
               if(this.onGround)
               {
                  _loc3_.y1 = -param1.defBodyH + 10;
                  _loc3_.y2 = 0 + 10;
               }
               else
               {
                  _loc3_.y1 = -param1.defBodyH / 2;
                  _loc3_.y2 = param1.defBodyH / 2;
               }
            }
            else if(this.onGround)
            {
               _loc3_.y1 = -this.footY - param1.defBodyH / 2;
               _loc3_.y2 = -this.footY + param1.defBodyH / 2;
            }
            else
            {
               _loc3_.y1 = -param1.defBodyH / 2;
               _loc3_.y2 = param1.defBodyH / 2;
            }
            _loc3_.x1 = -param1.defBodyW / 2;
            _loc3_.x2 = param1.defBodyW / 2;
            _loc3_.z1 = -param1.defBodyT / 2;
            _loc3_.z2 = param1.defBodyT / 2;
            _loc3_.cx = 0;
            _loc3_.cy = (_loc3_.y1 + _loc3_.y2) / 2;
            _loc3_.w = param1.defBodyW;
            _loc3_.h = param1.defBodyH;
            _loc3_.t = param1.defBodyT;
            this.body.push(_loc3_);
         }
         var _loc12_:Boolean = false;
         if(param1.type == Spt.HORSE)
         {
            if(this.onGround)
            {
               this.by1 = -param1.defBodyH;
               this.by2 = 0;
            }
            else
            {
               this.by1 = -param1.defBodyH / 2;
               this.by2 = param1.defBodyH / 2;
            }
         }
         else if(this.onGround)
         {
            this.by1 = -this.footY - param1.defBodyH / 2;
            this.by2 = -this.footY + param1.defBodyH / 2;
         }
         else
         {
            this.by1 = -param1.defBodyH / 2;
            this.by2 = param1.defBodyH / 2;
         }
         this.bx1 = -param1.defBodyW / 2;
         this.bx2 = param1.defBodyW / 2;
         this.bz1 = -param1.defBodyT / 2;
         this.bz2 = param1.defBodyT / 2;
         if(this.body != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this.body.length)
            {
               _loc3_ = this.body[_loc2_] as Body;
               if(_loc3_.x1 < this.bx1)
               {
                  this.bx1 = _loc3_.x1;
               }
               if(_loc3_.y1 < this.by1)
               {
                  this.by1 = _loc3_.y1;
               }
               if(_loc3_.z1 < this.bz1)
               {
                  this.bz1 = _loc3_.z1;
               }
               if(_loc3_.x2 > this.bx2)
               {
                  this.bx2 = _loc3_.x2;
               }
               if(_loc3_.y2 > this.by2)
               {
                  this.by2 = _loc3_.y2;
               }
               if(_loc3_.z2 > this.bz2)
               {
                  this.bz2 = _loc3_.z2;
               }
               _loc2_++;
            }
         }
         if(this.attack != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this.attack.length)
            {
               _loc6_ = this.attack[_loc2_] as Box;
               if(_loc6_.x1 < this.bx1)
               {
                  this.bx1 = _loc6_.x1;
               }
               if(_loc6_.y1 < this.by1)
               {
                  this.by1 = _loc6_.y1;
               }
               if(_loc6_.z1 < this.bz1)
               {
                  this.bz1 = _loc6_.z1;
               }
               if(_loc6_.x2 > this.bx2)
               {
                  this.bx2 = _loc6_.x2;
               }
               if(_loc6_.y2 > this.by2)
               {
                  this.by2 = _loc6_.y2;
               }
               if(_loc6_.z2 > this.bz2)
               {
                  this.bz2 = _loc6_.z2;
               }
               _loc2_++;
            }
         }
      }
   }
}

