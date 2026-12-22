package mx.messaging.config
{
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   import mx.utils.object_proxy;
   
   use namespace object_proxy;
   use namespace flash_proxy;
   
   public dynamic class ConfigMap extends Proxy
   {
      
      object_proxy var propertyList:Array;
      
      private var _item:Object;
      
      public function ConfigMap(param1:Object = null)
      {
         // method body index: 1747 method index: 2111
         super();
         if(!param1)
         {
            param1 = {};
         }
         this._item = param1;
         this.propertyList = [];
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         // method body index: 1748 method index: 2112
         var _loc2_:Object = null;
         return this._item[param1];
      }
      
      override flash_proxy function callProperty(param1:*, ... rest) : *
      {
         // method body index: 1749 method index: 2113
         return this._item[param1].apply(this._item,rest);
      }
      
      override flash_proxy function deleteProperty(param1:*) : Boolean
      {
         // method body index: 1750 method index: 2114
         var _loc2_:Object = this._item[param1];
         var _loc3_:Boolean = delete this._item[param1];
         var _loc4_:int = -1;
         var _loc5_:int = 0;
         while(_loc5_ < this.propertyList.length)
         {
            if(this.propertyList[_loc5_] == param1)
            {
               _loc4_ = _loc5_;
               break;
            }
            _loc5_++;
         }
         if(_loc4_ > -1)
         {
            this.propertyList.splice(_loc4_,1);
         }
         return _loc3_;
      }
      
      override flash_proxy function hasProperty(param1:*) : Boolean
      {
         // method body index: 1751 method index: 2115
         return param1 in this._item;
      }
      
      override flash_proxy function nextName(param1:int) : String
      {
         // method body index: 1752 method index: 2116
         return this.propertyList[param1 - 1];
      }
      
      override flash_proxy function nextNameIndex(param1:int) : int
      {
         // method body index: 1753 method index: 2117
         if(param1 < this.propertyList.length)
         {
            return param1 + 1;
         }
         return 0;
      }
      
      override flash_proxy function nextValue(param1:int) : *
      {
         // method body index: 1754 method index: 2118
         return this._item[this.propertyList[param1 - 1]];
      }
      
      override flash_proxy function setProperty(param1:*, param2:*) : void
      {
         // method body index: 1755 method index: 2119
         var _loc4_:int = 0;
         var _loc3_:* = this._item[param1];
         if(_loc3_ !== param2)
         {
            this._item[param1] = param2;
            _loc4_ = 0;
            while(_loc4_ < this.propertyList.length)
            {
               if(this.propertyList[_loc4_] == param1)
               {
                  return;
               }
               _loc4_++;
            }
            this.propertyList.push(param1);
         }
      }
   }
}

