package mx.rpc.events
{
   import flash.events.Event;
   import mx.core.mx_internal;
   import mx.messaging.events.MessageFaultEvent;
   import mx.messaging.messages.AbstractMessage;
   import mx.messaging.messages.IMessage;
   import mx.rpc.AsyncToken;
   import mx.rpc.Fault;
   
   use namespace mx_internal;
   
   public class FaultEvent extends AbstractEvent
   {
      
      // method body index: 2759 method index: 3230
      public static const FAULT:String = // method body index: 2759 method index: 3230
      "fault";
      
      private var _fault:Fault;
      
      private var _headers:Object;
      
      private var _statusCode:int;
      
      public function FaultEvent(param1:String, param2:Boolean = false, param3:Boolean = true, param4:Fault = null, param5:AsyncToken = null, param6:IMessage = null)
      {
         // method body index: 2762 method index: 3233
         super(param1,param2,param3,param5,param6);
         if(param6 != null && param6.headers != null)
         {
            this._statusCode = param6.headers[AbstractMessage.STATUS_CODE_HEADER] as int;
         }
         this._fault = param4;
      }
      
      public static function createEventFromMessageFault(param1:MessageFaultEvent, param2:AsyncToken = null) : FaultEvent
      {
         // method body index: 2760 method index: 3231
         var _loc3_:Fault = new Fault(param1.faultCode,param1.faultString,param1.faultDetail);
         _loc3_.rootCause = param1.rootCause;
         return new FaultEvent(FaultEvent.FAULT,false,true,_loc3_,param2,param1.message);
      }
      
      public static function createEvent(param1:Fault, param2:AsyncToken = null, param3:IMessage = null) : FaultEvent
      {
         // method body index: 2761 method index: 3232
         return new FaultEvent(FaultEvent.FAULT,false,true,param1,param2,param3);
      }
      
      public function get fault() : Fault
      {
         // method body index: 2763 method index: 3234
         return this._fault;
      }
      
      public function get headers() : Object
      {
         // method body index: 2764 method index: 3235
         return this._headers;
      }
      
      public function set headers(param1:Object) : void
      {
         // method body index: 2765 method index: 3236
         this._headers = param1;
      }
      
      public function get statusCode() : int
      {
         // method body index: 2766 method index: 3237
         return this._statusCode;
      }
      
      override public function clone() : Event
      {
         // method body index: 2767 method index: 3238
         return new FaultEvent(type,bubbles,cancelable,this.fault,token,message);
      }
      
      override public function toString() : String
      {
         // method body index: 2768 method index: 3239
         return formatToString("FaultEvent","fault","messageId","type","bubbles","cancelable","eventPhase");
      }
      
      override mx_internal function callTokenResponders() : void
      {
         // method body index: 2769 method index: 3240
         if(token != null)
         {
            token.applyFault(this);
         }
      }
   }
}

