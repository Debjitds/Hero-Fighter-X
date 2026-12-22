package mx.messaging.messages
{
   public class ErrorMessage extends AcknowledgeMessage
   {
      
      // method body index: 3538 method index: 4009
      public static const MESSAGE_DELIVERY_IN_DOUBT:String = // method body index: 3538 method index: 4009
      "Client.Error.DeliveryInDoubt";
      
      public static const RETRYABLE_HINT_HEADER:String = // method body index: 3538 method index: 4009
      "DSRetryableErrorHint";
      
      public var faultCode:String;
      
      public var faultString:String;
      
      public var faultDetail:String;
      
      public var rootCause:Object;
      
      public var extendedData:Object;
      
      public function ErrorMessage()
      {
         // method body index: 3539 method index: 4010
         super();
      }
      
      override public function getSmallMessage() : IMessage
      {
         // method body index: 3540 method index: 4011
         return null;
      }
   }
}

