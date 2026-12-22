package Data
{
   import flash.display.BitmapData;
   import flash.utils.ByteArray;
   
   public class LimbPic
   {
      
      public var index:int;
      
      public var filename:String;
      
      public var bitmap:BitmapData;
      
      public var ref:LimbPic;
      
      public var refIndex:int;
      
      public var bmRef:LimbPic;
      
      public var bmRefIndex:int;
      
      public var disabled:Boolean = false;
      
      public var embeded:Boolean = false;
      
      public var ba:ByteArray = null;
      
      public var cx:int = 0;
      
      public var cy:int = 0;
      
      public var j:Array;
      
      public var r0:Number = 1;
      
      public var r:Number = 1;
      
      public function LimbPic(param1:String = "untitled")
      {
         // method body index: 595 method index: 600
         super();
         this.index = -1;
         this.filename = param1;
         this.refIndex = -1;
         this.bmRefIndex = -1;
         this.ref = null;
         this.j = [{
            "x":0,
            "y":0
         }];
      }
      
      public function get Jlen() : uint
      {
         // method body index: 596 method index: 601
         if(this.j == null)
         {
            return 0;
         }
         return this.j.length;
      }
      
      public function set Jlen(param1:uint) : void
      {
         // method body index: 597 method index: 602
      }
   }
}

