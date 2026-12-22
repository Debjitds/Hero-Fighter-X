package mx.utils
{
   import flash.utils.Proxy;
   import flash.utils.flash_proxy;
   
   use namespace flash_proxy;
   
   public dynamic class DescribeTypeCacheRecord extends Proxy
   {
      
      private var cache:Object = // method body index: 1758 method index: 2122
      {};
      
      public var typeDescription:XML;
      
      public var typeName:String;
      
      public function DescribeTypeCacheRecord()
      {
         // method body index: 1758 method index: 2122
         super();
      }
      
      override flash_proxy function getProperty(param1:*) : *
      {
         // method body index: 1759 method index: 2123
         var _loc2_:* = this.cache[param1];
         if(_loc2_ === undefined)
         {
            _loc2_ = DescribeTypeCache.extractValue(param1,this);
            this.cache[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      override flash_proxy function hasProperty(param1:*) : Boolean
      {
         // method body index: 1760 method index: 2124
         if(param1 in this.cache)
         {
            return true;
         }
         var _loc2_:* = DescribeTypeCache.extractValue(param1,this);
         if(_loc2_ === undefined)
         {
            return false;
         }
         this.cache[param1] = _loc2_;
         return true;
      }
   }
}

