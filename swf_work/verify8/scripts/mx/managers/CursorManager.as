package mx.managers
{
   import mx.core.Singleton;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class CursorManager
   {
      
      private static var implClassDependency:CursorManagerImpl;
      
      private static var _impl:ICursorManager;
      
      // method body index: 892 method index: 963
      mx_internal static const VERSION:String = // method body index: 892 method index: 963
      "4.6.0.23201";
      
      public static const NO_CURSOR:int = // method body index: 892 method index: 963
      0;
      
      public function CursorManager()
      {
         // method body index: 910 method index: 981
         super();
      }
      
      private static function get impl() : ICursorManager
      {
         // method body index: 893 method index: 964
         if(!_impl)
         {
            _impl = ICursorManager(Singleton.getInstance("mx.managers::ICursorManager"));
         }
         return _impl;
      }
      
      public static function getInstance() : ICursorManager
      {
         // method body index: 894 method index: 965
         return impl;
      }
      
      public static function get currentCursorID() : int
      {
         // method body index: 895 method index: 966
         return impl.currentCursorID;
      }
      
      public static function set currentCursorID(param1:int) : void
      {
         // method body index: 896 method index: 967
         impl.currentCursorID = param1;
      }
      
      public static function get currentCursorXOffset() : Number
      {
         // method body index: 897 method index: 968
         return impl.currentCursorXOffset;
      }
      
      public static function set currentCursorXOffset(param1:Number) : void
      {
         // method body index: 898 method index: 969
         impl.currentCursorXOffset = param1;
      }
      
      public static function get currentCursorYOffset() : Number
      {
         // method body index: 899 method index: 970
         return impl.currentCursorYOffset;
      }
      
      public static function set currentCursorYOffset(param1:Number) : void
      {
         // method body index: 900 method index: 971
         impl.currentCursorYOffset = param1;
      }
      
      public static function showCursor() : void
      {
         // method body index: 901 method index: 972
         impl.showCursor();
      }
      
      public static function hideCursor() : void
      {
         // method body index: 902 method index: 973
         impl.hideCursor();
      }
      
      public static function setCursor(param1:Class, param2:int = 2, param3:Number = 0, param4:Number = 0) : int
      {
         // method body index: 903 method index: 974
         return impl.setCursor(param1,param2,param3,param4);
      }
      
      public static function removeCursor(param1:int) : void
      {
         // method body index: 904 method index: 975
         impl.removeCursor(param1);
      }
      
      public static function removeAllCursors() : void
      {
         // method body index: 905 method index: 976
         impl.removeAllCursors();
      }
      
      public static function setBusyCursor() : void
      {
         // method body index: 906 method index: 977
         impl.setBusyCursor();
      }
      
      public static function removeBusyCursor() : void
      {
         // method body index: 907 method index: 978
         impl.removeBusyCursor();
      }
      
      mx_internal static function registerToUseBusyCursor(param1:Object) : void
      {
         // method body index: 908 method index: 979
         impl.registerToUseBusyCursor(param1);
      }
      
      mx_internal static function unRegisterToUseBusyCursor(param1:Object) : void
      {
         // method body index: 909 method index: 980
         impl.unRegisterToUseBusyCursor(param1);
      }
   }
}

