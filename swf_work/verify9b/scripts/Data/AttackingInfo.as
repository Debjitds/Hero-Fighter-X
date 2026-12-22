package Data
{
   import Game.Obj;
   
   public class AttackingInfo
   {
      
      public var a1:int = -1;
      
      public var o:Obj;
      
      public var x1:int;
      
      public var x2:int;
      
      public var hx:int;
      
      public var hy:int;
      
      public var hz:int;
      
      public var a2:int = -1;
      
      public function AttackingInfo(param1:int, param2:Obj, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int = -1)
      {
         // method body index: 634 method index: 639
         super();
         this.a1 = param1;
         this.o = param2;
         this.x1 = param3;
         this.x2 = param4;
         this.hx = param5;
         this.hz = param6;
         this.hy = param7;
         this.a2 = param8;
      }
   }
}

