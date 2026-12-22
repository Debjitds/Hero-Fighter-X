package _common
{
   import flash.display.*;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.geom.Matrix;
   import flash.net.URLRequest;
   import flash.utils.getTimer;
   
   public class PicLoad
   {
      
      private static var i:int;
      
      public static var tempscale:Number;
      
      public static var tempw:Number;
      
      public static var temph:Number;
      
      public static var tempq:String;
      
      // method body index: 518 method index: 518
      private static var picLoad:Array = // method body index: 518 method index: 518
      [];
      
      public static var bmp:Array = // method body index: 518 method index: 518
      [];
      
      public static var ToDo:Array = // method body index: 518 method index: 518
      [];
      
      public static var Doing:Array = // method body index: 518 method index: 518
      [];
      
      public static var MaxDownload:int = // method body index: 518 method index: 518
      3;
      
      public static var matrix:Matrix = // method body index: 518 method index: 518
      new Matrix();
      
      public var startTime:uint;
      
      public var trial:int = -1;
      
      public var done:Boolean = false;
      
      public var error:Boolean = false;
      
      private var urlRequest:URLRequest;
      
      private var loader:Loader;
      
      private var url:String;
      
      public function PicLoad(param1:String)
      {
         // method body index: 522 method index: 522
         super();
         this.url = param1;
      }
      
      public static function init() : void
      {
         // method body index: 519 method index: 519
      }
      
      public static function Load(param1:String) : void
      {
         // method body index: 520 method index: 520
         var _loc2_:* = undefined;
         if(param1 == null || param1 == "")
         {
            return;
         }
         if(PicLoad.bmp[param1] == null || PicLoad.bmp[param1] == "error")
         {
            _loc2_ = new PicLoad(param1);
            ToDo.push(_loc2_);
         }
      }
      
      public static function Run() : void
      {
         // method body index: 521 method index: 521
         if(ToDo.length > 0 && Doing.length < MaxDownload)
         {
            Doing.push(ToDo[0] as PicLoad);
            (ToDo[0] as PicLoad).StartLoad();
            ToDo.shift();
         }
         i = Doing.length - 1;
         while(i >= 0)
         {
            if((Doing[i] as PicLoad).done)
            {
               (Doing[i] as PicLoad).Release();
               Doing.splice(i,1);
            }
            else if((Doing[i] as PicLoad).error)
            {
               (Doing[i] as PicLoad).Release();
               ToDo.push(Doing[i] as PicLoad);
               Doing.splice(i,1);
            }
            --i;
         }
      }
      
      public function StartLoad() : void
      {
         // method body index: 523 method index: 523
         if(PicLoad.bmp[this.url] == null || PicLoad.bmp[this.url] == "error")
         {
            ++this.trial;
            PicLoad.bmp[this.url] = "loading";
            this.startTime = getTimer();
            this.urlRequest = new URLRequest(this.url);
            this.loader = new Loader();
            this.loader.load(this.urlRequest);
            this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.PicLoaded);
            this.loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.PicError);
         }
         else
         {
            this.done = true;
         }
      }
      
      private function PicLoaded(param1:Event) : void
      {
         // method body index: 524 method index: 524
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc5_:BitmapData = null;
         if(PicLoad.bmp[this.url] == null || !(PicLoad.bmp[this.url] is BitmapData))
         {
            _loc4_ = new BitmapData(this.loader.content.width,this.loader.content.height,true);
            _loc4_.draw(this.loader.content);
            PicLoad.bmp[this.url] = _loc4_;
         }
         this.done = true;
      }
      
      private function PicError(param1:Event) : void
      {
         // method body index: 525 method index: 525
         var _loc2_:BitmapData = null;
         var _loc3_:BitmapData = null;
         if(PicLoad.bmp[this.url] == null || !(PicLoad.bmp[this.url] is BitmapData))
         {
            PicLoad.bmp[this.url] = "error";
         }
         this.done = true;
      }
      
      public function Release() : void
      {
         // method body index: 526 method index: 526
         if(this.loader != null)
         {
            this.loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.PicLoaded);
            this.loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,this.PicError);
         }
         this.loader = null;
      }
   }
}

