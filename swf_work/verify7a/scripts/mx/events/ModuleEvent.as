package mx.events
{
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import mx.core.mx_internal;
   import mx.modules.IModuleInfo;
   
   use namespace mx_internal;
   
   public class ModuleEvent extends ProgressEvent
   {
      
      // method body index: 2334 method index: 2797
      mx_internal static const VERSION:String = // method body index: 2334 method index: 2797
      "4.6.0.23201";
      
      public static const ERROR:String = // method body index: 2334 method index: 2797
      "error";
      
      public static const PROGRESS:String = // method body index: 2334 method index: 2797
      "progress";
      
      public static const READY:String = // method body index: 2334 method index: 2797
      "ready";
      
      public static const SETUP:String = // method body index: 2334 method index: 2797
      "setup";
      
      public static const UNLOAD:String = // method body index: 2334 method index: 2797
      "unload";
      
      public var errorText:String;
      
      private var _module:IModuleInfo;
      
      public function ModuleEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:uint = 0, param5:uint = 0, param6:String = null, param7:IModuleInfo = null)
      {
         // method body index: 2335 method index: 2798
         super(param1,param2,param3,param4,param5);
         this.errorText = param6;
         this._module = param7;
      }
      
      public function get module() : IModuleInfo
      {
         // method body index: 2336 method index: 2799
         if(this._module)
         {
            return this._module;
         }
         return target as IModuleInfo;
      }
      
      override public function clone() : Event
      {
         // method body index: 2337 method index: 2800
         return new ModuleEvent(type,bubbles,cancelable,bytesLoaded,bytesTotal,this.errorText,this.module);
      }
   }
}

