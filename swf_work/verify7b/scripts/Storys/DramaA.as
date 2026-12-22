package Storys
{
   public class DramaA
   {
      
      public var id:String;
      
      public var f:int = -1;
      
      public var x:int = -1;
      
      public var y:int = -1;
      
      public var z:int = 0;
      
      public var t:int = -2;
      
      public var c:int = -1;
      
      public var ac:String = null;
      
      public var wac:String = null;
      
      public function DramaA()
      {
         // method body index: 622 method index: 627
         super();
      }
      
      public function LoadDramaA(param1:XML) : void
      {
         // method body index: 623 method index: 628
         this.id = param1.id.toString();
         if(param1.f.length() > 0)
         {
            this.f = new int(param1.f);
         }
         else
         {
            this.f = -1;
         }
         if(param1.x.length() > 0)
         {
            this.x = new int(param1.x);
         }
         else
         {
            this.x = -1;
         }
         if(param1.y.length() > 0)
         {
            this.y = new int(param1.y);
         }
         else
         {
            this.y = -1;
         }
         if(param1.t.length() > 0)
         {
            this.t = new int(param1.t);
         }
         else
         {
            this.t = -2;
         }
         if(param1.c.length() > 0)
         {
            this.c = new int(param1.c);
         }
         this.z = new int(param1.z);
         if(param1.ac.length() > 0)
         {
            this.ac = param1.ac.toString();
         }
         if(param1.wac.length() > 0)
         {
            this.wac = param1.wac.toString();
         }
      }
   }
}

