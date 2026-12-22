package mx.utils
{
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class ArrayUtil
   {
      
      // method body index: 1236 method index: 1384
      mx_internal static const VERSION:String = // method body index: 1236 method index: 1384
      "4.6.0.23201";
      
      public function ArrayUtil()
      {
         // method body index: 1239 method index: 1387
         super();
      }
      
      public static function toArray(param1:Object) : Array
      {
         // method body index: 1237 method index: 1385
         if(param1 == null)
         {
            return [];
         }
         if(param1 is Array)
         {
            return param1 as Array;
         }
         return [param1];
      }
      
      public static function getItemIndex(param1:Object, param2:Array) : int
      {
         // method body index: 1238 method index: 1386
         var _loc3_:int = int(param2.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2[_loc4_] === param1)
            {
               return _loc4_;
            }
            _loc4_++;
         }
         return -1;
      }
   }
}

