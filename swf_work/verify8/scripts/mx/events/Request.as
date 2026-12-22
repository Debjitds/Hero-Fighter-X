package mx.events
{
   import flash.events.Event;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class Request extends Event
   {
      
      // method body index: 1388 method index: 1750
      mx_internal static const VERSION:String = // method body index: 1388 method index: 1750
      "4.6.0.23201";
      
      public static const GET_PARENT_FLEX_MODULE_FACTORY_REQUEST:String = // method body index: 1388 method index: 1750
      "getParentFlexModuleFactoryRequest";
      
      public var value:Object;
      
      public function Request(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Object = null)
      {
         // method body index: 1389 method index: 1751
         super(param1,param2,param3);
         this.value = param4;
      }
      
      override public function clone() : Event
      {
         // method body index: 1390 method index: 1752
         return new Request(type,bubbles,cancelable,this.value);
      }
   }
}

