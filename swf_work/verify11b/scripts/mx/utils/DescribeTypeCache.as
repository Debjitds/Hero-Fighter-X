package mx.utils
{
   import flash.utils.describeType;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import mx.binding.BindabilityInfo;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class DescribeTypeCache
   {
      
      // method body index: 1043 method index: 1160
      mx_internal static const VERSION:String = // method body index: 1043 method index: 1160
      "4.6.0.23201";
      
      private static var typeCache:Object = // method body index: 1043 method index: 1160
      {};
      
      private static var cacheHandlers:Object = // method body index: 1043 method index: 1160
      {};
      
      registerCacheHandler("bindabilityInfo",bindabilityInfoHandler);
      
      public function DescribeTypeCache()
      {
         // method body index: 1048 method index: 1165
         super();
      }
      
      public static function describeType(param1:*) : DescribeTypeCacheRecord
      {
         // method body index: 1044 method index: 1161
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:XML = null;
         var _loc5_:DescribeTypeCacheRecord = null;
         if(param1 is String)
         {
            _loc3_ = _loc2_ = param1;
         }
         else
         {
            _loc3_ = _loc2_ = getQualifiedClassName(param1);
         }
         if(param1 is Class)
         {
            _loc3_ += "$";
         }
         if(_loc3_ in typeCache)
         {
            return typeCache[_loc3_];
         }
         if(param1 is String)
         {
            try
            {
               param1 = getDefinitionByName(param1);
            }
            catch(error:ReferenceError)
            {
            }
         }
         _loc4_ = flash.utils.describeType(param1);
         _loc5_ = new DescribeTypeCacheRecord();
         _loc5_.typeDescription = _loc4_;
         _loc5_.typeName = _loc2_;
         typeCache[_loc3_] = _loc5_;
         return _loc5_;
      }
      
      public static function registerCacheHandler(param1:String, param2:Function) : void
      {
         // method body index: 1045 method index: 1162
         cacheHandlers[param1] = param2;
      }
      
      internal static function extractValue(param1:String, param2:DescribeTypeCacheRecord) : *
      {
         // method body index: 1046 method index: 1163
         if(param1 in cacheHandlers)
         {
            return cacheHandlers[param1](param2);
         }
         return undefined;
      }
      
      private static function bindabilityInfoHandler(param1:DescribeTypeCacheRecord) : *
      {
         // method body index: 1047 method index: 1164
         return new BindabilityInfo(param1.typeDescription);
      }
   }
}

