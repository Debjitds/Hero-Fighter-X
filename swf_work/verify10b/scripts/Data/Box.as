package Data
{
   public class Box
   {
      
      public var l:int = 1;
      
      public var j:int = 0;
      
      public var x1:int = 0;
      
      public var x2:int = 150;
      
      public var y1:int = 0;
      
      public var y2:int = 150;
      
      public var z1:int = 60;
      
      public var z2:int;
      
      public var ref:int = -1;
      
      public var refName:String = null;
      
      public function Box()
      {
         // method body index: 606 method index: 611
         super();
      }
      
      public static function CopyAttackAttributes(param1:Box, param2:Attack) : void
      {
         // method body index: 604 method index: 609
         param1.l = param2.l;
         param1.j = param2.j;
         param1.x1 = param2.x1;
         param1.x2 = param2.x2;
         param1.y1 = param2.y1;
         param1.y2 = param2.y2;
         param1.z1 = param2.z1;
         param1.z2 = param2.z2;
         param1.ref = param2.ref;
         if(param1.ref > -1)
         {
            param1.refName = (Global.attack[param1.ref] as Attack).name;
         }
         else
         {
            param1.refName = null;
         }
      }
      
      public static function CopyBoxAttributes(param1:Box, param2:Box) : void
      {
         // method body index: 605 method index: 610
         param1.l = param2.l;
         param1.j = param2.j;
         param1.x1 = param2.x1;
         param1.x2 = param2.x2;
         param1.y1 = param2.y1;
         param1.y2 = param2.y2;
         param1.z1 = param2.z1;
         param1.z2 = param2.z2;
         param1.ref = param2.ref;
         param1.refName = param2.refName;
      }
   }
}

