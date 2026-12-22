package mx.events
{
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class StyleEvent extends ProgressEvent
   {
      
      // method body index: 2343 method index: 2806
      mx_internal static const VERSION:String = // method body index: 2343 method index: 2806
      "4.6.0.23201";
      
      public static const COMPLETE:String = // method body index: 2343 method index: 2806
      "complete";
      
      public static const ERROR:String = // method body index: 2343 method index: 2806
      "error";
      
      public static const PROGRESS:String = // method body index: 2343 method index: 2806
      "progress";
      
      public var errorText:String;
      
      public function StyleEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:uint = 0, param5:uint = 0, param6:String = null)
      {
         // method body index: 2344 method index: 2807
         super(param1,param2,param3,param4,param5);
         this.errorText = param6;
      }
      
      override public function clone() : Event
      {
         // method body index: 2345 method index: 2808
         return new StyleEvent(type,bubbles,cancelable,bytesLoaded,bytesTotal,this.errorText);
      }
   }
}

