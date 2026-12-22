package Storys
{
   public class DramaAction
   {
      
      public var t:DramaTalk = null;
      
      public var a:Array = null;
      
      public function DramaAction()
      {
         // method body index: 655 method index: 660
         super();
      }
      
      public function LoadDramaAction(param1:XML) : void
      {
         // method body index: 656 method index: 661
         var _loc2_:int = 0;
         var _loc3_:DramaA = null;
         if(param1.t.length() > 0)
         {
            this.t = new DramaTalk();
            this.t.LoadDramaTalk(new XML(param1.t));
         }
         else if(param1.a.length() > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.a.length())
            {
               _loc3_ = new DramaA();
               _loc3_.LoadDramaA(new XML(param1.a[_loc2_]));
               if(this.a == null)
               {
                  this.a = new Array();
               }
               this.a.push(_loc3_);
               _loc2_++;
            }
         }
      }
   }
}

