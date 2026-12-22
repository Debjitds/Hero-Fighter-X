package mx.messaging
{
   import flash.events.EventDispatcher;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   
   use namespace mx_internal;
   
   public class FlexClient extends EventDispatcher
   {
      
      private static var _instance:FlexClient;
      
      // method body index: 2058 method index: 2477
      mx_internal static const NULL_FLEXCLIENT_ID:String = // method body index: 2058 method index: 2477
      "nil";
      
      private var _id:String;
      
      private var _waitForFlexClientId:Boolean = false;
      
      public function FlexClient()
      {
         // method body index: 2060 method index: 2479
         super();
      }
      
      public static function getInstance() : FlexClient
      {
         // method body index: 2059 method index: 2478
         if(_instance == null)
         {
            _instance = new FlexClient();
         }
         return _instance;
      }
      
      public function get id() : String
      {
         // method body index: 2061 method index: 2480
         return this._id;
      }
      
      public function set id(param1:String) : void
      {
         // method body index: 2062 method index: 2481
         var _loc2_:PropertyChangeEvent = null;
         if(this._id != param1)
         {
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"id",this._id,param1);
            this._id = param1;
            dispatchEvent(_loc2_);
         }
      }
      
      mx_internal function get waitForFlexClientId() : Boolean
      {
         // method body index: 2063 method index: 2482
         return this._waitForFlexClientId;
      }
      
      mx_internal function set waitForFlexClientId(param1:Boolean) : void
      {
         // method body index: 2064 method index: 2483
         var _loc2_:PropertyChangeEvent = null;
         if(this._waitForFlexClientId != param1)
         {
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"waitForFlexClientId",this._waitForFlexClientId,param1);
            this._waitForFlexClientId = param1;
            dispatchEvent(_loc2_);
         }
      }
   }
}

