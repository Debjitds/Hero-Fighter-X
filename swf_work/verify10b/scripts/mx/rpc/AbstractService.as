package mx.rpc
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   import mx.core.mx_internal;
   import mx.messaging.ChannelSet;
   import mx.resources.IResourceManager;
   import mx.resources.ResourceManager;
   import mx.rpc.events.AbstractEvent;
   
   use namespace mx_internal;
   use namespace flash_proxy;
   
   public dynamic class AbstractService extends Proxy implements IEventDispatcher
   {
      
      private var resourceManager:IResourceManager = // method body index: 1714 method index: 2078
      ResourceManager.getInstance();
      
      private var _managers:Array;
      
      mx_internal var _operations:Object;
      
      private var nextNameArray:Array;
      
      mx_internal var _availableChannelIds:Array;
      
      mx_internal var asyncRequest:AsyncRequest;
      
      private var eventDispatcher:EventDispatcher;
      
      private var _initialized:Boolean = false;
      
      public function AbstractService(param1:String = null)
      {
         // method body index: 1714 method index: 2078
         super();
         this.eventDispatcher = new EventDispatcher(this);
         this.asyncRequest = new AsyncRequest();
         if(param1)
         {
            this.destination = param1;
            this.asyncRequest.destination = param1;
         }
         this._operations = {};
      }
      
      public function get channelSet() : ChannelSet
      {
         // method body index: 1715 method index: 2079
         return this.asyncRequest.channelSet;
      }
      
      public function set channelSet(param1:ChannelSet) : void
      {
         // method body index: 1716 method index: 2080
         if(this.channelSet != param1)
         {
            this.asyncRequest.channelSet = param1;
         }
      }
      
      public function get destination() : String
      {
         // method body index: 1717 method index: 2081
         return this.asyncRequest.destination;
      }
      
      public function set destination(param1:String) : void
      {
         // method body index: 1718 method index: 2082
         this.asyncRequest.destination = param1;
      }
      
      public function get managers() : Array
      {
         // method body index: 1719 method index: 2083
         return this._managers;
      }
      
      public function set managers(param1:Array) : void
      {
         // method body index: 1720 method index: 2084
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         if(this._managers != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this._managers.length)
            {
               _loc3_ = this._managers[_loc2_];
               if(_loc3_.hasOwnProperty("service"))
               {
                  _loc3_.service = null;
               }
               _loc2_++;
            }
         }
         this._managers = param1;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = this._managers[_loc2_];
            if(_loc3_.hasOwnProperty("service"))
            {
               _loc3_.service = this;
            }
            if(this._initialized && _loc3_.hasOwnProperty("initialize"))
            {
               _loc3_.initialize();
            }
            _loc2_++;
         }
      }
      
      public function get operations() : Object
      {
         // method body index: 1721 method index: 2085
         return this._operations;
      }
      
      public function set operations(param1:Object) : void
      {
         // method body index: 1722 method index: 2086
         var _loc2_:AbstractOperation = null;
         var _loc3_:String = null;
         for(_loc3_ in param1)
         {
            _loc2_ = AbstractOperation(param1[_loc3_]);
            _loc2_.setService(this);
            if(!_loc2_.name)
            {
               _loc2_.name = _loc3_;
            }
            _loc2_.asyncRequest = this.asyncRequest;
         }
         this._operations = param1;
         this.dispatchEvent(new Event("operationsChange"));
      }
      
      public function get requestTimeout() : int
      {
         // method body index: 1723 method index: 2087
         return this.asyncRequest.requestTimeout;
      }
      
      public function set requestTimeout(param1:int) : void
      {
         // method body index: 1724 method index: 2088
         if(this.requestTimeout != param1)
         {
            this.asyncRequest.requestTimeout = param1;
         }
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         // method body index: 1725 method index: 2089
         this.eventDispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         // method body index: 1726 method index: 2090
         return this.eventDispatcher.dispatchEvent(param1);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         // method body index: 1727 method index: 2091
         this.eventDispatcher.removeEventListener(param1,param2,param3);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         // method body index: 1728 method index: 2092
         return this.eventDispatcher.hasEventListener(param1);
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         // method body index: 1729 method index: 2093
         return this.eventDispatcher.willTrigger(param1);
      }
      
      public function initialize() : void
      {
         // method body index: 1730 method index: 2094
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         if(!this._initialized && this._managers != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this._managers.length)
            {
               _loc2_ = this._managers[_loc1_];
               if(_loc2_.hasOwnProperty("initialize"))
               {
                  _loc2_.initialize();
               }
               _loc1_++;
            }
            this._initialized = true;
         }
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         // method body index: 1731 method index: 2095
         return this.getOperation(this.getLocalName(param1));
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         // method body index: 1732 method index: 2096
         var _loc3_:String = this.resourceManager.getString("rpc","operationsNotAllowedInService",[this.getLocalName(param1)]);
         throw new Error(_loc3_);
      }
      
      override flash_proxy function callProperty(param1:*, ... rest) : *
      {
         // method body index: 1733 method index: 2097
         return this.getOperation(this.getLocalName(param1)).send.apply(null,rest);
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         // method body index: 1734 method index: 2098
         var _loc2_:String = null;
         if(param1 == 0)
         {
            this.nextNameArray = [];
            for(_loc2_ in this._operations)
            {
               this.nextNameArray.push(_loc2_);
            }
         }
         return param1 < this.nextNameArray.length ? int(param1 + 1) : 0;
      }
      
      override flash_proxy function nextName(param1:int) : String
      {
         // method body index: 1735 method index: 2099
         return this.nextNameArray[param1 - 1];
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         // method body index: 1736 method index: 2100
         return this._operations[this.nextNameArray[param1 - 1]];
      }
      
      mx_internal function getLocalName(param1:Object) : String
      {
         // method body index: 1737 method index: 2101
         if(param1 is QName)
         {
            return QName(param1).localName;
         }
         return String(param1);
      }
      
      public function getOperation(param1:String) : AbstractOperation
      {
         // method body index: 1738 method index: 2102
         var _loc2_:Object = this._operations[param1];
         return _loc2_ is AbstractOperation ? AbstractOperation(_loc2_) : null;
      }
      
      public function disconnect() : void
      {
         // method body index: 1739 method index: 2103
         this.asyncRequest.disconnect();
      }
      
      public function setCredentials(param1:String, param2:String, param3:String = null) : void
      {
         // method body index: 1740 method index: 2104
         this.asyncRequest.setCredentials(param1,param2,param3);
      }
      
      public function logout() : void
      {
         // method body index: 1741 method index: 2105
         this.asyncRequest.logout();
      }
      
      public function setRemoteCredentials(param1:String, param2:String, param3:String = null) : void
      {
         // method body index: 1742 method index: 2106
         this.asyncRequest.setRemoteCredentials(param1,param2,param3);
      }
      
      public function valueOf() : Object
      {
         // method body index: 1743 method index: 2107
         return this;
      }
      
      mx_internal function hasTokenResponders(param1:Event) : Boolean
      {
         // method body index: 1744 method index: 2108
         var _loc2_:AbstractEvent = null;
         if(param1 is AbstractEvent)
         {
            _loc2_ = param1 as AbstractEvent;
            if(_loc2_.token != null && _loc2_.token.hasResponder())
            {
               return true;
            }
         }
         return false;
      }
   }
}

