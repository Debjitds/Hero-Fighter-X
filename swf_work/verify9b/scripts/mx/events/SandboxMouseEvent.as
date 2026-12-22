package mx.events
{
   import flash.events.Event;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class SandboxMouseEvent extends Event
   {
      
      // method body index: 1401 method index: 1763
      mx_internal static const VERSION:String = // method body index: 1401 method index: 1763
      "4.6.0.23201";
      
      public static const CLICK_SOMEWHERE:String = // method body index: 1401 method index: 1763
      "clickSomewhere";
      
      public static const DOUBLE_CLICK_SOMEWHERE:String = // method body index: 1401 method index: 1763
      "doubleClickSomewhere";
      
      public static const MOUSE_DOWN_SOMEWHERE:String = // method body index: 1401 method index: 1763
      "mouseDownSomewhere";
      
      public static const MOUSE_MOVE_SOMEWHERE:String = // method body index: 1401 method index: 1763
      "mouseMoveSomewhere";
      
      public static const MOUSE_UP_SOMEWHERE:String = // method body index: 1401 method index: 1763
      "mouseUpSomewhere";
      
      public static const MOUSE_WHEEL_SOMEWHERE:String = // method body index: 1401 method index: 1763
      "mouseWheelSomewhere";
      
      public var altKey:Boolean;
      
      public var buttonDown:Boolean;
      
      public var ctrlKey:Boolean;
      
      public var shiftKey:Boolean;
      
      public function SandboxMouseEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Boolean = false, param5:Boolean = false, param6:Boolean = false, param7:Boolean = false)
      {
         // method body index: 1403 method index: 1765
         super(param1,param2,param3);
         this.ctrlKey = param4;
         this.altKey = param5;
         this.shiftKey = param6;
         this.buttonDown = param7;
      }
      
      public static function marshal(param1:Event) : SandboxMouseEvent
      {
         // method body index: 1402 method index: 1764
         var _loc2_:Object = param1;
         return new SandboxMouseEvent(_loc2_.type,_loc2_.bubbles,_loc2_.cancelable,_loc2_.ctrlKey,_loc2_.altKey,_loc2_.shiftKey,_loc2_.buttonDown);
      }
      
      override public function clone() : Event
      {
         // method body index: 1404 method index: 1766
         return new SandboxMouseEvent(type,bubbles,cancelable,this.ctrlKey,this.altKey,this.shiftKey,this.buttonDown);
      }
   }
}

