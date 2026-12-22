package mx.events
{
   import flash.events.Event;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public dynamic class DynamicEvent extends Event
   {
      
      // method body index: 1397 method index: 1759
      mx_internal static const VERSION:String = // method body index: 1397 method index: 1759
      "4.6.0.23201";
      
      public function DynamicEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         // method body index: 1398 method index: 1760
         super(param1,param2,param3);
      }
      
      override public function clone() : Event
      {
         // method body index: 1399 method index: 1761
         var _loc2_:String = null;
         var _loc1_:DynamicEvent = new DynamicEvent(type,bubbles,cancelable);
         for(_loc2_ in this)
         {
            _loc1_[_loc2_] = this[_loc2_];
         }
         return _loc1_;
      }
   }
}

