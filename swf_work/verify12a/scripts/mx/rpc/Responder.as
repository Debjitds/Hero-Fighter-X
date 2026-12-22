package mx.rpc
{
   public class Responder implements IResponder
   {
      
      private var _resultHandler:Function;
      
      private var _faultHandler:Function;
      
      public function Responder(param1:Function, param2:Function)
      {
         // method body index: 1763 method index: 2127
         super();
         this._resultHandler = param1;
         this._faultHandler = param2;
      }
      
      public function result(param1:Object) : void
      {
         // method body index: 1764 method index: 2128
         this._resultHandler(param1);
      }
      
      public function fault(param1:Object) : void
      {
         // method body index: 1765 method index: 2129
         this._faultHandler(param1);
      }
   }
}

