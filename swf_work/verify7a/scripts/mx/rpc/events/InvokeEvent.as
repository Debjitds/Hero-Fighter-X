package mx.rpc.events
{
   import flash.events.Event;
   import mx.messaging.messages.IMessage;
   import mx.rpc.AsyncToken;
   
   public class InvokeEvent extends AbstractEvent
   {
      
      // method body index: 2771 method index: 3242
      public static const INVOKE:String = // method body index: 2771 method index: 3242
      "invoke";
      
      public function InvokeEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:AsyncToken = null, param5:IMessage = null)
      {
         // method body index: 2773 method index: 3244
         super(param1,param2,param3,param4,param5);
      }
      
      public static function createEvent(param1:AsyncToken = null, param2:IMessage = null) : InvokeEvent
      {
         // method body index: 2772 method index: 3243
         return new InvokeEvent(InvokeEvent.INVOKE,false,false,param1,param2);
      }
      
      override public function clone() : Event
      {
         // method body index: 2774 method index: 3245
         return new InvokeEvent(type,bubbles,cancelable,token,message);
      }
      
      override public function toString() : String
      {
         // method body index: 2775 method index: 3246
         return formatToString("InvokeEvent","messageId","type","bubbles","cancelable","eventPhase");
      }
   }
}

