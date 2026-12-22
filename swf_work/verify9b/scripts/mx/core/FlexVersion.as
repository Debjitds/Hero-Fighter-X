package mx.core
{
   import mx.resources.ResourceManager;
   
   use namespace mx_internal;
   
   public class FlexVersion
   {
      
      private static var _compatibilityErrorFunction:Function;
      
      // method body index: 1324 method index: 1534
      mx_internal static const VERSION:String = // method body index: 1324 method index: 1534
      "4.6.0.23201";
      
      public static const CURRENT_VERSION:uint = // method body index: 1324 method index: 1534
      67502080;
      
      public static const VERSION_4_6:uint = // method body index: 1324 method index: 1534
      67502080;
      
      public static const VERSION_4_5:uint = // method body index: 1324 method index: 1534
      67436544;
      
      public static const VERSION_4_0:uint = // method body index: 1324 method index: 1534
      67108864;
      
      public static const VERSION_3_0:uint = // method body index: 1324 method index: 1534
      50331648;
      
      public static const VERSION_2_0_1:uint = // method body index: 1324 method index: 1534
      33554433;
      
      public static const VERSION_2_0:uint = // method body index: 1324 method index: 1534
      33554432;
      
      public static const VERSION_ALREADY_SET:String = // method body index: 1324 method index: 1534
      "versionAlreadySet";
      
      public static const VERSION_ALREADY_READ:String = // method body index: 1324 method index: 1534
      "versionAlreadyRead";
      
      private static var _compatibilityVersion:uint = // method body index: 1324 method index: 1534
      CURRENT_VERSION;
      
      private static var compatibilityVersionChanged:Boolean = // method body index: 1324 method index: 1534
      false;
      
      private static var compatibilityVersionRead:Boolean = // method body index: 1324 method index: 1534
      false;
      
      public function FlexVersion()
      {
         // method body index: 1332 method index: 1542
         super();
      }
      
      public static function get compatibilityErrorFunction() : Function
      {
         // method body index: 1325 method index: 1535
         return _compatibilityErrorFunction;
      }
      
      public static function set compatibilityErrorFunction(param1:Function) : void
      {
         // method body index: 1326 method index: 1536
         _compatibilityErrorFunction = param1;
      }
      
      public static function get compatibilityVersion() : uint
      {
         // method body index: 1327 method index: 1537
         compatibilityVersionRead = true;
         return _compatibilityVersion;
      }
      
      public static function set compatibilityVersion(param1:uint) : void
      {
         // method body index: 1328 method index: 1538
         var _loc2_:String = null;
         if(param1 == _compatibilityVersion)
         {
            return;
         }
         if(compatibilityVersionChanged)
         {
            if(compatibilityErrorFunction == null)
            {
               _loc2_ = ResourceManager.getInstance().getString("core",VERSION_ALREADY_SET);
               throw new Error(_loc2_);
            }
            compatibilityErrorFunction(param1,VERSION_ALREADY_SET);
         }
         if(compatibilityVersionRead)
         {
            if(compatibilityErrorFunction == null)
            {
               _loc2_ = ResourceManager.getInstance().getString("core",VERSION_ALREADY_READ);
               throw new Error(_loc2_);
            }
            compatibilityErrorFunction(param1,VERSION_ALREADY_READ);
         }
         _compatibilityVersion = param1;
         compatibilityVersionChanged = true;
      }
      
      public static function get compatibilityVersionString() : String
      {
         // method body index: 1329 method index: 1539
         var _loc1_:uint = uint(compatibilityVersion >> 24 & 0xFF);
         var _loc2_:uint = uint(compatibilityVersion >> 16 & 0xFF);
         var _loc3_:uint = uint(compatibilityVersion & 0xFFFF);
         return _loc1_.toString() + "." + _loc2_.toString() + "." + _loc3_.toString();
      }
      
      public static function set compatibilityVersionString(param1:String) : void
      {
         // method body index: 1330 method index: 1540
         var _loc2_:Array = param1.split(".");
         var _loc3_:uint = parseInt(_loc2_[0]);
         var _loc4_:uint = parseInt(_loc2_[1]);
         var _loc5_:uint = parseInt(_loc2_[2]);
         compatibilityVersion = (_loc3_ << 24) + (_loc4_ << 16) + _loc5_;
      }
      
      mx_internal static function changeCompatibilityVersionString(param1:String) : void
      {
         // method body index: 1331 method index: 1541
         var _loc2_:Array = param1.split(".");
         var _loc3_:uint = parseInt(_loc2_[0]);
         var _loc4_:uint = parseInt(_loc2_[1]);
         var _loc5_:uint = parseInt(_loc2_[2]);
         _compatibilityVersion = (_loc3_ << 24) + (_loc4_ << 16) + _loc5_;
      }
   }
}

