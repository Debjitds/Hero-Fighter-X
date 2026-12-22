package mx.events
{
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class RSLEvent extends ProgressEvent
   {
      
      // method body index: 2339 method index: 2802
      mx_internal static const VERSION:String = // method body index: 2339 method index: 2802
      "4.6.0.23201";
      
      public static const RSL_ADD_PRELOADED:String = // method body index: 2339 method index: 2802
      "rslAddPreloaded";
      
      public static const RSL_COMPLETE:String = // method body index: 2339 method index: 2802
      "rslComplete";
      
      public static const RSL_ERROR:String = // method body index: 2339 method index: 2802
      "rslError";
      
      public static const RSL_PROGRESS:String = // method body index: 2339 method index: 2802
      "rslProgress";
      
      public var errorText:String;
      
      public var isResourceModule:Boolean;
      
      public var loaderInfo:LoaderInfo;
      
      public var rslIndex:int;
      
      public var rslTotal:int;
      
      public var url:URLRequest;
      
      public function RSLEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:int = -1, param5:int = -1, param6:int = -1, param7:int = -1, param8:URLRequest = null, param9:String = null, param10:Boolean = false, param11:LoaderInfo = null)
      {
         // method body index: 2340 method index: 2803
         super(param1,param2,param3,param4,param5);
         this.rslIndex = param6;
         this.rslTotal = param7;
         this.url = param8;
         this.errorText = param9;
         this.isResourceModule = param10;
         this.loaderInfo = param11;
      }
      
      override public function clone() : Event
      {
         // method body index: 2341 method index: 2804
         return new RSLEvent(type,bubbles,cancelable,bytesLoaded,bytesTotal,this.rslIndex,this.rslTotal,this.url,this.errorText,this.isResourceModule,this.loaderInfo);
      }
   }
}

