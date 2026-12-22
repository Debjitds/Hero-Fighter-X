package Data
{
   public class Pt
   {
      
      public var l:int = 1;
      
      public var j:int = 0;
      
      public var sx:int = 0;
      
      public var sy:int = 0;
      
      public var x:int = 0;
      
      public var y:int = 0;
      
      public var z:int = 0;
      
      public var o:Number = 0;
      
      public var ai:int = 0;
      
      public var facing:int = 0;
      
      public var vx:Number = 0;
      
      public var vy:Number = 0;
      
      public var vz:Number = 0;
      
      public var int1:int = 0;
      
      public var int2:int = 0;
      
      public var int3:int = 0;
      
      public var ref:int = -1;
      
      public var refName:String = null;
      
      public function Pt()
      {
         // method body index: 601 method index: 606
         super();
      }
      
      public static function CopyRefAttributes(param1:Pt, param2:Pt) : void
      {
         // method body index: 600 method index: 605
         param1.facing = param2.facing;
         param1.vx = param2.vx;
         param1.vy = param2.vy;
         param1.vz = param2.vz;
         param1.int1 = param2.int1;
         param1.int2 = param2.int2;
         param1.int3 = param2.int3;
      }
   }
}

