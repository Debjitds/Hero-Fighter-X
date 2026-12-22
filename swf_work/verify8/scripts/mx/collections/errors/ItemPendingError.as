package mx.collections.errors
{
   import mx.core.mx_internal;
   import mx.rpc.IResponder;
   
   use namespace mx_internal;
   
   public class ItemPendingError extends Error
   {
      
      // method body index: 1646 method index: 2008
      mx_internal static const VERSION:String = // method body index: 1646 method index: 2008
      "4.6.0.23201";
      
      private var _responders:Array;
      
      public function ItemPendingError(param1:String)
      {
         // method body index: 1647 method index: 2009
         super(param1);
      }
      
      public function get responders() : Array
      {
         // method body index: 1648 method index: 2010
         return this._responders;
      }
      
      public function addResponder(param1:IResponder) : void
      {
         // method body index: 1649 method index: 2011
         if(!this._responders)
         {
            this._responders = [];
         }
         this._responders.push(param1);
      }
   }
}

