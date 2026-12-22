package mx.rpc.events
{
   import mx.core.mx_internal;
   import mx.messaging.events.MessageEvent;
   import mx.messaging.messages.IMessage;
   import mx.rpc.AsyncToken;
   
   use namespace mx_internal;
   
   public class AbstractEvent extends MessageEvent
   {
      
      private var _token:AsyncToken;
      
      public function AbstractEvent(param1:String, param2:Boolean = false, param3:Boolean = true, param4:AsyncToken = null, param5:IMessage = null)
      {
         // method body index: 2348 method index: 2811
         super(param1,param2,param3,param5);
         this._token = param4;
      }
      
      public function get token() : AsyncToken
      {
         // method body index: 2349 method index: 2812
         return this._token;
      }
      
      mx_internal function setToken(param1:AsyncToken) : void
      {
         // method body index: 2350 method index: 2813
         this._token = param1;
      }
      
      mx_internal function callTokenResponders() : void
      {
         // method body index: 2351 method index: 2814
      }
   }
}

