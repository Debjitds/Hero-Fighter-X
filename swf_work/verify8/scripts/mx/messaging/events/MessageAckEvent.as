package mx.messaging.events
{
   import flash.events.Event;
   import mx.messaging.messages.AcknowledgeMessage;
   import mx.messaging.messages.IMessage;
   
   public class MessageAckEvent extends MessageEvent
   {
      
      // method body index: 2353 method index: 2816
      public static const ACKNOWLEDGE:String = // method body index: 2353 method index: 2816
      "acknowledge";
      
      public var correlation:IMessage;
      
      public function MessageAckEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:AcknowledgeMessage = null, param5:IMessage = null)
      {
         // method body index: 2355 method index: 2818
         super(param1,param2,param3,param4);
         this.correlation = param5;
      }
      
      public static function createEvent(param1:AcknowledgeMessage = null, param2:IMessage = null) : MessageAckEvent
      {
         // method body index: 2354 method index: 2817
         return new MessageAckEvent(MessageAckEvent.ACKNOWLEDGE,false,false,param1,param2);
      }
      
      public function get acknowledgeMessage() : AcknowledgeMessage
      {
         // method body index: 2356 method index: 2819
         return message as AcknowledgeMessage;
      }
      
      public function get correlationId() : String
      {
         // method body index: 2357 method index: 2820
         if(this.correlation != null)
         {
            return this.correlation.messageId;
         }
         return null;
      }
      
      override public function clone() : Event
      {
         // method body index: 2358 method index: 2821
         return new MessageAckEvent(type,bubbles,cancelable,message as AcknowledgeMessage,this.correlation);
      }
      
      override public function toString() : String
      {
         // method body index: 2359 method index: 2822
         return formatToString("MessageAckEvent","messageId","correlationId","type","bubbles","cancelable","eventPhase");
      }
   }
}

