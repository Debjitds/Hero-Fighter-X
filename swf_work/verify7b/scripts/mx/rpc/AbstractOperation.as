package mx.rpc
{
   import mx.core.mx_internal;
   import mx.resources.IResourceManager;
   import mx.resources.ResourceManager;
   import mx.rpc.events.AbstractEvent;
   
   use namespace mx_internal;
   
   public class AbstractOperation extends AbstractInvoker
   {
      
      public var arguments:Object;
      
      public var properties:Object;
      
      private var resourceManager:IResourceManager = // method body index: 2604 method index: 3075
      ResourceManager.getInstance();
      
      mx_internal var _service:AbstractService;
      
      private var _name:String;
      
      public function AbstractOperation(param1:AbstractService = null, param2:String = null)
      {
         // method body index: 2604 method index: 3075
         super();
         this._service = param1;
         this._name = param2;
         this.arguments = {};
      }
      
      public function get name() : String
      {
         // method body index: 2605 method index: 3076
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         // method body index: 2606 method index: 3077
         var _loc2_:String = null;
         if(!this._name)
         {
            this._name = param1;
            return;
         }
         _loc2_ = this.resourceManager.getString("rpc","cannotResetOperationName");
         throw new Error(_loc2_);
      }
      
      public function get service() : AbstractService
      {
         // method body index: 2607 method index: 3078
         return this._service;
      }
      
      mx_internal function setService(param1:AbstractService) : void
      {
         // method body index: 2608 method index: 3079
         var _loc2_:String = null;
         if(!this._service)
         {
            this._service = param1;
            return;
         }
         _loc2_ = this.resourceManager.getString("rpc","cannotResetService");
         throw new Error(_loc2_);
      }
      
      public function send(... rest) : AsyncToken
      {
         // method body index: 2609 method index: 3080
         return null;
      }
      
      override mx_internal function dispatchRpcEvent(param1:AbstractEvent) : void
      {
         // method body index: 2610 method index: 3081
         param1.callTokenResponders();
         if(!param1.isDefaultPrevented())
         {
            if(hasEventListener(param1.type))
            {
               dispatchEvent(param1);
            }
            else if(this._service != null)
            {
               this._service.dispatchEvent(param1);
            }
         }
      }
   }
}

