package mx.core
{
   import flash.events.Event;
   
   use namespace mx_internal;
   
   public class RSLListLoader
   {
      
      // method body index: 1309 method index: 1519
      mx_internal static const VERSION:String = // method body index: 1309 method index: 1519
      "4.6.0.23201";
      
      private var currentIndex:int = 0;
      
      private var rslList:Array = // method body index: 1310 method index: 1520
      [];
      
      private var chainedProgressHandler:Function;
      
      private var chainedCompleteHandler:Function;
      
      private var chainedIOErrorHandler:Function;
      
      private var chainedSecurityErrorHandler:Function;
      
      private var chainedRSLErrorHandler:Function;
      
      public function RSLListLoader(param1:Array)
      {
         // method body index: 1310 method index: 1520
         super();
         this.rslList = param1;
      }
      
      public function load(param1:Function, param2:Function, param3:Function, param4:Function, param5:Function) : void
      {
         // method body index: 1311 method index: 1521
         this.chainedProgressHandler = param1;
         this.chainedCompleteHandler = param2;
         this.chainedIOErrorHandler = param3;
         this.chainedSecurityErrorHandler = param4;
         this.chainedRSLErrorHandler = param5;
         this.currentIndex = -1;
         this.loadNext();
      }
      
      private function loadNext() : void
      {
         // method body index: 1312 method index: 1522
         if(!this.isDone())
         {
            ++this.currentIndex;
            if(this.currentIndex < this.rslList.length)
            {
               this.rslList[this.currentIndex].load(this.chainedProgressHandler,this.listCompleteHandler,this.listIOErrorHandler,this.listSecurityErrorHandler,this.chainedRSLErrorHandler);
            }
         }
      }
      
      public function getItem(param1:int) : RSLItem
      {
         // method body index: 1313 method index: 1523
         if(param1 < 0 || param1 >= this.rslList.length)
         {
            return null;
         }
         return this.rslList[param1];
      }
      
      public function getIndex() : int
      {
         // method body index: 1314 method index: 1524
         return this.currentIndex;
      }
      
      public function getItemCount() : int
      {
         // method body index: 1315 method index: 1525
         return this.rslList.length;
      }
      
      public function isDone() : Boolean
      {
         // method body index: 1316 method index: 1526
         return this.currentIndex >= this.rslList.length;
      }
      
      private function listCompleteHandler(param1:Event) : void
      {
         // method body index: 1317 method index: 1527
         if(this.chainedCompleteHandler != null)
         {
            this.chainedCompleteHandler(param1);
         }
         this.loadNext();
      }
      
      private function listIOErrorHandler(param1:Event) : void
      {
         // method body index: 1318 method index: 1528
         if(this.chainedIOErrorHandler != null)
         {
            this.chainedIOErrorHandler(param1);
         }
      }
      
      private function listSecurityErrorHandler(param1:Event) : void
      {
         // method body index: 1319 method index: 1529
         if(this.chainedSecurityErrorHandler != null)
         {
            this.chainedSecurityErrorHandler(param1);
         }
      }
   }
}

