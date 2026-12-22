package Storys
{
   public class DramaTalk
   {
      
      private static var i:int;
      
      public var s:String;
      
      public var n:String;
      
      public var i:int;
      
      public var a:String = "0";
      
      public var txt:Array = // method body index: 672 method index: 677
      new Array();
      
      public var team:int = 0;
      
      public function DramaTalk()
      {
         // method body index: 672 method index: 677
         super();
      }
      
      public function LoadDramaTalk(param1:XML) : void
      {
         // method body index: 673 method index: 678
         if(param1.s.length() > 0)
         {
            this.s = param1.s.toString();
            this.n = param1.s.toString();
         }
         else
         {
            this.s = null;
            this.n = null;
         }
         this.i = int(param1.i);
         if(param1.n.length() > 0)
         {
            this.n = param1.n.toString();
         }
         if(param1.team.length() > 0)
         {
            this.team = new int(param1.team);
         }
         if(param1.b5.length() > 0)
         {
            this.txt["b5"] = param1.b5.toString();
         }
         if(param1.en.length() > 0)
         {
            this.txt["en"] = param1.en.toString();
         }
         if(param1.a.length() > 0)
         {
            this.a = param1.a.toString();
         }
         else
         {
            this.a = "0";
         }
      }
   }
}

