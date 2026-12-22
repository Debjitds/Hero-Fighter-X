package Storys
{
   public class DramaObj
   {
      
      private static var i:int;
      
      public var s:String;
      
      public var ite:String;
      
      public var att:String;
      
      public var rid:String;
      
      public var id:String;
      
      public var a:String = null;
      
      public var f:int;
      
      public var t:int = 0;
      
      public var x:int;
      
      public var y:int = 0;
      
      public var z:int;
      
      public var c:int = -2;
      
      public function DramaObj()
      {
         // method body index: 648 method index: 653
         super();
      }
      
      public function LoadDramaObj(param1:XML) : void
      {
         // method body index: 649 method index: 654
         this.s = param1.s.toString();
         this.id = param1.id.toString();
         if(param1.a.length() > 0)
         {
            this.a = param1.a.toString();
         }
         else
         {
            this.a = null;
         }
         if(param1.ite.length() > 0)
         {
            this.ite = param1.ite.toString();
         }
         else
         {
            this.ite = null;
         }
         if(param1.att.length() > 0)
         {
            this.att = param1.att.toString();
         }
         else
         {
            this.att = null;
         }
         if(param1.rid.length() > 0)
         {
            this.rid = param1.rid.toString();
         }
         else
         {
            this.rid = null;
         }
         this.f = new int(param1.f);
         if(param1.c.length() > 0)
         {
            this.c = new int(param1.c);
         }
         if(param1.t.length() > 0)
         {
            this.t = new int(param1.t);
         }
         this.x = new int(param1.x);
         if(param1.y.length() > 0)
         {
            this.y = new int(param1.y);
         }
         this.z = new int(param1.z);
      }
   }
}

