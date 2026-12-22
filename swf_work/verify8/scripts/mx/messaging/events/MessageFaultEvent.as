package mx.messaging.events
{
   import flash.events.Event;
   import mx.messaging.messages.ErrorMessage;
   
   public class MessageFaultEvent extends Event
   {
      
      // method body index: 1357 method index: 1719
      public static const FAULT:String = // method body index: 1357 method index: 1719
      "fault";
      
      public var message:ErrorMessage;
      
      public function MessageFaultEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:ErrorMessage = null)
      {
         // method body index: 1359 method index: 1721
         super(param1,param2,param3);
         this.message = param4;
      }
      
      public static function createEvent(param1:ErrorMessage) : MessageFaultEvent
      {
         // method body index: 1358 method index: 1720
         return new MessageFaultEvent(MessageFaultEvent.FAULT,false,false,param1);
      }
      
      public function get faultCode() : String
      {
         // method body index: 1360 method index: 1722
         return this.message.faultCode;
      }
      
      public function get faultDetail() : String
      {
         // method body index: 1361 method index: 1723
         return this.message.faultDetail;
      }
      
      public function get faultString() : String
      {
         // method body index: 1362 method index: 1724
         return this.message.faultString;
      }
      
      public function get rootCause() : Object
      {
         // method body index: 1363 method index: 1725
         return this.message.rootCause;
      }
      
      override public function clone() : Event
      {
         // method body index: 1364 method index: 1726
         return new MessageFaultEvent(type,bubbles,cancelable,this.message);
      }
      
      override public function toString() : String
      {
         // method body index: 1365 method index: 1727
         return formatToString("MessageFaultEvent","faultCode","faultDetail","faultString","rootCause","type","bubbles","cancelable","eventPhase");
      }
   }
}

