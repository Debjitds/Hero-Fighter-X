package mx.rpc.events
{
   import flash.events.Event;
   import mx.core.mx_internal;
   import mx.messaging.messages.AbstractMessage;
   import mx.messaging.messages.IMessage;
   import mx.rpc.AsyncToken;
   
   use namespace mx_internal;
   
   public class ResultEvent extends AbstractEvent
   {
      
      // method body index: 2747 method index: 3218
      public static const RESULT:String = // method body index: 2747 method index: 3218
      "result";
      
      private var _result:Object;
      
      private var _headers:Object;
      
      private var _statusCode:int;
      
      public function ResultEvent(param1:String, param2:Boolean = false, param3:Boolean = true, param4:Object = null, param5:AsyncToken = null, param6:IMessage = null)
      {
         // method body index: 2749 method index: 3220
         super(param1,param2,param3,param5,param6);
         if(param6 != null && param6.headers != null)
         {
            this._statusCode = param6.headers[AbstractMessage.STATUS_CODE_HEADER] as int;
         }
         this._result = param4;
      }
      
      public static function createEvent(param1:Object = null, param2:AsyncToken = null, param3:IMessage = null) : ResultEvent
      {
         // method body index: 2748 method index: 3219
         return new ResultEvent(ResultEvent.RESULT,false,true,param1,param2,param3);
      }
      
      public function get headers() : Object
      {
         // method body index: 2750 method index: 3221
         return this._headers;
      }
      
      public function set headers(param1:Object) : void
      {
         // method body index: 2751 method index: 3222
         this._headers = param1;
      }
      
      public function get result() : Object
      {
         // method body index: 2752 method index: 3223
         return this._result;
      }
      
      public function get statusCode() : int
      {
         // method body index: 2753 method index: 3224
         return this._statusCode;
      }
      
      override public function clone() : Event
      {
         // method body index: 2754 method index: 3225
         return new ResultEvent(type,bubbles,cancelable,this.result,token,message);
      }
      
      override public function toString() : String
      {
         // method body index: 2755 method index: 3226
         return formatToString("ResultEvent","messageId","type","bubbles","cancelable","eventPhase");
      }
      
      override mx_internal function callTokenResponders() : void
      {
         // method body index: 2756 method index: 3227
         if(token != null)
         {
            token.applyResult(this);
         }
      }
      
      mx_internal function setResult(param1:Object) : void
      {
         // method body index: 2757 method index: 3228
         this._result = param1;
      }
   }
}

