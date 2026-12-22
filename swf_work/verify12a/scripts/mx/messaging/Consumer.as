package mx.messaging
{
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.messaging.messages.AsyncMessage;
   import mx.messaging.messages.CommandMessage;
   import mx.messaging.messages.IMessage;
   
   use namespace mx_internal;
   
   public class Consumer extends AbstractConsumer
   {
      
      private var _selector:String = "";
      
      private var _subtopic:String = "";
      
      public function Consumer(param1:String = "flex.messaging.messages.AsyncMessage")
      {
         // method body index: 3531 method index: 4002
         super();
      }
      
      public function get selector() : String
      {
         // method body index: 3532 method index: 4003
         return this._selector;
      }
      
      public function set selector(param1:String) : void
      {
         // method body index: 3533 method index: 4004
         var _loc2_:PropertyChangeEvent = null;
         var _loc3_:Boolean = false;
         if(this._selector !== param1)
         {
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"selector",this._selector,param1);
            _loc3_ = false;
            if(subscribed)
            {
               unsubscribe();
               _loc3_ = true;
            }
            this._selector = param1;
            if(_loc3_)
            {
               subscribe(clientId);
            }
            dispatchEvent(_loc2_);
         }
      }
      
      public function get subtopic() : String
      {
         // method body index: 3534 method index: 4005
         return this._subtopic;
      }
      
      public function set subtopic(param1:String) : void
      {
         // method body index: 3535 method index: 4006
         var _loc2_:Boolean = false;
         if(this.subtopic != param1)
         {
            _loc2_ = false;
            if(subscribed)
            {
               unsubscribe();
               _loc2_ = true;
            }
            this._subtopic = param1;
            if(_loc2_)
            {
               subscribe();
            }
         }
      }
      
      override protected function internalSend(param1:IMessage, param2:Boolean = true) : void
      {
         // method body index: 3536 method index: 4007
         if(this.subtopic.length > 0)
         {
            param1.headers[AsyncMessage.SUBTOPIC_HEADER] = this.subtopic;
         }
         if(this._selector.length > 0)
         {
            param1.headers[CommandMessage.SELECTOR_HEADER] = this._selector;
         }
         super.internalSend(param1,param2);
      }
   }
}

