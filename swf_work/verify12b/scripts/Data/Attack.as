package Data
{
   public class Attack
   {
      
      // method body index: 639 method index: 644
      public static const effectNormal:int = // method body index: 639 method index: 644
      0;
      
      public static const effectAttackToCatch:int = // method body index: 639 method index: 644
      1;
      
      public static const effectCatch:int = // method body index: 639 method index: 644
      2;
      
      public static const effectRide:int = // method body index: 639 method index: 644
      3;
      
      public static const effectCanBePicked:int = // method body index: 639 method index: 644
      4;
      
      public static const effectPick:int = // method body index: 639 method index: 644
      5;
      
      public static const effectCanBeStanded:int = // method body index: 639 method index: 644
      6;
      
      public static const effectAttackItemOnly:int = // method body index: 639 method index: 644
      7;
      
      public static const effectAttackNonBlastOnly:int = // method body index: 639 method index: 644
      8;
      
      public static const effectSinanCircle:int = // method body index: 639 method index: 644
      9;
      
      public static const effectHeal:int = // method body index: 639 method index: 644
      100;
      
      public static const effectBeHired:int = // method body index: 639 method index: 644
      200;
      
      public static const typeSword:int = // method body index: 639 method index: 644
      0;
      
      public static const typeFist:int = // method body index: 639 method index: 644
      1;
      
      public var name:String = "no name";
      
      public var i:int = -1;
      
      public var l:int = 1;
      
      public var j:int = 0;
      
      public var x1:int = 0;
      
      public var x2:int = 150;
      
      public var y1:int = 0;
      
      public var y2:int = 150;
      
      public var z1:int = 60;
      
      public var z2:int;
      
      public var hp:int = 30;
      
      public var fall:int = 60;
      
      public var dizzy:int = 30;
      
      public var brk:int = 0;
      
      public var effect:int = 0;
      
      public var type:int = 0;
      
      public var stun:int = 4;
      
      public var selfStun:int = 2;
      
      public var vx:Number = 10;
      
      public var vy:Number = 0;
      
      public var vz:Number = 0;
      
      public var dx:Number = 0;
      
      public var dxMirror:Boolean = false;
      
      public var aaa:Boolean = true;
      
      public var ref:int = -1;
      
      public var refName:String = null;
      
      public function Attack()
      {
         // method body index: 641 method index: 646
         super();
      }
      
      public static function CopyRefAttributes(param1:Attack, param2:Attack) : void
      {
         // method body index: 640 method index: 645
         param1.hp = param2.hp;
         param1.fall = param2.fall;
         param1.brk = param2.brk;
         param1.dizzy = param2.dizzy;
         param1.effect = param2.effect;
         param1.stun = param2.stun;
         param1.selfStun = param2.selfStun;
         param1.vx = param2.vx;
         param1.vy = param2.vy;
         param1.vz = param2.vz;
         param1.dx = param2.dx;
         param1.aaa = param2.aaa;
      }
      
      public function AttackWN(param1:AttackWithName) : void
      {
         // method body index: 642 method index: 647
         this.name = param1.name;
         this.i = param1.i;
         this.l = param1.l;
         this.x1 = param1.x1;
         this.x2 = param1.x2;
         this.y1 = param1.y1;
         this.y2 = param1.y2;
         this.z1 = param1.z1;
         this.z2 = param1.z2;
         this.hp = param1.hp;
         this.fall = param1.fall;
         this.dizzy = param1.dizzy;
         this.brk = param1.brk;
         this.effect = param1.effect;
         this.type = param1.type;
         this.stun = param1.stun;
         this.selfStun = param1.selfStun;
         this.vx = param1.vx;
         this.vy = param1.vy;
         this.vz = param1.vz;
         this.dx = param1.dx;
         this.dxMirror = param1.dxMirror;
         this.aaa = param1.aaa;
         this.ref = param1.ref;
         this.refName = param1.refName;
      }
   }
}

