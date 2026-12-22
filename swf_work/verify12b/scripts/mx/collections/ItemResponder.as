package mx.collections
{
   import mx.core.mx_internal;
   import mx.rpc.IResponder;
   
   use namespace mx_internal;
   
   public class ItemResponder implements IResponder
   {
      
      // method body index: 1767 method index: 2131
      mx_internal static const VERSION:String = // method body index: 1767 method index: 2131
      "4.6.0.23201";
      
      private var _resultHandler:Function;
      
      private var _faultHandler:Function;
      
      private var _token:Object;
      
      public function ItemResponder(param1:Function, param2:Function, param3:Object = null)
      {
         // method body index: 1768 method index: 2132
         super();
         this._resultHandler = param1;
         this._faultHandler = param2;
         this._token = param3;
      }
      
      public function result(param1:Object) : void
      {
         // method body index: 1769 method index: 2133
         this._resultHandler(param1,this._token);
      }
      
      public function fault(param1:Object) : void
      {
         // method body index: 1770 method index: 2134
         this._faultHandler(param1,this._token);
      }
   }
}

