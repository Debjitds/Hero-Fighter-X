package Storys
{
   public class StoryBg
   {
      
      public var bgId:String;
      
      public var x:int;
      
      public var z:int;
      
      public var y:int;
      
      public var facing:int;
      
      public function StoryBg()
      {
         // method body index: 10 method index: 10
         super();
      }
      
      public function LoadBg(param1:XML) : void
      {
         // method body index: 11 method index: 11
         this.bgId = param1.bgid.toString();
         this.x = new int(param1.x);
         this.z = new int(param1.z);
         this.y = new int(param1.y);
         this.facing = new int(param1.facing);
      }
   }
}

