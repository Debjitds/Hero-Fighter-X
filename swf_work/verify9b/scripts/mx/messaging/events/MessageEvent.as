package mx.messaging.events
{
   import flash.events.Event;
   import mx.messaging.messages.IMessage;
   
   public class MessageEvent extends Event
   {
      
      // method body index: 1350 method index: 1712
      public static const MESSAGE:String = // method body index: 1350 method index: 1712
      "message";
      
      public static const RESULT:String = // method body index: 1350 method index: 1712
      "result";
      
      public var message:IMessage;
      
      public function MessageEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:IMessage = null)
      {
         // method body index: 1352 method index: 1714
         super(param1,param2,param3);
         this.message = param4;
      }
      
      public static function createEvent(param1:String, param2:IMessage) : MessageEvent
      {
         // method body index: 1351 method index: 1713
         return new MessageEvent(param1,false,false,param2);
      }
      
      public function get messageId() : String
      {
         // method body index: 1353 method index: 1715
         if(this.message != null)
         {
            return this.message.messageId;
         }
         return null;
      }
      
      override public function clone() : Event
      {
         // method body index: 1354 method index: 1716
         return new MessageEvent(type,bubbles,cancelable,this.message);
      }
      
      override public function toString() : String
      {
         // method body index: 1355 method index: 1717
         return formatToString("MessageEvent","messageId","type","bubbles","cancelable","eventPhase");
      }
   }
}

