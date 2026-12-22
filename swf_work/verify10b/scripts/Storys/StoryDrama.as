package Storys
{
   public class StoryDrama
   {
      
      public var state:String = "";
      
      public var o:Array = null;
      
      public var a:Array = null;
      
      public function StoryDrama()
      {
         // method body index: 615 method index: 620
         super();
      }
      
      public function LoadDrama(param1:XML) : void
      {
         // method body index: 616 method index: 621
         var _loc2_:int = 0;
         var _loc3_:DramaObj = null;
         var _loc4_:DramaAction = null;
         if(param1.state.length() > 0)
         {
            this.state = param1.state.toString();
         }
         _loc2_ = 0;
         while(_loc2_ < param1.o.length())
         {
            _loc3_ = new DramaObj();
            _loc3_.LoadDramaObj(new XML(param1.o[_loc2_]));
            if(this.o == null)
            {
               this.o = new Array();
            }
            this.o.push(_loc3_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.a.length())
         {
            _loc4_ = new DramaAction();
            _loc4_.LoadDramaAction(new XML(param1.a[_loc2_]));
            if(this.a == null)
            {
               this.a = new Array();
            }
            this.a.push(_loc4_);
            _loc2_++;
         }
      }
   }
}

