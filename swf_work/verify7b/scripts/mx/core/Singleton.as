package mx.core
{
   use namespace mx_internal;
   
   public class Singleton
   {
      
      // method body index: 1020 method index: 1137
      mx_internal static const VERSION:String = // method body index: 1020 method index: 1137
      "4.6.0.23201";
      
      private static var classMap:Object = // method body index: 1020 method index: 1137
      {};
      
      public function Singleton()
      {
         // method body index: 1024 method index: 1141
         super();
      }
      
      public static function registerClass(param1:String, param2:Class) : void
      {
         // method body index: 1021 method index: 1138
         var _loc3_:Class = classMap[param1];
         if(!_loc3_)
         {
            classMap[param1] = param2;
         }
      }
      
      public static function getClass(param1:String) : Class
      {
         // method body index: 1022 method index: 1139
         return classMap[param1];
      }
      
      public static function getInstance(param1:String) : Object
      {
         // method body index: 1023 method index: 1140
         var _loc2_:Class = classMap[param1];
         if(!_loc2_)
         {
            throw new Error("No class registered for interface \'" + param1 + "\'.");
         }
         return _loc2_["getInstance"]();
      }
   }
}

