package mx.rpc
{
   import flash.events.EventDispatcher;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.messaging.messages.IMessage;
   import mx.rpc.events.FaultEvent;
   import mx.rpc.events.ResultEvent;
   
   use namespace mx_internal;
   
   public dynamic class AsyncToken extends EventDispatcher
   {
      
      private var _message:IMessage;
      
      private var _responders:Array;
      
      private var _result:Object;
      
      public function AsyncToken(param1:IMessage = null)
      {
         // method body index: 1972 method index: 2391
         super();
         this._message = param1;
      }
      
      public function get message() : IMessage
      {
         // method body index: 1973 method index: 2392
         return this._message;
      }
      
      mx_internal function setMessage(param1:IMessage) : void
      {
         // method body index: 1974 method index: 2393
         this._message = param1;
      }
      
      public function get responders() : Array
      {
         // method body index: 1975 method index: 2394
         return this._responders;
      }
      
      public function get result() : Object
      {
         // method body index: 1976 method index: 2395
         return this._result;
      }
      
      public function addResponder(param1:IResponder) : void
      {
         // method body index: 1977 method index: 2396
         if(this._responders == null)
         {
            this._responders = [];
         }
         this._responders.push(param1);
      }
      
      public function hasResponder() : Boolean
      {
         // method body index: 1978 method index: 2397
         return this._responders != null && this._responders.length > 0;
      }
      
      mx_internal function applyFault(param1:FaultEvent) : void
      {
         // method body index: 1979 method index: 2398
         var _loc2_:uint = 0;
         var _loc3_:IResponder = null;
         if(this._responders != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this._responders.length)
            {
               _loc3_ = this._responders[_loc2_];
               if(_loc3_ != null)
               {
                  _loc3_.fault(param1);
               }
               _loc2_++;
            }
         }
      }
      
      mx_internal function applyResult(param1:ResultEvent) : void
      {
         // method body index: 1980 method index: 2399
         var _loc2_:uint = 0;
         var _loc3_:IResponder = null;
         this.setResult(param1.result);
         if(this._responders != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this._responders.length)
            {
               _loc3_ = this._responders[_loc2_];
               if(_loc3_ != null)
               {
                  _loc3_.result(param1);
               }
               _loc2_++;
            }
         }
      }
      
      mx_internal function setResult(param1:Object) : void
      {
         // method body index: 1981 method index: 2400
         var _loc2_:PropertyChangeEvent = null;
         if(this._result !== param1)
         {
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"result",this._result,param1);
            this._result = param1;
            dispatchEvent(_loc2_);
         }
      }
   }
}

