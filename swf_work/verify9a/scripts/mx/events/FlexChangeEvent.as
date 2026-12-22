package mx.events
{
   import flash.events.Event;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class FlexChangeEvent extends Event
   {
      
      // method body index: 1406 method index: 1768
      mx_internal static const VERSION:String = // method body index: 1406 method index: 1768
      "4.6.0.23201";
      
      public static const ADD_CHILD_BRIDGE:String = // method body index: 1406 method index: 1768
      "addChildBridge";
      
      public static const REMOVE_CHILD_BRIDGE:String = // method body index: 1406 method index: 1768
      "removeChildBridge";
      
      public static const STYLE_MANAGER_CHANGE:String = // method body index: 1406 method index: 1768
      "styleManagerChange";
      
      public var data:Object;
      
      public function FlexChangeEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Object = null)
      {
         // method body index: 1407 method index: 1769
         super(param1,param2,param3);
         this.data = param4;
      }
      
      override public function clone() : Event
      {
         // method body index: 1408 method index: 1770
         return new FlexChangeEvent(type,bubbles,cancelable,this.data);
      }
   }
}

